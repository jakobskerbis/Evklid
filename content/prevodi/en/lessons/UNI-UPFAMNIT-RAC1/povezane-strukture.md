---
izvirnik: 255401be487a
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A classmate claims: “A linked list is just a slower array. Everything a list can do, an array can do too, so we do not need lists at all.”

He is only half right. Imagine a bricklayer laying a row of paving stones on a building site. If he has to insert a new paving stone **at the start** of a row already laid, he must move all the others by one place. With a thousand paving stones that is a thousand moves. With a chain, where each link is only attached to the next one, you attach the new link at the front and you are done.

An array is like the row of paving stones, a linked list like the chain. At the end you will judge for yourself when the classmate is right. Along the way you will meet the **stack**, the **queue** and the **tree**, and see how a program gets memory for them.

## Razlaga

**1. The starting point: the array.** You already know arrays. Their elements lie in memory **right next to each other**. Say that an array of integers starts at address $1000$ and each element takes up $4$ bytes:

| index | address | value |
|---|---|---|
| 0 | 1000 | 7 |
| 1 | 1004 | 3 |
| 2 | 1008 | 9 |
| 3 | 1012 | 4 |

The program calculates the address of the element with index $i$ in a single calculation: start $+\; i \cdot$ size. So it reaches the seventh element as quickly as the first. The price of this convenience: the elements must be in one contiguous piece of memory.

**2. The first difference: links instead of a block.** A linked list is made up of **nodes**. A node is a small package with two fields: the **data** and a **pointer** to the next node. A pointer (in some languages it is called a reference) is the address at which the successor lies in memory. Instead of an address, the last node has a special value “nothing” (∅). A variable called the **head** points to the first node.

:::risba skica
opis: A linked list with three nodes in a row from left to right. On the far left is the label head, and an arrow from it points to the first node. Each node is a rectangle with two fields: data on the left, pointer on the right. The first node stores 7 and its pointer points to the second node, the second stores 3 and points to the third, the third stores 9 and has the sign ∅ in its pointer field, because it has no successor.
območje: -1; -0,5 .. 20; 4,5
napis: 0,8; 2 | head | sredina
puščica: 2,3; 2 -> 3,5; 2
pravokotnik: 3,5; 1 .. 7,5; 3 | modra
črta: 5,5; 1 -> 5,5; 3
napis: 4,5; 2 | 7 | sredina
točka: 6,5; 2
puščica: 6,5; 2 -> 9,5; 2
pravokotnik: 9,5; 1 .. 13,5; 3 | modra
črta: 11,5; 1 -> 11,5; 3
napis: 10,5; 2 | 3 | sredina
točka: 12,5; 2
puščica: 12,5; 2 -> 15,5; 2
pravokotnik: 15,5; 1 .. 19,5; 3 | modra
črta: 17,5; 1 -> 17,5; 3
napis: 16,5; 2 | 9 | sredina
napis: 18,5; 2 | ∅ | sredina
napis: 4,5; 0,3 | data | sredina | siva
napis: 6,5; 3,7 | pointer | sredina | siva
podnapis: The head points to the first node, the last node has the pointer ∅.
:::

The nodes can be scattered anywhere in memory, like the links of a chain lying on a table in disorder. The order is determined by the pointers, not by the position.

**3. What this changes.** Since we cannot calculate the addresses, we reach node $k$ only by following the pointers for $k$ steps from the head. Inserting at the start, however, is simple: we set the pointer of the new node to the old head, then redirect the head to the new node. Two changes, no matter how long the list is.

| operation | array | linked list |
|---|---|---|
| access to element $k$ | one calculation | $k$ steps |
| insert at the start | move everything | 2 pointers |
| memory per element | data only | data + pointer |
| change of size | new block, copying | node by node |

:::premisli
An array and a list have $6$ elements each. How many elements do you have to move when you insert a new one **at the start**, and how many when you insert it **at the end** (there is still room at the end of the array)?
---
At the start: $6$ moves in the array, none in the list, only $2$ pointers. At the end: none in the array, but in the list you must first follow the pointers $6$ times to the last node (unless you also store a pointer to the end). No structure is faster at everything.
:::

