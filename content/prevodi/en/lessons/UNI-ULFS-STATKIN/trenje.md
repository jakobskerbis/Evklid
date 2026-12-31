---
izvirnik: 8644633ee6d2
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A car is parked on a steep stretch of road leading to a mountain pass. One time the asphalt is dry, another time wet. On which road is the force of static friction on the tyres greater?

Most people answer: on the dry one, because the tyres “grip” better there. The correct answer seems wrong: **as long as the car is at rest, the force is the same on both roads.** The ground gives back exactly as much as is needed for equilibrium. A dry road only offers a larger **reserve** before the car slips.

One more paradox. A suitcase lying on its wide side and the same suitcase standing upright start to slide at almost the same force. In the simple model the size of the contact area does not matter.

Both claims follow from Coulomb's law of friction. In statics you use it to decide whether a body will stay put or slip: a car on a slope, a suitcase on a conveyor belt, a ladder against a wall, a brake shoe, a wedge.

## Razlaga

**First, a concrete example.** At an airport you push a suitcase of weight $G = 200\,\mathrm{N}$ across a horizontal floor. The pushing force $P$ is horizontal and you increase it slowly. For this pair of materials the numbers $\mu_\mathrm{l} = 0.4$ and $\mu_\mathrm{t} = 0.3$ apply; what they mean is explained in the generalisation below.

Free body: the weight $G$ downwards, the normal force of the floor $N$ upwards, the push $P$ horizontally and, along the floor, the friction force $F$, opposite to the push. Vertical equilibrium gives $N = G = 200\,\mathrm{N}$. Horizontally $F = P$ holds as long as the suitcase is at rest.

| $P$ [N] | state of the suitcase | $F$ [N] |
|---|---|---|
| 0 | at rest | 0 |
| 40 | at rest | 40 |
| 80 | on the point of slipping | 80 |
| 100 | sliding | 60 |

Up to $80\,\mathrm{N}$ the floor gives back exactly as much as you push. At $80\,\mathrm{N}$ the limit is reached. Once the suitcase slips, the friction force drops to a constant $60\,\mathrm{N}$, no matter how hard you push.

Picture the graph of $F(P)$ like this: a line at an angle of $45^\circ$ from the origin to the point $(80, 80)$, then a jump down to a horizontal line at $60\,\mathrm{N}$.

:::premisli
You push with $P = 90\,\mathrm{N}$. What is the friction force, and is the suitcase at rest, sliding uniformly or accelerating? Make a prediction before you look.
---
$60\,\mathrm{N}$. The push exceeds the limit of $80\,\mathrm{N}$, so the suitcase slides and $\mu_\mathrm{t} N = 0.3 \cdot 200\,\mathrm{N}$ applies. The remaining $30\,\mathrm{N}$ are not balanced, so the suitcase accelerates.
:::

**Generalisation 1: static friction.** As long as two surfaces do not slide over each other, we speak of **static friction**. The force of static friction is not given in advance. It is an unknown that you get from the equilibrium equations. It has an upper limit:

$$|F| \le \mu_\mathrm{l} N$$

The number $\mu_\mathrm{l}$ is the **coefficient of static friction**. It has no unit and depends on the pair of materials and on the state of the surfaces: dry, wet, icy. $N$ is the normal force at the contact, which is not necessarily equal to the weight.

**Generalisation 2: sliding friction.** When the surfaces slide, the friction force is

$$F = \mu_\mathrm{t} N$$

and points opposite to the **relative velocity** of sliding. $\mu_\mathrm{t}$ is the **coefficient of sliding friction**; usually $\mu_\mathrm{t} < \mu_\mathrm{l}$. The two laws together are called **Coulomb friction**. In the literature you will also meet the symbols $\mu_0$ and $\mu$ or $k_\mathrm{l}$ and $k_\mathrm{t}$.

**Generalisation 3: direction.** Static friction opposes the *tendency* to slide, that is, the direction in which the body would slip without friction. For a suitcase on an incline it points up the slope. If you do not know the direction, you assume it. A negative result means that it points the opposite way.

**Generalisation 4: the slope and the limiting angle.** A body of weight $G$ is at rest on a slope with an inclination $\alpha$. Equilibrium along the slope and perpendicular to it gives

