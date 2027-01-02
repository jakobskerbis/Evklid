---
izvirnik: 3f230959598a
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Do a short experiment in the kitchen. Sprinkle a few drops of water on a piece of bread, close it in a transparent bag and leave it in a warm place for $5$ to $7$ days. Look at it through the bag every day, but do not open it. At the end throw the closed bag in the bin, because mould releases spores that irritate the airways.

After a few days fluffy patches appear on the bread, greenish, grey or black. This is **mould**, a fungus. The bread under it softens and disappears: the mould is “eating” it.

And where did the bread come from? From flour, the flour from wheat grains, and the wheat grew in a field from seed, water, air and sunlight. Three different ways of feeding met in one piece of bread: the wheat made its own food, the mould is breaking the bread down, and you would have eaten it. Once you can tell them apart, you understand how all the food in nature is connected, including the food on your plate.

## Razlaga

**1. A new classification, a new criterion.** You already know how to classify animals by **structure**: a whale and a fox are mammals, because both suckle their young. Now we will classify organisms by another question: **where do they get their food from?**

| Organism | By structure | Role |
|---|---|---|
| wheat | plant | producer |
| cow | mammal | first-order consumer |
| fox | mammal | second-order consumer |
| mould | fungus | decomposer |

We explain what the names of the roles mean in the next points. But you can already see this: the cow and the fox are in the same group by structure, but they have different roles. Wheat and mould both grow on a surface and do not move, and yet they have different roles. So the new classification does not repeat the old one.

**2. Producers.** **Producers** are organisms that make their own food. These are plants and algae. In their green parts they make sugar from water and carbon dioxide with the help of light, and release oxygen in the process. This process is called **photosynthesis**. All the food in an ecosystem begins with the producers.

**3. Consumers.** **Consumers** cannot make food, so they eat other organisms. All animals are consumers.

- A **first-order consumer** (primary consumer) feeds on plants: a herbivore, for example a hare or a cow.
- A **second-order consumer** (secondary consumer) feeds on first-order consumers, for example a fox that catches a hare.
- A **third-order consumer** (tertiary consumer) feeds on second-order consumers, for example an owl that catches a snake which has eaten a mouse.

**Omnivores**, such as humans and bears, eat plants and animals. That is why they can be first-order consumers in one chain and second-order consumers in another.

**4. Decomposers.** **Decomposers** are fungi and bacteria. They feed on dead plants and animals, fallen leaves and droppings. They break them down into **minerals**, which plants take up again through their roots. Earthworms help them, because they break dead remains into small pieces and mix them with the soil.

:::premisli
Predict: would mould also grow on bread in a completely dark cupboard, where moss would not survive? What does this tell you about whether it is a producer?
---
Mould has no green pigment and does not carry out photosynthesis, so it cannot make its own food. It grows in a dark cupboard too. It gets its food from the bread it breaks down, so it is a decomposer.
:::

**5. Food chain.** A **food chain** shows who eats whom, in the form of a sequence with arrows:

$$\text{wheat} \rightarrow \text{mouse} \rightarrow \text{snake} \rightarrow \text{owl}$$

The arrow shows the **direction of the food**: from the one that is eaten to the one that eats it. Each organism in the chain is one **link**. The first link is always a producer. The order of a consumer is one less than the position it is in: the mouse is the 2nd link and a first-order consumer.

**6. Food web.** A chain is just one path. In reality, though, a mouse does not eat only wheat and an owl does not hunt only snakes. All the chains in the same ecosystem are interwoven and together form a **food web**. There is an example in the picture in Example 2. A chain is like one road on a map; the web is the whole map.

:::premisli
Predict: which animal finds it harder to survive if one kind of food disappears from the forest: one that eats only one kind of food or one that eats five?
---
The one with one kind of food. An animal with five kinds of food simply eats more of the others. That is why an ecosystem with a dense web, with many links, is more resilient to changes than an ecosystem with a few separate chains.
:::

**7. Decomposers at the end of every chain.** Every link in a chain dies one day. Then it is broken down by decomposers, whether it was wheat or an owl. That is why we do not draw them in one place in the chain: they are connected with all the links.