**4. Memory allocation.** Allocation means that a program gets a piece of memory from the system. We usually create an array all at once, with a known size, so it gets a single block. If it fills up, we cannot extend it in place, because there may already be something else after it. We have to request a larger block and copy everything.

A node, on the other hand, is created only when we need it. This is called **dynamic allocation**. It gets its memory from an area called the **heap**. When we no longer need a node, the memory is freed: manually in some languages, while in others it is collected automatically by the **garbage collector** when no pointer points to the node any more.

**5. The stack: access only at the top.** Now let us restrict the list. In a **stack** we add and remove only at one end, called the top. The operations are **push** (adds to the top) and **pop** (removes from the top). What came last goes out first. This rule is called LIFO (*last in, first out*). A stack of tiles on a pallet works in the same way: you cannot pull a tile out from the bottom without first putting aside everything above it.

It is simple to make a stack from a linked list: the top is the head, push is insertion at the start, pop is removal from the start. Both operations take only a few steps.

**6. The queue: in at the back, out at the front.** A **queue** differs from a stack in a single rule. We add at the back and remove from the front. What came first goes out first: FIFO (*first in, first out*). This is how lorries with materials arrive at a building site: the first to arrive is the first to be unloaded. With a linked list, for a queue we store two pointers, to the start and to the end, so that both operations are fast.

:::premisli
In a text editor you type “a”, then “b”, then “c” and press “Undo” twice. What is left? Should the editor store the changes in a stack or in a queue?
---
“a” is left. We want to undo the **last** change first. This is LIFO, so a stack. A queue would first cancel the oldest change, say the first word typed, which is not what the user expects.
:::

**7. The tree: several successors.** A list has one pointer in each node. If we allow a node to have several pointers, we get a **tree**. The nodes that a node points to are its **children**, and it is their **parent**. Every node has exactly one parent, only the **root** has none; nodes without children are **leaves**.

The **height** of a tree is the number of edges on the longest path from the root to a leaf. If every node has at most two children, it is a **binary tree**.

The plan of a house is a tree: the root is the house, its children are the floors, the children of the floors are the rooms.

## Rešeni primeri

### Example 1: a pallet or lorries

A bricklayer puts the bags $A$, $B$, $C$ on a pallet one after another, then takes one off, puts $D$ on, then takes off two more. Which bags did he take, and in what order? What is left? What would happen with the same sequence of commands if it were a queue?

**Podatki:** commands: push $A$, push $B$, push $C$, pop, push $D$, pop, pop
**Iščemo:** the order of the elements removed and what is left, for a stack and for a queue

:::formula
Stack: pop removes the **last** element added (LIFO). Queue: remove takes out the **oldest** element (FIFO).
:::

**Rešitev:**

1. The stack after three pushes (top on the right): $A, B, C$. Pop returns $C$, because it was added last.
2. Push $D$: $A, B, D$. Pop returns $D$, then $B$. $A$ is left.
3. The queue after three additions (front on the left): $A, B, C$. Remove returns $A$, because it was first.
4. Add $D$: $B, C, D$. Remove returns $B$, then $C$. $D$ is left.
5. Answer: the stack returns $C, D, B$ and $A$ is left; the queue returns $A, B, C$ and $D$ is left.

### Example 2: address and insertion

A joiner stores $1000$ measurements of boards in an array of integers that starts at address $2000$; each number takes up $4$ bytes. At what address is the element with index $250$? How many moves does a new measurement at the start require (there is still room at the end), and how many changes of pointers would a linked list require?

**Podatki:** $n = 1000$ elements, starting address $2000$, size of an element $4\,\mathrm{B}$, index $i = 250$
**Iščemo:** the address of element $i$, the number of moves for the array, the number of pointer changes for the list

:::formula
address $=$ start $+\; i \cdot$ size; inserting at the start of an array moves all $n$ elements, in a list we change $2$ pointers
:::