$$F = G \sin\alpha, \qquad N = G \cos\alpha$$

The condition $F \le \mu_\mathrm{l} N$ becomes $G\sin\alpha \le \mu_\mathrm{l} G \cos\alpha$, so

$$\tan\alpha \le \mu_\mathrm{l}$$

The angle $\varphi_\mathrm{l} = \arctan \mu_\mathrm{l}$ is called the **angle of static friction**. You can read the inclination of a real road from a sign or a map. The road sign “$12\,\%$” means $\tan\alpha = 0.12$, so $\alpha \approx 6.8^\circ$. On a topographic map you get $\tan\alpha$ as the difference in height between two contour lines divided by the horizontal distance between them.

:::premisli
A loaded car presses harder on the road, but it is also pulled downhill more strongly. Does it slip at a smaller inclination than an empty one?
---
No. The required force $G\sin\alpha$ and the limit $\mu_\mathrm{l} G\cos\alpha$ are both proportional to $G$. If you load the car, they increase in the same ratio and the weight cancels. A loaded and an empty car slip at the same inclination.
:::

**Why the area does not matter.** In the Coulomb model the limit depends only on $\mu_\mathrm{l}$ and $N$. A suitcase lying down and one standing upright have the same $N$, so the same limit. The microscopic reason is in the section “More precisely”.

**Procedure for problems with friction.**

1. Draw the free-body diagram. Draw friction opposite to the tendency to slide.
2. Assume the body is at rest and calculate the required $F$ and $N$ from equilibrium.
3. Check $|F| \le \mu_\mathrm{l} N$. If it holds, the body is at rest. If it does not hold, the body slides and $F = \mu_\mathrm{t} N$.
4. If the question is “at what force or angle does it start to move”, add the equation $F = \mu_\mathrm{l} N$.

## Rešeni primeri

### Example 1 (easier): does the suitcase move?

A suitcase of weight $200\,\mathrm{N}$ stands on a horizontal floor, and the coefficient of static friction is $0.4$. You push it horizontally with a force of $60\,\mathrm{N}$. Does it move? What is the force of static friction?

**Podatki:** $G = 200\,\mathrm{N}$, $\mu_\mathrm{l} = 0.4$, $P = 60\,\mathrm{N}$ (horizontal)
**Iščemo:** whether the suitcase is at rest, and the force of static friction $F$

:::formula
Equilibrium: $N = G$ and $F = P$; condition for rest: $F \le \mu_\mathrm{l} N$
:::

**Rešitev:**

1. The push is horizontal, so vertically $N = G = 200\,\mathrm{N}$.
2. Limit of static friction: $\mu_\mathrm{l} N = 0.4 \cdot 200\,\mathrm{N} = 80\,\mathrm{N}$.
3. Assume the suitcase is at rest: $F = P = 60\,\mathrm{N}$.
4. Since $60\,\mathrm{N} \le 80\,\mathrm{N}$, the assumption holds.
5. Answer: the suitcase does not move. The force of static friction is $60\,\mathrm{N}$, not $80\,\mathrm{N}$.

### Example 2: pulling by a strap at an angle

You pull the same suitcase by a strap that makes an angle of $30^\circ$ upwards with the horizontal. What is the smallest force in the strap at which the suitcase just slips?

**Podatki:** $G = 200\,\mathrm{N}$, $\mu_\mathrm{l} = 0.4$, angle of the strap $\beta = 30^\circ$
**Iščemo:** the limiting force $P$

:::formula
Vertically: $N + P\sin\beta = G$

Horizontally at the limit: $P\cos\beta = \mu_\mathrm{l} N$
:::

**Rešitev:**