**8. Try it yourself.** In the simulation below (“Producers, consumers, decomposers”), sort the cards. Where will you put the “fungus on a dead tree trunk”? It grows in one place like a plant, but it does not make its own food. At the end check this: what decides the role is where the organism gets its food, not what it looks like.

## Rešeni primeri

### Example 1: the chains on your plate

For lunch you eat roast chicken and roast potatoes. The chicken was fed on maize. Make the chains that end with you, and in each one determine the role of all the links.

**Podatki:** potatoes; maize is the chicken's food; you eat chicken and potatoes
**Iščemo:** two chains and the role of each link, in particular the order of the human as a consumer

:::formula
The first link is a producer. Order of a consumer: $r = m - 1$, where $m$ is the position of the link in the chain.
:::

**Rešitev:**

1. First chain: potato → human. A potato is a plant, so it is a producer.
2. The human is the 2nd link in it: $r = 2 - 1 = 1$, so a first-order consumer.
3. Second chain: maize → chicken → human. Maize is a producer, the chicken is the 2nd link and a first-order consumer.
4. The human is the 3rd link here: $r = 3 - 1 = 2$, so a second-order consumer.
5. Answer: at the same lunch you are a first-order consumer (potatoes) and a second-order consumer (chicken), because you are an omnivore.

### Example 2: the web in a vegetable garden

In the garden behind the house, snails and caterpillars eat the lettuce. Snails are eaten by hedgehogs and blackbirds, caterpillars by blackbirds. Blackbirds are hunted by a cat.

:::risba skica
opis: Food web in a garden. At the bottom is lettuce. An arrow goes from the lettuce to the snail and to the caterpillar. An arrow goes from the snail to the hedgehog and to the blackbird. An arrow goes from the caterpillar to the blackbird. An arrow goes from the blackbird to the cat. The arrow points from the food to the one that eats it.
območje: 0; 0 .. 10; 7
enota: 30
puščica: 4,3; 1,1 -> 2,7; 2,7
puščica: 5,7; 1,1 -> 7,3; 2,7
puščica: 1,9; 3,7 -> 1,4; 5,5
puščica: 2,7; 3,7 -> 4,5; 5,5
puščica: 7,3; 3,7 -> 5,5; 5,5
puščica: 5,9; 6 -> 7,9; 6
napis: 5; 0,7 | lettuce | sredina | debelo
napis: 2,2; 3,2 | snail | sredina | debelo
napis: 7,8; 3,2 | caterpillar | sredina | debelo
napis: 1,2; 6 | hedgehog | sredina | debelo
napis: 5; 6 | blackbird | sredina | debelo
napis: 8,8; 6 | cat | sredina | debelo
:::

**Podatki:** lettuce → snail, lettuce → caterpillar, snail → hedgehog, snail → blackbird, caterpillar → blackbird, blackbird → cat
**Iščemo:** the number of chains in the web and the order of the blackbird and the cat as consumers

:::formula
A chain starts with a producer and ends with a link that nobody in the web eats. Order of a consumer: $r = m - 1$.
:::

**Rešitev:**

1. The only producer is the lettuce, so all the chains start with it.
2. The ends are the hedgehog and the cat, because nobody in the web eats them.
3. The paths: lettuce → snail → hedgehog; lettuce → snail → blackbird → cat; lettuce → caterpillar → blackbird → cat. That is $3$ chains.
4. The blackbird is the 3rd link in both chains: $r = 3 - 1 = 2$, a second-order consumer.
5. The cat is the 4th link: $r = 4 - 1 = 3$, a third-order consumer.
6. Answer: the web has $3$ chains; the blackbird is a second-order consumer, the cat a third-order consumer.

### Example 3: no more snails

The owner of the garden in Example 2 collects the snails and takes them far away. What happens to the other organisms in the web?

**Podatki:** the web from Example 2 (lettuce → snail, lettuce → caterpillar, snail → hedgehog, snail → blackbird, caterpillar → blackbird, blackbird → cat); there are no more snails
**Iščemo:** how the hedgehog, the blackbird and the lettuce change