**Rešitev:**

1. Address: $2000 + 250 \cdot 4 = 3000$. We calculate it directly, because the elements lie without gaps.
2. Insertion into the array: each of the $1000$ elements moves one place forward to free index $0$. That is $1000$ moves.
3. Insertion into the list: the new node gets a pointer to the old head, and the head points to the new node. That is $2$ changes.
4. Answer: the element is at address $3000$; the array needs $1000$ moves, the list only $2$ pointer changes.

### Example 3: the tree of a house plan

An architect describes a house as a tree. The house has $3$ floors, each floor has $4$ rooms, each room has $2$ windows. How many nodes does the tree have, how many leaves are there and what is the height?

**Podatki:** root: the house; $3$ floors; $4$ rooms per floor; $2$ windows per room
**Iščemo:** the number of nodes, the number of leaves, the height of the tree

:::formula
We count the nodes by levels: the number at a level $=$ the number at the previous level $\cdot$ the number of children. Leaves are nodes without children (here all the nodes at the last level), the height is the number of edges from the root to a leaf.
:::

**Rešitev:**

1. Level $0$: $1$ house.
2. Level $1$: $3$ floors.
3. Level $2$: $3 \cdot 4 = 12$ rooms, because every floor has its own rooms.
4. Level $3$: $12 \cdot 2 = 24$ windows.
5. Altogether there are $1 + 3 + 12 + 24 = 40$ nodes.
6. Windows have no children, so they are leaves: $24$ leaves. The path house → floor → room → window has $3$ edges, so the height is $3$.
7. Answer: the tree has $40$ nodes, $24$ of which are leaves, and a height of $3$.

### Example 4: your turn

A carpenter keeps $1000$ lengths of battens in a program. Each length is an integer of $4$ bytes, and a pointer in a node takes up $8$ bytes. How much memory does an array use, and how much a linked list? How many times as much does the list use?

**Podatki:** $n = 1000$, data $4\,\mathrm{B}$, pointer $8\,\mathrm{B}$
**Iščemo:** the memory of the array, the memory of the list, their ratio

:::formula
array: $n \cdot$ data; list: $n \cdot ($data $+$ pointer$)$
:::

**Rešitev:**

1. Array: $1000 \cdot 4 = 4000$, that is, $4000\,\mathrm{B}$.
2. Each node has data and a pointer. Calculate the memory of the list and the ratio yourself, then check:

:::premisli
How many bytes does the list use, and how many times as much as the array is this?
---
List: $1000 \cdot (4 + 8) = 12000\,\mathrm{B}$. This is $3$ times as much as the array. Pointers cost memory, so a list is not more economical than an array.
:::

## Pogoste napake

- **“I can jump to the fifth node immediately.”** The mistake comes from being used to arrays, where the index gives the address immediately. In a list the address cannot be calculated, because the nodes are not consecutive. Correction: to reach node $k$ you must take $k$ steps along the pointers from the head.
- **Deleting without relinking.** A student deletes node $B$ in the chain $A \to B \to C$ and thinks that is the end of it. But the pointer in $A$ still points to the deleted place, and the nodes after it are lost. Correction: first redirect the pointer in $A$ to $C$, and only then free $B$.
- **Mixing up a stack and a queue.** “Both store elements, so removing returns the same element.” No: a stack returns the last one added (LIFO), a queue the oldest one (FIFO). Correction: for every removal, first ask at which end the element is taken.
- **“A list uses less memory, because it grows as needed.”** It does grow as needed, but every node also carries a pointer. Correction: per element, a list uses more memory than an array; its advantage is flexibility, not economy.

## Povzetek

- Array: elements in one block, access to index $i$ with one calculation, inserting at the start moves everything.
- Linked list: nodes (data + pointer) anywhere in memory; access to node $k$ in $k$ steps, insertion at the start with $2$ pointers, more memory per element.
- Stack: push and pop at the top, LIFO. Queue: add at the back, remove from the front, FIFO.
- Tree: a node can have several children; root, leaves, height. A binary tree has at most two children per node.
- Dynamic allocation: a node gets memory from the heap when we create it; it is freed manually or by the garbage collector.
- The classmate was only half right: an array is better for access by index, a list for frequent insertion and deletion.