1. The strap partly lifts the suitcase, so $N = G - P\sin\beta$. The normal force is smaller than the weight.
2. On the point of slipping: $P\cos\beta = \mu_\mathrm{l}(G - P\sin\beta)$.
3. Express $P$: $P = \dfrac{\mu_\mathrm{l} G}{\cos\beta + \mu_\mathrm{l}\sin\beta}$.
4. Substitute $\cos 30^\circ \approx 0.866$ and $\mu_\mathrm{l}\sin 30^\circ = 0.2$: $P = \dfrac{80\,\mathrm{N}}{1.066} \approx 75.0\,\mathrm{N}$.
5. Check: $N = 200\,\mathrm{N} - 37.5\,\mathrm{N} = 162.5\,\mathrm{N}$, $\mu_\mathrm{l} N = 65.0\,\mathrm{N}$, $P\cos\beta \approx 65.0\,\mathrm{N}$. They agree.
6. Answer: the suitcase slips when the force in the strap is approximately $75\,\mathrm{N}$. This is less than the $80\,\mathrm{N}$ for a horizontal push, because pulling upwards reduces $N$.

### Example 3 (harder): parking on ice, inclination from a map

On a hiking map with a scale of $1 : 25\,000$, the road between the contour lines $1200\,\mathrm{m}$ and $1250\,\mathrm{m}$ measures $1.0\,\mathrm{cm}$ (the map shows the horizontal projection). A car of mass $1200\,\mathrm{kg}$ parks on this stretch; let us assume that all four wheels are braked. The coefficient of static friction between rubber and ice is $0.15$, and between rubber and dry asphalt $0.8$. Does the car stay put?

**Podatki:** scale $1 : 25\,000$, distance on the map $1.0\,\mathrm{cm}$, $\Delta h = 1250\,\mathrm{m} - 1200\,\mathrm{m} = 50\,\mathrm{m}$, $m = 1200\,\mathrm{kg}$, $g = 9.81\,\mathrm{m/s^2}$, $\mu_\mathrm{l,ice} = 0.15$, $\mu_\mathrm{l,dry} = 0.8$
**Iščemo:** whether the car stays at rest on ice and on dry asphalt

:::formula
$\tan\alpha = \dfrac{\Delta h}{d}$

$F = G\sin\alpha$, $N = G\cos\alpha$, condition: $F \le \mu_\mathrm{l} N$
:::

**Rešitev:**

1. Horizontal distance: $d = 1.0\,\mathrm{cm} \cdot 25\,000 = 25\,000\,\mathrm{cm} = 250\,\mathrm{m}$.
2. Inclination: $\tan\alpha = \dfrac{50\,\mathrm{m}}{250\,\mathrm{m}} = 0.2$. This is $20\,\%$, or $\alpha \approx 11.3^\circ$.
3. Weight: $G = 1200\,\mathrm{kg} \cdot 9.81\,\mathrm{m/s^2} = 11\,772\,\mathrm{N}$.
4. Equilibrium requires $F = G\sin\alpha \approx 2309\,\mathrm{N}$; the normal force is $N = G\cos\alpha \approx 11\,543\,\mathrm{N}$.
5. Ice: $\mu_\mathrm{l} N = 0.15 \cdot 11\,543\,\mathrm{N} \approx 1731\,\mathrm{N}$. This is less than the required $2309\,\mathrm{N}$, so static friction is not sufficient.
6. Dry: $\mu_\mathrm{l} N = 0.8 \cdot 11\,543\,\mathrm{N} \approx 9234\,\mathrm{N}$. The limit is large enough; the actual force of static friction remains $2309\,\mathrm{N}$.
7. Quick check without forces: $\tan\alpha = 0.2$ is greater than $0.15$ and less than $0.8$.
8. Answer: on dry asphalt the car stays put, on ice it slips. The mass of the car does not affect the outcome.

### Example 4: your turn – the baggage conveyor

A conveyor belt that lifts baggage into an aircraft is inclined. The coefficient of static friction between the rubber belt and a hard suitcase is $0.35$. What is the largest inclination of the belt at which the suitcase does not yet slip when the belt is stationary?

**Podatki:** $\mu_\mathrm{l} = 0.35$, the belt is at rest
**Iščemo:** the largest angle $\alpha_\mathrm{max}$

:::formula
$\tan\alpha_\mathrm{max} = \mu_\mathrm{l}$
:::

**Rešitev:**

1. The suitcase is at rest relative to the belt, so this is static friction. The weight cancels as for the car on a slope.
2. Limiting condition: $\tan\alpha_\mathrm{max} = 0.35$.
3. Calculate the angle yourself, then check:

:::premisli
What is $\alpha_\mathrm{max} = \arctan 0.35$? What happens to the suitcase on a belt with an inclination of $35\,\%$?
---
$\alpha_\mathrm{max} \approx 19.3^\circ$. An inclination of $35\,\%$ means exactly $\tan\alpha = 0.35$, so the suitcase is right at the limit; on any steeper belt it slips.
:::

## Pogoste napake

- **“The force of static friction is always $\mu_\mathrm{l} N$.”** In Example 1 you would then get $80\,\mathrm{N}$, although you push with only $60\,\mathrm{N}$. The suitcase would have to slide towards you, which is nonsense. $\mu_\mathrm{l} N$ is only the upper limit. Correction: get the force of static friction from equilibrium, and only then compare it with the limit.
- **“The normal force is equal to the weight.”** On horizontal ground without inclined forces yes, elsewhere no. On a slope $N = G\cos\alpha$, when pulling at an angle $N = G - P\sin\beta$. Correction: always calculate $N$ from the equilibrium perpendicular to the contact.
- **“A larger contact area means greater friction.”** It seems logical, but in the Coulomb model the area does not appear. Correction: do not put the area into the equations; for the same $N$ the limit is the same.
- **“Friction always points opposite to the force I pull with.”** It points opposite to the relative sliding or the tendency to slide. When a car pulls away, the road acts on the driven wheel **forwards**, because without friction the contact point would slip backwards. Correction: ask yourself which way the contact point would slip.
- **“Once the body slips, $\mu_\mathrm{l}$ still applies.”** During sliding the smaller $\mu_\mathrm{t}$ applies. That is why a car sliding on a slope with $\mu_\mathrm{t} < \tan\alpha < \mu_\mathrm{l}$ does not stop by itself, although a stationary one would stay in place.

## Povzetek

- Static friction: the body is at rest, $|F| \le \mu_\mathrm{l} N$; the magnitude of $F$ follows from the equilibrium equations.
- Sliding friction: $F = \mu_\mathrm{t} N$, opposite to the relative velocity; usually $\mu_\mathrm{t} < \mu_\mathrm{l}$.
- Always calculate the normal force $N$ from equilibrium; it is not necessarily equal to the weight.
- On a slope the body is at rest as long as $\tan\alpha \le \mu_\mathrm{l}$; the weight cancels. The inclination in per cent is $100 \cdot \tan\alpha$.
- In the Coulomb model the size of the contact area does not affect friction.
- Procedure: assume the body is at rest, calculate the required $F$, check the limit.

## Za izpit

You must be able to state:

- the definition of static friction and the Coulomb condition $|F| \le \mu_\mathrm{l} N$, and why the force of static friction is an unknown from the equilibrium equations and not $\mu_\mathrm{l} N$;
- the law of sliding friction $F = \mu_\mathrm{t} N$, the direction of the force (opposite to the relative velocity or to the tendency to slide) and the relation $\mu_\mathrm{t} < \mu_\mathrm{l}$;
- the derivation of the condition $\tan\alpha \le \mu_\mathrm{l}$ for rest on a slope, the definition of the angle of static friction $\varphi_\mathrm{l} = \arctan\mu_\mathrm{l}$, and why the weight cancels;
- the procedure: assume the body is at rest, calculate the required $F$ and $N$, check the limit; on the point of slipping add $F = \mu_\mathrm{l} N$;
- the friction cone, why a problem with several contacts is determinate only in the limiting state, and when a body tips over before it slips.

### Task 1

A crate of weight $600\,\mathrm{N}$ lies on a slope with an inclination of $25^\circ$; the coefficient of static friction is $0.3$. You press it against the slope with a horizontal force $P$ pointing towards the slope. (a) Show that the crate slips without the force $P$. (b) Find the smallest and the largest force $P$ at which the crate is still at rest. (c) What is the force of static friction, and which way does it point, when $P = 400\,\mathrm{N}$? (d) At what force $P$ is static friction not needed at all?

**Rešitev:**

