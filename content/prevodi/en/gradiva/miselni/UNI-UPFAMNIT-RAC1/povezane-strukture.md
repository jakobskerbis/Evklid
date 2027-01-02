---
izvirnik: 3f575ecb1ca0
avtor: AI
stanje: osnutek
---
- Array
  - one contiguous block of memory
  - address $=$ start $+\; i \cdot$ size
  - inserting at the start moves all $n$
- Linked list
  - a node has data and a pointer
  - the head points to the first node, the last one has ∅
  - to node $k$ it takes $k$ steps
- Relinking pointers
  - at the start: first the new node, then the head
  - deleting: first relink the predecessor, then free the node
- Memory allocation
  - a node gets its memory from the heap
  - it is freed manually or by a garbage collector
  - careful: a list is not more economical than an array
- Stack
  - LIFO, push and pop at the top
  - the top is the head of the list
- Queue
  - FIFO, add at the back, remove at the front
  - pointers to the start and to the end
- Tree
  - root, parent, children, leaves
  - the height is the number of edges to the deepest leaf
  - binary tree: a node has at most $2$ children