## Za izpit

You must be able to state:

- how the elements of an array and how the nodes of a linked list lie in memory (data, pointer, head, ∅), and the formula address $=$ start $+\; i \cdot$ size;
- the cost of operations in an array and in a list: access to element $k$, insertion at the start and at the end, memory per element, change of size;
- the procedure for inserting at the start of a list and for deleting a node, with the correct order of relinking the pointers;
- the definitions of a stack (LIFO, push and pop at the top) and a queue (FIFO, add at the back, remove from the front), and their implementation with a linked list;
- the terms root, parent, child, leaf, height and binary tree, and counting nodes by levels;
- what dynamic allocation is, where a node gets its memory from and how this memory is freed (manually or by the garbage collector).

### Task 1

In a tree every node that is not a leaf has exactly $3$ children, and all the leaves are at level $4$ (the root is at level $0$). Each node stores data of $8$ bytes and $3$ pointers to its children, and each pointer takes up $8$ bytes (in the leaves all three are ∅). (a) How many nodes and how many leaves does the tree have, and what is its height? (b) How much memory does the tree use, and what fraction of all the pointers is ∅? (c) How many times as much memory does the tree use as an array with the same data? (d) We move the same data into a binary tree. What is the smallest possible height?

**Rešitev:**

1. We count the nodes by levels; each level has $3$ times as many as the previous one: $1$, $3$, $9$, $27$, $81$.
2. Altogether there are $1 + 3 + 9 + 27 + 81 = 121$ nodes. The leaves are the nodes at level $4$, so there are $81$ of them. The path from the root to a leaf has $4$ edges, so the height is $4$.
3. One node takes up $8 + 3 \cdot 8 = 32$ bytes, so the tree takes up $121 \cdot 32 = 3872$, that is, $3872\,\mathrm{B}$.
4. Altogether there are $121 \cdot 3 = 363$ pointers. Every node except the root has exactly one parent, so $121 - 1 = 120$ pointers point to a node. There are $363 - 120 = 243$ pointers that are ∅. We also check with the leaves: $81 \cdot 3 = 243$.
5. The fraction of ∅ pointers is $\frac{243}{363} \approx 0.67$, that is, approximately two thirds.
6. An array stores only the data: $121 \cdot 8 = 968$, that is, $968\,\mathrm{B}$. The ratio is $\frac{3872}{968} = 4$.
7. A binary tree has at most $2^r$ nodes at level $r$, because the number at most doubles at every level. A tree of height $5$ has at most $1 + 2 + 4 + 8 + 16 + 32 = 63$ of them, which is less than $121$. A tree of height $6$ has at most $63 + 64 = 127$, which is enough.
8. Answer: the tree has $121$ nodes, $81$ of which are leaves, and a height of $4$; it uses $3872\,\mathrm{B}$, which is $4$ times as much as an array, and approximately $67\,\%$ of its pointers are ∅; the smallest height of a binary tree with $121$ nodes is $6$.

### Task 2

A linked list of integers is stored in memory as follows: the head stores the address $1040$; at address $1040$ there is a node with data $7$ and pointer $1024$; at address $1024$ a node with data $3$ and pointer $1100$; at address $1100$ a node with data $9$ and pointer ∅. We do not store a pointer to the end of the list. Carry out in order: (a) insert $5$ at the start, the new node gets the address $1200$; (b) delete the node with data $3$; (c) insert $4$ at the end, the new node gets the address $1300$. For each operation write down the changes of pointers in the correct order and the number of times a pointer is followed, and justify the order. (d) A list with $1000$ nodes is extended in the same way by $200$ elements at the end. How many times altogether do we follow a pointer, and how many times would we follow one with a pointer to the end?

**Rešitev:**