1. Without $P$ the condition is $\tan\alpha \le \mu_\mathrm{l}$. Since $\tan 25^\circ \approx 0.466 > 0.3$, the crate slips down.
2. Free body with the force $P$; we take the force of static friction $F$ as positive up the slope. Along the slope: $F + P\cos\alpha - G\sin\alpha = 0$. Perpendicular to the slope: $N = G\cos\alpha + P\sin\alpha$. The horizontal force increases the normal force.
3. Smallest force: the crate tends to move down, static friction points up and is at the limit, $F = \mu_\mathrm{l} N$. From $G\sin\alpha - P\cos\alpha = \mu_\mathrm{l}(G\cos\alpha + P\sin\alpha)$ it follows that $P_\mathrm{min} = G\,\dfrac{\sin\alpha - \mu_\mathrm{l}\cos\alpha}{\cos\alpha + \mu_\mathrm{l}\sin\alpha}$.
4. Substitute $\sin 25^\circ \approx 0.4226$ and $\cos 25^\circ \approx 0.9063$: $P_\mathrm{min} = 600\,\mathrm{N} \cdot \dfrac{0.1507}{1.0331} \approx 87.5\,\mathrm{N}$.
5. Largest force: the crate tends to move up, static friction points down, $F = -\mu_\mathrm{l} N$. We get $P_\mathrm{max} = G\,\dfrac{\sin\alpha + \mu_\mathrm{l}\cos\alpha}{\cos\alpha - \mu_\mathrm{l}\sin\alpha} = 600\,\mathrm{N} \cdot \dfrac{0.6945}{0.7795} \approx 534.6\,\mathrm{N}$.
6. Check with the angle of static friction $\varphi_\mathrm{l} = \arctan 0.3 \approx 16.7^\circ$: the expressions are equal to $G\tan(\alpha - \varphi_\mathrm{l}) = 600\,\mathrm{N} \cdot \tan 8.3^\circ \approx 87.5\,\mathrm{N}$ and $G\tan(\alpha + \varphi_\mathrm{l}) = 600\,\mathrm{N} \cdot \tan 41.7^\circ \approx 534.6\,\mathrm{N}$. They agree.
7. When $P = 400\,\mathrm{N}$: $F = G\sin\alpha - P\cos\alpha \approx 253.6\,\mathrm{N} - 362.5\,\mathrm{N} = -108.9\,\mathrm{N}$. The negative sign means that static friction points down the slope. $N \approx 543.8\,\mathrm{N} + 169.0\,\mathrm{N} = 712.8\,\mathrm{N}$, the limit is $\mu_\mathrm{l} N \approx 213.8\,\mathrm{N}$. Since $108.9\,\mathrm{N} < 213.8\,\mathrm{N}$, the crate is at rest.
8. Static friction is not needed when $F = 0$: $P = G\tan\alpha = 600\,\mathrm{N} \cdot 0.4663 \approx 279.8\,\mathrm{N}$.
9. Answer: the crate is at rest for $87.5\,\mathrm{N} \le P \le 534.6\,\mathrm{N}$. At $400\,\mathrm{N}$ the force of static friction is approximately $109\,\mathrm{N}$ down the slope, at $279.8\,\mathrm{N}$ it is zero. So the direction of static friction reverses within the range of rest.

### Task 2

A ladder of length $4.0\,\mathrm{m}$ and weight $120\,\mathrm{N}$ (centre of gravity in the middle) leans against a smooth vertical wall and makes an angle of $60^\circ$ with the ground. The coefficient of static friction between the ladder and the ground is $0.4$. A person of weight $700\,\mathrm{N}$ is climbing the ladder. (a) How far along the ladder can they get before the ladder slips? (b) What must the coefficient of static friction be for them to reach the top safely?

**Rešitev:**