:::formula
Follow the arrows: who has lost food (an arrow from the snail) and who is no longer eaten (an arrow to the snail).
:::

**Rešitev:**

1. Arrows lead from the snail to the hedgehog and the blackbird. Both have lost some of their food.
2. In this web the hedgehog ate only snails. There is no more food for it in the garden, so it goes elsewhere.
3. The blackbird still has caterpillars. Because there are no snails, it will catch more of them, so there will be fewer caterpillars.
4. What does this mean for the lettuce? Take into account both arrows that lead from the lettuce. Think about it yourself, then check.

:::premisli
Does the lettuce now grow better or worse? Why?
---
Better. Snails no longer eat it, and there are fewer caterpillars, because the blackbird hunts them more often. So fewer animals nibble at the lettuce. One change in the web has reached all the links, even those that are not directly connected with the snails.
:::

## Pogoste napake

- **An arrow pointing the wrong way.** Many people draw “fox → hare” because they think “the fox goes after the hare”. But the arrow shows the path of the food: hare → fox. Ask yourself: where does the food go?
- **“Mushrooms and moulds are plants, so they are producers.”** They grow in one place, so they are similar to plants. But they have no green pigment and do not make their own food. They are decomposers.
- **The order of a consumer taken as equal to its position in the chain.** A hare is the 2nd link but a first-order consumer. The rule is $r = m - 1$, because the first link is not a consumer.
- **“Decomposers are unimportant, because they only spoil food.”** Without them dead remains would pile up, and plants would not get minerals from the soil.
- **“Each animal has just one order.”** An omnivore can be a first-order consumer in one chain and a second-order one in another.

## Povzetek

- Producers (plants, algae) make their own food by photosynthesis.
- Consumers (animals) eat others: first-order ones eat plants, second-order ones eat first-order consumers, third-order ones eat second-order consumers.
- Decomposers (fungi, bacteria) break down dead remains into minerals for plants.
- Chain: producer → first-order consumer → second-order consumer …; the arrow shows the direction of the food.
- Order of a consumer: $r = m - 1$ ($m$ is the position in the chain).
- A web is several interwoven chains; more links make the ecosystem more resilient.
- The role is determined by the way of feeding, not by structure: the cow and the fox are mammals with different roles.

## Drugače: Na sliki

The picture shows one chain with decomposers and the path of matter back to the plants.

:::risba skica
opis: A chain of wheat, mouse, owl, connected with solid arrows. From all three, dashed arrows lead down to the decomposers, fungi and bacteria. From the decomposers an arrow labelled minerals leads back to the wheat.
območje: 0; 0 .. 10; 6
enota: 30
puščica: 2,6; 4,5 -> 4,2; 4,5
puščica: 5,8; 4,5 -> 7,6; 4,5
puščica: 2; 4 -> 5,4; 1,4 | | | črtkano
puščica: 5; 4 -> 6,2; 1,5 | | | črtkano
puščica: 8,5; 4 -> 7,2; 1,5 | | | črtkano
črta: 5; 0,8 -> 0,8; 0,8 -> 0,8; 3,9 | puščica
napis: 1,5; 4,5 | wheat | sredina | debelo
napis: 5; 4,5 | mouse | sredina | debelo
napis: 8,5; 4,5 | owl | sredina | debelo
napis: 6,8; 1 | fungi, bacteria | sredina | debelo
napis: 2,8; 0,8 | minerals | nad
:::

The solid arrows are the chain: food goes from the wheat to the mouse and from the mouse to the owl. The dashed arrows show that all three die one day and are broken down by fungi and bacteria. The arrow at the bottom closes the loop: minerals go back into the soil, to the wheat. Without the bottom part of the picture the chain would come to a stop.

## Drugače: Iz vsakdanjega življenja

Open the fridge and trace each thing back to its beginning.

- **Milk:** grass → cow → human. The cow makes milk from the food it has eaten, so with a glass of milk you are a second-order consumer.
- **Egg:** grain → hen → human.
- **Apple:** apple tree → human. Here you are a first-order consumer.
- **A forgotten strawberry** with grey mould on the back shelf: producer (strawberry plant) → decomposer (mould).