1. (a) First we write the data $5$ and the pointer $1040$ (the old head) into the new node at address $1200$, and only then set the head to $1200$. In the reverse order we would lose the address $1040$ and the old list would no longer be reachable. No pointers are followed, there are $2$ changes.
2. The list is now $5 \to 7 \to 3 \to 9$ at the addresses $1200$, $1040$, $1024$, $1100$.
3. (b) We need the **predecessor** of the node with data $3$. From the head we get to $1200$ (data $5$), then to $1040$ (data $7$), whose pointer $1024$ points to the node we are looking for. That is $2$ pointers followed.
4. From node $1024$ we read its pointer $1100$ and write it into node $1040$. Only then do we free node $1024$. If we freed it earlier, the pointer in $1040$ would point to a freed place, and node $1100$ would be lost. There is $1$ pointer change.
5. The list is now $5 \to 7 \to 9$ at the addresses $1200$, $1040$, $1100$.
6. (c) We reach the last node by following $3$ pointers: $1200$, $1040$, $1100$. We write the data $4$ and the pointer ∅ into the new node $1300$, then set the pointer in $1100$ to $1300$. We prepare the new node first, so that the list never points to an unfinished node.
7. Final state: head $= 1200$; $1200$: ($5$, $1040$); $1040$: ($7$, $1100$); $1100$: ($9$, $1300$); $1300$: ($4$, ∅). The order of the data is $5, 7, 9, 4$.
8. (d) Before the first addition the list has $1000$ nodes, before the last $1199$. Each time we follow a pointer as many times as there are nodes, altogether $1000 + 1001 + \dots + 1199$. This is the sum of $200$ terms of an arithmetic sequence: $200 \cdot \frac{1000 + 1199}{2} = 219900$.
9. With a pointer to the end, following one pointer is enough for each addition (along the pointer to the end to the last node), altogether $200$: we attach the new node to the last one and move the pointer to the end to it, which is $2$ changes for each addition, altogether $200 \cdot 2 = 400$ changes.
10. Answer: insertion at the start requires following $0$ pointers and $2$ changes, deletion following $2$ pointers and $1$ change, insertion at the end following $3$ pointers and writing $2$ pointers; the final list is $5, 7, 9, 4$. Without a pointer to the end, $200$ additions require following $219900$ pointers, with it only $200$.

### Task 3

State precisely the definitions of a stack and a queue, and describe how each of them is implemented with a singly linked list. Justify why a queue needs a pointer to the end while a stack does not, and why in a queue we remove at the head and add at the end, not the other way round.

**Rešitev:**

1. A stack is a structure in which we add (push) and remove (pop) only at one end, at the top. Pop returns the last element added: LIFO.
2. A queue is a structure in which we add at the back and remove from the front. Remove returns the oldest element: FIFO.
3. A stack with a list: the top is the head. Push is insertion at the start ($2$ pointer changes), pop is removal from the start (we redirect the head to the second node and free the first). Both operations touch only the head, so the number of steps does not depend on the length and a pointer to the end is not needed.
4. A queue with a list: we remove at the head, as with a stack. But we add at the other end. Without a pointer to the end, with $n$ nodes we would have to follow the pointers $n$ times to the last node every time. With a pointer to the end we attach the new node to the last one and move the pointer to it, which is $2$ changes, regardless of $n$.
5. Why not the other way round: if we removed at the end, then after removing the last node we would have to move the pointer to the end to the **last but one** node and set its pointer to ∅. In a singly linked list the pointers point only forwards, so we can reach the last but one node only from the head, by following $n - 1$ pointers. A pointer to the end does not help here.
6. Two special cases: when we add the first element to an empty queue, both the head and the pointer to the end must point to it; when we remove the last element, we must set both to ∅.
7. Conclusion: a stack uses one end of the list, so the head is enough. A queue uses both ends; it is fast only if we add where a pointer to the end is enough and remove where the head is.

## Drugače: Na sliki

Draw memory as a long strip of small boxes with addresses.