1. Free body of the ladder: at the lower end $A$ the normal force of the ground $N_A$ upwards and the force of static friction $F$ towards the wall; at the upper end $B$ only the normal force of the wall $N_B$ (the wall is smooth); the weight of the ladder $G_\mathrm{l}$ in the middle and the weight of the person $G_\mathrm{p}$ at a distance $s$ from $A$, measured along the ladder.
2. Vertically: $N_A = G_\mathrm{l} + G_\mathrm{p} = 120\,\mathrm{N} + 700\,\mathrm{N} = 820\,\mathrm{N}$. Horizontally: $F = N_B$.
3. Moments about $A$ ($\theta = 60^\circ$): $N_B L\sin\theta = G_\mathrm{l}\,\dfrac{L}{2}\cos\theta + G_\mathrm{p}\,s\cos\theta$. The higher the person is, the larger $N_B$ and the required static friction are.
4. Limit of slipping: $F = \mu_\mathrm{l} N_A = 0.4 \cdot 820\,\mathrm{N} = 328\,\mathrm{N}$, so $N_B = 328\,\mathrm{N}$.
5. Moment arms: $L\sin\theta = 4.0\,\mathrm{m} \cdot 0.866 \approx 3.464\,\mathrm{m}$, $\dfrac{L}{2}\cos\theta = 2.0\,\mathrm{m} \cdot 0.5 = 1.0\,\mathrm{m}$. Moment equation: $328\,\mathrm{N} \cdot 3.464\,\mathrm{m} = 120\,\mathrm{N\,m} + 350\,\mathrm{N} \cdot s$.
6. $s = \dfrac{1136.2\,\mathrm{N\,m} - 120\,\mathrm{N\,m}}{350\,\mathrm{N}} \approx 2.90\,\mathrm{m}$.
7. Person at the top ($s = L$): $N_B = \dfrac{120\,\mathrm{N\,m} + 700\,\mathrm{N} \cdot 2.0\,\mathrm{m}}{3.464\,\mathrm{m}} \approx 438.8\,\mathrm{N}$. Required coefficient: $\mu_\mathrm{l} \ge \dfrac{438.8\,\mathrm{N}}{820\,\mathrm{N}} \approx 0.535$.
8. Answer: the ladder slips when the person is approximately $2.90\,\mathrm{m}$ from the lower end (just under three quarters of the way along the ladder). To climb to the top, the coefficient of static friction would have to be at least $0.54$. An empty ladder needs only $F \approx 34.6\,\mathrm{N}$, so it is at rest; the danger grows only with the height of the person.

### Task 3

State Coulomb's law precisely for static friction and for sliding friction. Derive the condition under which a body is at rest on a slope with an inclination $\alpha$, and explain why it does not depend on the weight of the body. Explain whether a body that is already sliding down a slope stops by itself if $\mu_\mathrm{t} < \tan\alpha < \mu_\mathrm{l}$.

**Rešitev:**

1. Static friction: as long as the surfaces in contact do not slide over each other, the force of static friction is as large as equilibrium requires and is limited by $|F| \le \mu_\mathrm{l} N$. It points opposite to the tendency to slide. $N$ is the normal force at the contact, $\mu_\mathrm{l}$ the coefficient of static friction (no unit, depends on the pair of materials and the state of the surfaces).
2. Sliding friction: when the surfaces slide, $F = \mu_\mathrm{t} N$ and it points opposite to the relative velocity; usually $\mu_\mathrm{t} < \mu_\mathrm{l}$.
3. Slope, free body: the weight $G$, the normal force $N$ perpendicular to the slope, static friction $F$ up the slope. Equilibrium along the slope gives $F = G\sin\alpha$, perpendicular to it $N = G\cos\alpha$.
4. The condition $F \le \mu_\mathrm{l} N$ becomes $G\sin\alpha \le \mu_\mathrm{l} G\cos\alpha$. Divide by $G\cos\alpha > 0$: $\tan\alpha \le \mu_\mathrm{l}$, or $\alpha \le \varphi_\mathrm{l} = \arctan\mu_\mathrm{l}$.
5. Independence of the weight: the required force $G\sin\alpha$ and the limit $\mu_\mathrm{l} G\cos\alpha$ are both proportional to $G$, so $G$ cancels. A heavier body needs more static friction, but its limit is larger in the same ratio.
6. A sliding body: now $F = \mu_\mathrm{t} N = \mu_\mathrm{t} G\cos\alpha$. The resultant down the slope is $G\sin\alpha - \mu_\mathrm{t} G\cos\alpha = G\cos\alpha\,(\tan\alpha - \mu_\mathrm{t}) > 0$, because $\tan\alpha > \mu_\mathrm{t}$.
7. Answer: the body is at rest if $\tan\alpha \le \mu_\mathrm{l}$, regardless of its weight. A body that is already sliding does not stop when $\mu_\mathrm{t} < \tan\alpha < \mu_\mathrm{l}$ but accelerates downhill, although the same body on the same slope would stay at rest if it were placed there with no velocity.