When you take potato peelings to the compost heap, fungi, bacteria and earthworms break them down there. The compost becomes fertiliser for the garden, where new potatoes grow. The kitchen is part of a web that closes into a loop.

## Preveri se

? Why do we call plants producers?
+ Because by photosynthesis they make their own food from water and carbon dioxide with the help of light.
- Because they produce fruits and seeds for animals.
~ They do give fruits, but the name tells us that they make food themselves. Algae are producers too, and they have no fruits.
- Because they grow out of a surface and do not move, just like mushrooms.
~ Mushrooms grow in one place too, but they are not producers. What decides the role is where the organism gets its food.
> Producers make food themselves; everyone else gets it from them, directly or through other organisms.

? The picture shows a web in a meadow. Which organism is a second-order and a third-order consumer at the same time?
:::risba skica
opis: Food web in a meadow. An arrow goes from the grass to the hare and to the grasshopper. An arrow goes from the grasshopper to the frog. An arrow goes from the hare and from the frog to the fox.
območje: 0; 0 .. 10; 7
enota: 30
puščica: 4,3; 1,1 -> 2,4; 2,6
puščica: 5,7; 1 -> 7,5; 2,3
puščica: 8; 3 -> 8; 4,4
puščica: 2,3; 3,4 -> 3,6; 5,8
puščica: 7,4; 5,1 -> 4,6; 6
napis: 5; 0,7 | grass | sredina | debelo
napis: 2; 3 | hare | sredina | debelo
napis: 8; 2,6 | grasshopper | sredina | debelo
napis: 8; 4,8 | frog | sredina | debelo
napis: 4; 6,2 | fox | sredina | debelo
:::
- frog
~ The frog eats the grasshopper, which eats grass: the frog is the 3rd link, so only a second-order consumer.
- hare
~ The hare eats grass, so it is a first-order consumer. Do not mix up the position in the chain and the order.
+ fox
- grasshopper
~ The grasshopper is a herbivore, a first-order consumer.
> In the chain grass → hare → fox the fox is a second-order consumer, and in the chain grass → grasshopper → frog → fox a third-order one.

? In a certain food chain an owl is a third-order consumer. How many links does this chain have?
= 4
~ 3 | The order is not equal to the position in the chain. Before the first-order consumer there is also a producer, so there is one more link: $m = r + 1$.
~ 2 | You subtracted one, but you have to add it: $m = r + 1 = 4$.
> $m = r + 1 = 3 + 1 = 4$, for example wheat → mouse → snake → owl.

? The hen that lays the eggs for your breakfast eats about $120\,\mathrm{g}$ of grain a day. Estimate how many kilograms of grain it eats in one year ($365$ days).
= 43.8 kg | 3
~ 43800 | Those are grams. Divide by $1000$ to get kilograms.
~ 3.6 | That is the grain for one month ($30$ days). A year has $365$ days.
> $120\,\mathrm{g} \cdot 365 = 43\,800\,\mathrm{g} = 43.8\,\mathrm{kg}$, so about $44\,\mathrm{kg}$. That is how much producer food a single first-order consumer eats in a year.

? What would happen in a forest if all the decomposers disappeared from it?
- Nothing, because decomposers are not part of food chains.
~ Decomposers are connected with all the links: they break down each one when it dies.
+ Dead leaves and carcasses would pile up, plants would be left without minerals, and in time everyone would run out of food.
- The forest would be better off, because nothing would go bad any more.
~ “Going bad” is decomposition, which returns minerals to the soil. Without it plants would have nothing to grow with.
> Decomposers close the cycle of matter: they turn dead remains into minerals for producers.

:::simboli
r | order of a consumer | r = m - 1 | – |
m | position of the link in the chain | m = r + 1 | – | the first link is a producer
:::

<<RACUN
vrednost: 2-1 | 1
vrednost: 3-1 | 2
vrednost: 4-1 | 3
vrednost: 3+1 | 4
vrednost: 0.120*365 | 43.8
vrednost: 120*365 | 43800
>>