- An **array** is one solid stretch of boxes, say from $1000$ to $1012$. There are no arrows, your neighbour is always right beside you.
- A **list** is three boxes at the addresses $1040$, $1024$ and $1100$. Each contains a number and an arrow to the next box. The arrows jump back and forth along the strip.
- Draw a **stack** vertically: a column of crates, and your hand reaches only the top one.
- A **queue** is a horizontal pipe: things enter on the right and leave on the left.
- Draw a **tree** upside down: the root at the top, with branches going down from it to the leaves.

## Drugače: Uporaba v stroki

- An **array** is the picture memory of the screen. A picture with $1920 \times 1080$ pixels and $4$ bytes per pixel takes up $1920 \cdot 1080 \cdot 4 = 8294400$ bytes, approximately $8.3\,\mathrm{MB}$, in one block. The graphics driver calculates the offset of the pixel in row $500$ and column $800$ in one calculation: $(500 \cdot 1920 + 800) \cdot 4 = 3843200$.
- A **linked list** is used by the memory manager: it links the free blocks of the heap into a list of free blocks, where each block stores the address of the next one. It attaches a freed block at the start with $2$ pointer changes. The kernel of an operating system also keeps all its processes in a linked list.
- A **stack** is the call stack of a program. At every method call the parameters and the return address are pushed onto it, and on return they are popped. A thread usually has about $1\,\mathrm{MB}$ of space for it, so recursion that is too deep ends with a stack overflow error.
- A **queue** is a printer queue and a message queue between servers: requests are processed in the order of arrival. A router stores the packets waiting to be sent in a queue.
- A **tree** is a file system (root `/`, folders, files as leaves), the tree of elements of a web page in a browser, and the syntax tree that a compiler builds from a program.

## Preveri se

? Which statement about a stack is correct?
- Pop returns the element that was added first.
~ This is true of a queue (FIFO). A stack works by the LIFO rule.
+ Pop returns the element that was added last.
- Pop can return any element if we know its index.
~ A stack has no access by index; we remove only from the top.
> A stack is LIFO: the last element pushed is at the top and comes out first.

? An array of integers starts at address $400$ and each element takes up $8$ bytes. At what address is the element with index $6$?
- $406$
~ The index must be multiplied by the size of an element; adding just $6$ would be right only for elements of size $1$ byte.
+ $448$
- $456$
~ This is the address of the element with index $7$. Indices start at $0$, so the element with index $6$ is the seventh in order.
- It cannot be calculated, we have to follow pointers.
~ We follow pointers in a linked list. The elements of an array lie consecutively, so we calculate the address.
> $400 + 6 \cdot 8 = 448$.

? A student deleted node $C$ from the list $A \to B \to C \to D$ as follows: 1. finds $C$ from the head; 2. frees the memory of node $C$; 3. end. Where is the mistake?
- In step 1: we must not search for the node from the head.
~ There is no other way; in a list we reach a node only from the head.
- There is no mistake, freeing the memory is enough.
~ The pointer in $B$ still points to the freed place, and $D$ is no longer reachable.
+ A step is missing: the pointer in $B$ must be redirected to $D$ before we free $C$.
> When deleting, we first relink the predecessor ($B \to D$), and only then free the node. Otherwise the list falls apart.

? A program often inserts new elements at the start and rarely reads an element by index. Which is the better choice?
- An array, because access by index is fast.
~ Access by index is rare here, while insertion at the start would move all the elements every time.
+ A linked list, because insertion at the start is only a redirection of $2$ pointers.
- It does not matter, because both structures are equally fast.
~ They are not: an array is faster for access by index, a list for insertion at the start.
> The choice depends on the frequent operations. For frequent insertion at the start a list is better, for frequent access by index an array.

? Lorries arrive at a building site and must be unloaded in the order of arrival. Which structure describes this?
- A stack
~ A stack would first unload the lorry that arrived last; the first one would wait the longest.
+ A queue
- A tree
~ A tree describes a hierarchy (root, children), not the order of arrivals.
> The first to come is the first to be served: FIFO, so a queue.

:::simboli
i | index of an element in an array | | – | counted from 0
n | number of elements | | –
:::