## Drugače: Z analogijo

Think of static friction as a payment card with a limit on a trip.

- The restaurant bill is **the force that static friction has to balance**. The card pays exactly the amount of the bill, no more and no less. For a bill of $60\,€$, $60\,€$ is taken, not the whole limit.
- **The limit** is $\mu_\mathrm{l} N$. As long as the bill is below the limit, the payment always goes through.
- When the bill exceeds the limit, the payment “slips”. With friction something special then happens: the body gets only a smaller, constant amount $\mu_\mathrm{t} N$, however large the bill is.
- A heavier car is like a traveller with a higher salary: they get a higher limit but also more expensive bills. On a slope both increase in the same ratio.

The analogy has its limits: money has no direction, whereas the force of static friction always points opposite to the tendency to slide.

## Drugače: Bolj natančno

**Friction cone.** The normal force and the friction force are components of a single reaction of the surface $\vec R$. In static friction the angle between $\vec R$ and the normal is at most $\varphi_\mathrm{l} = \arctan\mu_\mathrm{l}$. All permitted reactions lie in a cone with its apex at the contact point and half-angle $\varphi_\mathrm{l}$. The body is at rest if equilibrium can be achieved with reactions inside the cones of all the contacts.

**An inequality instead of an equation.** Coulomb's law is a condition of the type $|F| \le \mu_\mathrm{l} N$. For a body with several contacts (a ladder on the ground and against a wall) you therefore often have more unknowns than equilibrium equations. The problem becomes determinate only when you assume a limiting state at one or more contacts.

**Slipping or tipping.** A tall suitcase that you push high up may tip over before it slips. Check both conditions: slipping at $F = \mu_\mathrm{l} N$, and tipping when the point of application of $N$ moves to the edge of the supporting face. What happens is whichever requires the smaller force.

**Why the area does not matter.** The surfaces touch only at the tips of microscopic asperities. The true contact area is approximately proportional to $N$ and inversely proportional to the hardness of the material. The shear strength of these microcontacts gives $F \propto N$, and the apparent area drops out.

**Limits of the model.** $\mu$ depends on speed, temperature, moisture and the time spent at rest. For rubber and lubricated bearings the Coulomb model holds only approximately. For the statics of rigid bodies it is nevertheless good and standard.

## Preveri se

? A bus is standing at a stop on a slope with its brake on. What is the force of the road on the tyres along the road called, and what is true of it?
- Sliding friction, $F = \mu_\mathrm{t} N$
~ The tyres are not sliding on the road. Sliding friction occurs only when there is relative sliding.
+ The force of static friction, $F \le \mu_\mathrm{l} N$; its magnitude follows from equilibrium
- The force of static friction, always equal to $\mu_\mathrm{l} N$
~ $\mu_\mathrm{l} N$ is only the upper limit. The actual force is as large as equilibrium requires.
- The normal force, $N = G$
~ The normal force is perpendicular to the road, and on a slope $N = G\cos\alpha$, not $G$.
> The bus is at rest, so this is static friction. The force of static friction is $G\sin\alpha$, and the condition for rest is $G\sin\alpha \le \mu_\mathrm{l} N$.

? Three identical suitcases ($G = 200\,\mathrm{N}$, $\mu_\mathrm{l} = 0.4$, $\mu_\mathrm{t} = 0.3$) are on a horizontal floor. A is not pushed, B you push horizontally with $30\,\mathrm{N}$, C with $100\,\mathrm{N}$. Which ordering of the friction forces is correct?
- C ($100\,\mathrm{N}$) > B ($30\,\mathrm{N}$) > A ($0$)
~ During sliding the friction force is not equal to the push but to $\mu_\mathrm{t} N = 60\,\mathrm{N}$.
- A = B = C, all $80\,\mathrm{N}$
~ This is the misconception that static friction is always $\mu_\mathrm{l} N$. The stationary suitcase A has no friction at all.
+ C ($60\,\mathrm{N}$) > B ($30\,\mathrm{N}$) > A ($0$)
- C ($80\,\mathrm{N}$) > B ($30\,\mathrm{N}$) > A ($0$)
~ Suitcase C is sliding, so the smaller coefficient $\mu_\mathrm{t}$ applies, not $\mu_\mathrm{l}$.
> A: there is no force that needs balancing. B: at rest, $F = 30\,\mathrm{N} < 80\,\mathrm{N}$. C: $100\,\mathrm{N} > 80\,\mathrm{N}$, it slides, $F = 0.3 \cdot 200\,\mathrm{N} = 60\,\mathrm{N}$.

? A car is at rest on a dry slope with an inclination of $10\,\%$. You load $300\,\mathrm{kg}$ of luggage into the boot. What happens?
- The car slips, because the greater weight pulls it downhill more strongly.
~ A greater weight also increases the normal force and with it the limit of static friction, in the same ratio.
- The car stays at rest, the force of static friction remains the same as before.
~ The force of static friction is $G\sin\alpha$, so it increases with a greater weight.
+ The car stays at rest; the force of static friction increases, but its limit increases just as much.
- The car is now at rest with a greater margin of safety, because the tyres press harder on the road.
~ The reserve increases, but so does the required force. The ratio between them stays the same, and the condition $\tan\alpha \le \mu_\mathrm{l}$ does not change.
> The condition for rest $\tan\alpha \le \mu_\mathrm{l}$ does not contain the weight, so additional luggage does not affect whether the car stays put.

? A backpack of weight $150\,\mathrm{N}$ lies on a horizontal shelf, $\mu_\mathrm{l} = 0.5$. You push it horizontally with $50\,\mathrm{N}$ and it does not move. What is the force of static friction?
- $75\,\mathrm{N}$
~ That is the limit $\mu_\mathrm{l} N$. The actual force is only as large as your push.
- $0\,\mathrm{N}$
~ The backpack is at rest precisely because static friction balances the push.
- $25\,\mathrm{N}$
~ That is $\mu_\mathrm{l} \cdot P$. The coefficient is multiplied by the normal force, and even then only for the limit.
+ $50\,\mathrm{N}$
> From equilibrium $F = P = 50\,\mathrm{N}$. Since $50\,\mathrm{N} \le 0.5 \cdot 150\,\mathrm{N} = 75\,\mathrm{N}$, the backpack really is at rest.

? What is the smallest coefficient of static friction for a suitcase to stay at rest on an incline of $20^\circ$?
- $0.34$
~ That is $\sin 20^\circ$. The condition is the ratio $\dfrac{\sin\alpha}{\cos\alpha} = \tan\alpha$.
+ $0.36$
- $0.94$
~ That is $\cos 20^\circ$, the normal component per unit of weight, not the condition for static friction.
- $0.20$
~ A confusion of degrees and per cent: $20^\circ$ is not $20\,\%$.
> $\mu_\mathrm{l} \ge \tan 20^\circ \approx 0.36$.

:::simboli
F | friction force (static friction) between the surface and the body | F = \mu_\mathrm{t} N | N | at rest F ≤ μ_l N
\mu_\mathrm{l} | coefficient of static friction | \mu_\mathrm{l} = \tan\alpha_\mathrm{max} | – | usually greater than μ_t
\mu_\mathrm{t} | coefficient of friction (during sliding) | \mu_\mathrm{t} = \frac{F}{N} | – | usually μ_t < μ_l
N | normal force of the surface | | N | on a slope N = G cos α, on horizontal ground N = G
G | weight of the body | | N
P | pushing (pulling) force | | N
\alpha | angle of inclination of the slope | \tan\alpha = \frac{\Delta h}{d} | °
\alpha_\mathrm{max} | limiting angle of the slope | \tan\alpha_\mathrm{max} = \mu_\mathrm{l} | ° | at a greater inclination the body slips
\varphi_\mathrm{l} | angle of static friction | \varphi_\mathrm{l} = \arctan\mu_\mathrm{l} | °
\beta | angle of the pulling force (strap) to the horizontal | | °
h | altitude | | m | Δh difference in height between contour lines
d | horizontal distance (projection on the map) | | m
:::
