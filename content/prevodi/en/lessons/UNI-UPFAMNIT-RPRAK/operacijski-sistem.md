---
izvirnik: b994a66252d7
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

At the beginning of the 1960s a university had a single computer, large and expensive. Physicists and engineers handed in their programs on punched cards, an operator loaded them into a queue, and they got the results a few hours later, often the next day. One forgotten comma meant a lost day. Fernando Corbató and his team at MIT therefore developed the CTSS system, one of the first systems with **time-sharing**: the computer switched in rapid succession between several users sitting at terminals, and each had the feeling of having the machine to themselves.

The idea that one processor divides its time between several programs is the core of every operating system, from a phone to the computer that reads a detector in a physics laboratory. When you understand processes, scheduling, devices and files, you understand why a measurement sometimes “misses” a piece of data, why a command in the shell waits, and how to choose a system for an experiment that must not lose a single event.

## Razlaga

### 1. A tempting idea: programs run at the same time and on their own

When a browser, music and a data acquisition program are running on a laptop at the same time, it seems that every program runs by itself, directly on the processor, and talks to the disk and the screen on its own. If the computer has one core, the programs supposedly run “really at the same time”.

Both claims are wrong. At any moment a processor core executes the instructions of **one** program. The impression of simultaneity arises because the programs take turns every few milliseconds. Nor may programs control the disk or the network card directly: if two programs wrote to the same place on the disk at the same time, they would destroy each other's data. The **operating system** takes care of both.

**Definition.** An *operating system* (OS) is the software that manages the resources of a computer (processor, memory, devices, files) and offers them to programs through uniform, safe services. Its central part is the **kernel**, which runs in the **kernel mode** of the processor and may execute privileged instructions. User programs run in **user mode**.

A program asks the kernel for a service with a **system call**: open a file, read data, create a new process. At the call the processor switches to kernel mode, the kernel does the work and returns the result. The command shell, which you will meet in the next lesson, is an ordinary user program that calls the kernel for every command.

### 2. Processes

**Definition.** A *process* is a program being executed. Besides its code it has its own data, a stack, the state of the registers (including the program counter) and open files. For every process the kernel keeps a **process control block** (PCB) with the identifier PID, the state, the priority and the saved registers.

The same program can run as several processes: two windows of the same editor are two processes with the same code and different data.

During its life a process changes **states**:

- *new*: the kernel is creating it;
- *ready*: it could run, it is waiting for the processor;
- *running*: the processor is executing its instructions;
- *waiting* (blocked): it is waiting for an event, for example the end of a read from the disk;
- *terminated*.

Besides the transitions new → ready and running → terminated, there are only four transitions between the other states: the scheduler selects a ready process (ready → running); the process uses up its time or is preempted by a more important one (running → ready); the process requests input or output (running → waiting); the event happens (waiting → ready). A process never jumps from “waiting” directly to “running”.

When the kernel replaces the process on the processor, it saves the registers of the old one in its PCB and loads the registers of the new one. This is a **context switch**. It takes a few microseconds, and during this time no user program makes progress.

:::premisli
A data acquisition program reads values from a measurement card in a loop and writes them to a file. In which states will you see it if you watch it for a long time, and in which will it spend the most time?
---
You will see it in the states running, waiting and ready. It will spend the most time in the waiting state: reading the card and writing to the disk take much longer than processing a few numbers, and while it waits the kernel gives the processor to other processes.
:::

### 3. Processor scheduling

Which ready process should run next? This is decided by the **scheduler**. Criteria for judging scheduling:

- **waiting time**: how much time a process spends in the ready state;
- **turnaround time**: from arrival to completion;
- **response time**: from arrival to the first run; important for interactive programs;
- **utilisation** of the processor and **throughput** (completed processes per unit of time).

For a process with arrival time $t_\mathrm{p}$, burst time $b$ (the time it needs on the processor) and completion time $t_\mathrm{k}$ we have

$$t_\mathrm{o} = t_\mathrm{k} - t_\mathrm{p}$$

$$t_\mathrm{w} = t_\mathrm{o} - b$$

The main algorithms:

- **FCFS** (first come, first served): processes run to completion in the order of arrival. Simple, but short processes can wait a long time behind a long one (the *convoy effect*).
- **SJF** (shortest job first): selects the process with the shortest burst time. The preemptive version, **SRTF**, preempts the running process if a new one arrives with less time remaining.
- **Priority scheduling**: the process with the highest priority runs. The danger is **starvation** of processes with a low priority; the remedy is *ageing*, gradually raising the priority of those waiting.
- **Round robin** (RR): every process gets a time slice (quantum) $q$; if it does not finish within it, it goes to the back of the queue. Good response time, but more switches.

**Theorem (optimality of SJF).** If all processes are ready at the same time and we run them to completion without preemption, the schedule in order of increasing burst time has the smallest average waiting time of all schedules.

**Proof.** Take any schedule in which two directly consecutive processes $X$ and $Y$ run in the order $X$, $Y$ although $b_X > b_Y$. Swap them. The processes before and after them wait the same time, since the total time $b_X + b_Y$ does not change. Process $Y$ now waits $b_X$ less, while process $X$ waits $b_Y$ more. The total waiting time changes by $b_Y - b_X < 0$, so it decreases. There are finitely many schedules, so an optimal one exists. It cannot contain such a pair, otherwise the swap would improve it further. And a sequence without a neighbouring pair with $b_X > b_Y$ is sorted by increasing burst time. All such schedules differ only in the order of processes with equal burst times and have the same total waiting time. ∎

In practice we do not know the burst times in advance. Systems estimate them from past runs, while modern Linux uses scheduling that divides time fairly between processes and gives an advantage to those that have used little.

:::premisli
In round robin we make the quantum $q$ very large, so that it is longer than all the processes. Which algorithm does RR turn into? And what if $q$ is very small, comparable with a context switch?
---
With a large $q$ every process finishes in its first slice, so RR becomes FCFS. With a very small $q$ the response is excellent, but the processor spends most of its time on context switches and almost none on useful work.
:::

### 4. Devices

Devices (disk, keyboard, measurement card, network) are much slower than the processor. The kernel talks to them through **drivers**, programs that know the details of each device and hide them behind a uniform interface. How do we find out that a device has finished?

- **Polling**: the processor asks the device in a loop whether it is ready. Simple, but it wastes processor time.
- **Interrupts**: when the device finishes, it sends a signal to the processor. The processor interrupts its current work, performs a short handling of the interrupt in the kernel and continues. The process that was waiting becomes ready.
- **DMA** (direct memory access): the device itself transfers a large block of data into memory and triggers one interrupt at the end, not one for every byte.

The kernel also uses **buffers**: data from a device are collected in memory, and the program reads them in larger pieces. In this way fast bursts of data are not lost if the program is not running at that moment.

### 5. Files

**Definition.** A *file* is a named sequence of bytes on permanent storage. A *file system* is the part of an OS that organises files into a **directory tree**, stores their **metadata** (size, owner, permissions, time of modification, location on the disk) and allocates space to them.

The path to a file can be **absolute**, from the root of the tree (`/home/ana/measurements/run1.csv`), or **relative**, from the current directory (`measurements/run1.csv`).

A disk is divided into **blocks** of equal size, often $4096\,\mathrm{B}$. A file occupies a whole number of blocks, so the last block is usually not full. The number of blocks is

$$n_\mathrm{b} = \left\lceil \frac{s}{B} \right\rceil$$

where $s$ is the size of the file, $B$ the size of a block and $\lceil\,\rceil$ denotes rounding up.

Unix-like systems distinguish **permissions** for the owner, the group and others. Each group of three states reading (`r`), writing (`w`) and executing (`x`). The permissions `rwxr-x---` mean: the owner may do everything, the group may read and execute, others nothing. We also write them in octal, each group of three as a sum of $r = 4$, $w = 2$, $x = 1$: the example above is $750$.

## Rešeni primeri

### Example 1: the order in FCFS

On a computer at an experiment three processes are ready at time $0$: the analysis of a spectrum needs $24\,\mathrm{ms}$, reading the detector $3\,\mathrm{ms}$ and writing to a file $3\,\mathrm{ms}$ of processor time. Calculate the average waiting time for FCFS if they arrive in the order analysis, reading, writing, and if they arrive in the order of increasing length (shortest first).

**Podatki:** $b_\mathrm{A} = 24\,\mathrm{ms}$, $b_\mathrm{B} = 3\,\mathrm{ms}$, $b_\mathrm{Z} = 3\,\mathrm{ms}$, all arrive at $t = 0$
**Iščemo:** the average waiting time $\bar{t}$ in both orders

:::formula
In FCFS a process waits until all those before it have finished: $t_\mathrm{w} = t_\mathrm{o} - b$; $\bar{t} = \dfrac{t_{\mathrm{w},1} + t_{\mathrm{w},2} + t_{\mathrm{w},3}}{3}$
:::

**Rešitev:**

1. The order A, B, Z: analysis waits $0$, reading $24$, writing $24 + 3 = 27\,\mathrm{ms}$.
2. $\bar{t} = \dfrac{0 + 24 + 27}{3} = 17\,\mathrm{ms}$.
3. The order B, Z, A: the waiting times are $0$, $3$ and $6\,\mathrm{ms}$, so $\bar{t} = \dfrac{0 + 3 + 6}{3} = 3\,\mathrm{ms}$.
4. Answer: the average waiting time is $17\,\mathrm{ms}$ and $3\,\mathrm{ms}$ respectively. The same jobs give very different results in FCFS depending on the order; the second order is exactly SJF.

### Example 2: round robin

We schedule the same three jobs by round robin with the quantum $q = 4\,\mathrm{ms}$ in the order analysis, reading, writing. Determine the schedule, the average waiting time and the average response time. Neglect context switches.

**Podatki:** $b_\mathrm{A} = 24\,\mathrm{ms}$, $b_\mathrm{B} = 3\,\mathrm{ms}$, $b_\mathrm{Z} = 3\,\mathrm{ms}$, $q = 4\,\mathrm{ms}$, all at $t = 0$
**Iščemo:** the schedule, $\bar{t}$ and the average response time $\bar{t}_\mathrm{r}$

:::formula
$t_\mathrm{o} = t_\mathrm{k} - t_\mathrm{p}$, $t_\mathrm{w} = t_\mathrm{o} - b$; the response time is the time to the first run
:::

**Rešitev:**

1. The schedule: A $0$–$4$, B $4$–$7$ (finishes, because it needs only $3$), Z $7$–$10$ (finishes), then A alone from $10$ to $30$.
2. Completion: A at $30$, B at $7$, Z at $10\,\mathrm{ms}$. Waiting times: A $30 - 24 = 6$, B $7 - 3 = 4$, Z $10 - 3 = 7\,\mathrm{ms}$.
3. $\bar{t} = \dfrac{6 + 4 + 7}{3} \approx 5.67\,\mathrm{ms}$.
4. Response times: A $0$, B $4$, Z $7\,\mathrm{ms}$, average $\dfrac{11}{3} \approx 3.67\,\mathrm{ms}$.
5. Answer: the average waiting time is about $5.7\,\mathrm{ms}$, the response about $3.7\,\mathrm{ms}$. This is much better than FCFS with the long process in front ($17\,\mathrm{ms}$), although nobody knew which job was short.

### Example 3 (exam level): processes with different arrivals

Four processes arrive at different times (in ms): A at $0$ with burst time $8$, B at $1$ with $4$, C at $2$ with $9$ and D at $3$ with $5$. For FCFS, non-preemptive SJF and SRTF determine the schedule and the average waiting time. Which algorithm is the best by this criterion?

**Podatki:** $(t_\mathrm{p}, b)$: A $(0, 8)$, B $(1, 4)$, C $(2, 9)$, D $(3, 5)$, all in ms
**Iščemo:** the schedule and $\bar{t}$ for FCFS, SJF and SRTF

:::formula
$t_\mathrm{w} = t_\mathrm{k} - t_\mathrm{p} - b$; $\bar{t} = \dfrac{1}{4}\sum t_\mathrm{w}$
:::

**Rešitev:**

1. FCFS: A $0$–$8$, B $8$–$12$, C $12$–$21$, D $21$–$26$. Waiting times: A $0$, B $12 - 1 - 4 = 7$, C $21 - 2 - 9 = 10$, D $26 - 3 - 5 = 18$. Average $\dfrac{35}{4} = 8.75\,\mathrm{ms}$.
2. Non-preemptive SJF: at $0$ only A is ready, it runs until $8$. At that time B ($4$), C ($9$), D ($5$) are waiting: first B $8$–$12$, then D $12$–$17$, then C $17$–$26$.
3. Waiting times for SJF: A $0$, B $8 - 1 = 7$, D $12 - 3 = 9$, C $17 - 2 = 15$. Average $\dfrac{31}{4} = 7.75\,\mathrm{ms}$.
4. SRTF: at $1$ B arrives with $4$ and A has $7$ remaining, so B preempts A. B $1$–$5$. At $5$ the remaining times are A $7$, C $9$, D $5$: D $5$–$10$, then A $10$–$17$, then C $17$–$26$.
5. Waiting times for SRTF: A $17 - 0 - 8 = 9$, B $5 - 1 - 4 = 0$, C $26 - 2 - 9 = 15$, D $10 - 3 - 5 = 2$. Average $\dfrac{9 + 0 + 15 + 2}{4} = 6.5\,\mathrm{ms}$.
6. Answer: FCFS $8.75\,\mathrm{ms}$, SJF $7.75\,\mathrm{ms}$, SRTF $6.5\,\mathrm{ms}$. SRTF is the best, because it allows short processes to overtake long ones even while these are running. The price is additional switches and the danger of starvation of the long process C.

### Example 4: your turn

A measurement system saves $1000$ files with $10\,000\,\mathrm{B}$ of data each on a disk with blocks of $4096\,\mathrm{B}$. How much disk space do they occupy, and how much of it is unused?

**Podatki:** $N = 1000$ files, $s = 10\,000\,\mathrm{B}$, $B = 4096\,\mathrm{B}$
**Iščemo:** the occupied space and the unused space

:::formula
$n_\mathrm{b} = \left\lceil \dfrac{s}{B} \right\rceil$; occupied $= N\,n_\mathrm{b}\,B$
:::

**Rešitev:**

1. Blocks per file: $\dfrac{10\,000}{4096} \approx 2.44$, rounded up $n_\mathrm{b} = 3$.
2. Calculate the space occupied by all the files and the difference from the actual size of the data.

:::premisli
How much space is occupied and how much is unused?
---
One file occupies $3 \cdot 4096 = 12\,288\,\mathrm{B}$, of which $2288\,\mathrm{B}$ is unused. All $1000$ occupy $12\,288\,000\,\mathrm{B}$ (about $12.3\,\mathrm{MB}$), of which about $2.3\,\mathrm{MB}$ or $19\,\%$ is unused. With many small files it is better to collect the measurements in fewer larger files.
:::

## Pogoste napake

- **“On one core, programs run at the same time.”** They run alternately; the simultaneity is only apparent. They run truly in parallel only on several cores.
- **“A process is the same thing as a program.”** A program is a file with code, a process is this code being executed with its own data and state. One program can run as several processes.
- **“After waiting, a process runs immediately.”** When the event occurs, the process becomes ready and waits for the scheduler to select it.
- **“Round robin is always the best.”** RR has a good response, but for long batch jobs it has a worse average waiting time than SJF and more switches.
- **“A file occupies as much space as its size.”** It occupies a whole number of blocks, so small files waste a lot of space.

## Povzetek

- An OS manages resources and offers them to programs. The kernel runs in kernel mode; programs call it with system calls.
- A process is a program being executed, with a PCB. States: new, ready, running, waiting, terminated. A context switch costs time.
- Scheduling criteria: waiting time, turnaround time, response time, utilisation. $t_\mathrm{o} = t_\mathrm{k} - t_\mathrm{p}$, $t_\mathrm{w} = t_\mathrm{o} - b$.
- FCFS (convoy), SJF (optimal average waiting time, proof by exchange), SRTF, priority (starvation, ageing), RR with quantum $q$.
- Devices: drivers, polling, interrupts, DMA, buffers.
- Files: directory tree, absolute and relative paths, metadata, blocks $n_\mathrm{b} = \lceil s/B \rceil$, `rwx` permissions and octal notation.

## Za izpit

You must be able to state:

- the definition of an OS, the kernel, kernel mode and user mode, and a system call;
- the definition of a process, the contents of the PCB, the states and the allowed transitions;
- the scheduling criteria and algorithms, and the theorem on the optimality of SJF, with its proof;
- the difference between polling, interrupts and DMA;
- the structure of a file system, the allocation of blocks and permissions.

### Task 1

For the processes from Example 3 (A $(0, 8)$, B $(1, 4)$, C $(2, 9)$, D $(3, 5)$) use round robin with the quantum $q = 3\,\mathrm{ms}$. A newly arrived process joins the queue before the process whose slice has just expired. (a) Determine the schedule, the average waiting time and the average response time. (b) Compare with SRTF. (c) Every context switch between two different processes takes $0.5\,\mathrm{ms}$. What fraction of the time does the processor spend on switches?

**Rešitev:**

1. At $0$ A runs $0$–$3$. Meanwhile B, C, D arrive, so the queue is B, C, D, A.
2. B $3$–$6$, C $6$–$9$, D $9$–$12$, A $12$–$15$, B $15$–$16$ (finishes), C $16$–$19$, D $19$–$21$ (finishes), A $21$–$23$ (finishes), C $23$–$26$ (finishes).
3. Waiting times: A $23 - 0 - 8 = 15$, B $16 - 1 - 4 = 11$, C $26 - 2 - 9 = 15$, D $21 - 3 - 5 = 13$. Average $\dfrac{54}{4} = 13.5\,\mathrm{ms}$.
4. Response times: A $0$, B $3 - 1 = 2$, C $6 - 2 = 4$, D $9 - 3 = 6$; average $3\,\mathrm{ms}$.
5. (b) SRTF: waiting $6.5\,\mathrm{ms}$, responses A $0$, B $0$, C $15$, D $2$, average $\dfrac{17}{4} = 4.25\,\mathrm{ms}$. RR has a waiting time twice as long but a shorter average response, and no process waits longer than $6\,\mathrm{ms}$ for its first run.
6. (c) The schedule has $10$ slices, so $9$ switches: $9 \cdot 0.5 = 4.5\,\mathrm{ms}$. The total time is $26 + 4.5 = 30.5\,\mathrm{ms}$, the fraction for switches $\dfrac{4.5}{30.5} \approx 0.148$, that is, about $15\,\%$.
7. Answer: RR with $q = 3\,\mathrm{ms}$ gives an average waiting time of $13.5\,\mathrm{ms}$ and a response of $3\,\mathrm{ms}$; with switches it spends about $15\,\%$ of the time on overhead, so such a small quantum is too expensive for these processes.

### Task 2

State precisely the theorem on the optimality of SJF with all its conditions and prove it. Justify why the theorem does not hold if the processes arrive at different times and we may not preempt them.

**Rešitev:**

1. Theorem: if all processes are ready at the same time and run without preemption, the schedule in order of increasing burst time has the smallest average waiting time.
2. Proof by swapping neighbouring processes $X$, $Y$ with $b_X > b_Y$: the other processes wait the same time, $Y$ waits $b_X$ less and $X$ waits $b_Y$ more, so the total waiting time decreases by $b_X - b_Y > 0$. A schedule without such a pair is sorted by burst time.
3. With different arrivals the scheduler does not know the future processes. Example 3: at $0$ SJF starts A ($8\,\mathrm{ms}$), because it is the only one, although the shorter B arrives at $1$. If at $0$ we left the processor idle for $1\,\mathrm{ms}$ and started with B, the average could be smaller.
4. Let us check: B $1$–$5$, D $5$–$10$, A $10$–$18$, C $18$–$27$ gives the waiting times $0$, $2$, $10$, $16$, average $7\,\mathrm{ms}$, which is less than $7.75\,\mathrm{ms}$ for SJF. Swapping neighbours is not allowed here, because a process cannot run before its arrival.
5. So with different arrivals non-preemptive SJF is not necessarily optimal; with preemption, SRTF is optimal with respect to the average waiting time.

### Task 3

A data acquisition program makes a system call to read $1\,\mathrm{MB}$ of measurements from the disk. Describe step by step what happens, which states the process goes through and which parts of the OS it uses. Justify why DMA is better here than an interrupt for every byte.

**Rešitev:**

1. The program makes the system call `read`; the processor switches to kernel mode.
2. The kernel checks the permissions and finds the blocks of the file in the metadata of the file system. If the data are not already in the buffer, the disk driver orders the read.
3. The process goes from the running state to the waiting state; the scheduler selects another ready process.
4. The disk transfers the blocks directly into memory with DMA and triggers one interrupt at the end.
5. Handling the interrupt moves the process to the ready state. When the scheduler selects it, it continues to run; the kernel copies the data for it and returns from the system call.
6. DMA: with an interrupt for every byte there would be $10^6$ interrupts; if each costs about $1\,\mu\mathrm{s}$, the processor would spend about $1\,\mathrm{s}$ on handling interrupts alone. With DMA there is one interrupt per transfer, and the processor does other work in the meantime.

## Drugače: Korak za korakom s številkami

A measurement card prepares a new piece of data every millisecond. Let us compare polling and interrupts.

1. *Polling:* the program checks the card every $10\,\mu\mathrm{s}$, and each check costs $1\,\mu\mathrm{s}$. The fraction of the processor: $\frac{1}{10} = 10\,\%$, regardless of whether a piece of data is ready.
2. In one millisecond there are $100$ checks and only one finds a piece of data: $99$ of them are in vain.
3. *Interrupts:* handling one interrupt costs $5\,\mu\mathrm{s}$, and there is one interrupt per millisecond. The fraction: $\frac{5}{1000} = 0.5\,\%$.
4. So interrupts are twenty times cheaper.
5. But if the card prepared a piece of data every $4\,\mu\mathrm{s}$, the interrupts would use more time than is available: $\frac{5}{4} > 1$. That is why for very fast devices we use DMA or polling in short bursts.

## Drugače: Uporaba v stroki

- *Data acquisition in physics.* In experiments where a detector emits thousands of events per second, real-time systems are used, which guarantee that the handling of an interrupt starts within a known maximum time. An ordinary desktop OS does not guarantee this.
- *Servers and clusters.* Job schedulers on computing clusters (physicists run simulations with them) use priorities and quotas similar to process scheduling, only at the level of whole computers.
- *Phones.* A mobile OS often freezes or terminates a background process to save the battery; that is why an app that measures in the background needs special permission.
- *Security.* The separation of kernel mode and user mode and the file permissions prevent an error in one program from corrupting the data of another user.

## Drugače: Bolj natančno

Besides the processor the kernel also manages **memory**. Every process sees its own **virtual address space**, which the kernel maps to physical memory in pages (often $4\,\mathrm{KiB}$) with the help of the hardware unit MMU. So a process cannot read the memory of another process, and pages that are not needed at the moment can be on the disk.

Several **threads** can run within a process. Threads share memory and open files, and each has its own stack and registers. A switch between threads of the same process is cheaper than a switch between processes, but shared data require coordination (locks), otherwise **race conditions** arise.

Modern schedulers do not know the burst times in advance. The multilevel feedback queue algorithm (MLFQ) gives a new process a high priority and a short quantum; if it uses up the whole quantum, it is moved to a lower queue with a longer quantum. Interactive processes, which quickly fall asleep waiting for input, thus stay at the top, while long computational processes sink downwards, which approximately imitates SJF without knowing the burst times.

## Preveri se

? Which state is not one of the states of a process?
- ready
~ A process is ready when it can run and is waiting only for the processor.
- waiting
~ A process in the waiting state is waiting for an event, for example for the disk.
+ compiled
- running
~ In the running state the processor executes the instructions of the process.
> Compilation is the conversion of source code into machine code, before the program even exists as a process; the states are new, ready, running, waiting, terminated.

? Three processes with burst times $6$, $2$ and $4\,\mathrm{ms}$ are ready at time $0$ and run by FCFS in this order. What is the average waiting time?
- $4\,\mathrm{ms}$
~ This is the average burst time of the processes, not the average waiting time.
+ $\frac{14}{3} \approx 4.67\,\mathrm{ms}$
- $\frac{8}{3} \approx 2.67\,\mathrm{ms}$
~ This is the average for SJF (the order $2$, $4$, $6$); in FCFS the longest goes first.
> The waiting times are $0$, $6$ and $6 + 2 = 8\,\mathrm{ms}$, the sum is $14$, the average $\frac{14}{3}\,\mathrm{ms}$.

? In round robin you reduce the quantum from $20$ to $1\,\mathrm{ms}$, and a context switch takes $0.1\,\mathrm{ms}$. What happens?
- The processor does more useful work, because the processes get their turn sooner.
~ Faster switching improves the response but not the useful work; this decreases because of the switches.
+ The response time improves, but the fraction of time spent on switches rises from about $0.5\,\%$ to about $9\,\%$.
- Nothing, because a switch is negligibly short.
~ With a quantum of $1\,\mathrm{ms}$, $0.1\,\mathrm{ms}$ is already a tenth of a slice, which is not negligible.
> The fraction for a switch is $\frac{0.1}{20.1} \approx 0.5\,\%$ and $\frac{0.1}{1.1} \approx 9\,\%$ respectively.

? A student describes a read from the disk: “1) The process makes a system call. 2) The process goes to the waiting state. 3) The disk triggers an interrupt when it finishes. 4) The process immediately runs again.” Which step is wrong?
- Step 1.
~ A read from the disk does require a system call, because the kernel manages the devices.
- Step 2.
~ During the read the process really does wait and does not use the processor.
- Step 3.
~ The disk really does report the end of the transfer with an interrupt.
+ Step 4.
> After the interrupt the process becomes ready; it runs only when the scheduler selects it.

? A data acquisition program occasionally loses data when somebody starts a large simulation on the same computer. What is the most likely cause?
- The simulation overwrites the file with the measurements.
~ File permissions and separate address spaces prevent one process from writing to another's file without permission.
+ The acquisition does not get its turn for a long time, the buffer of the measurement card fills up and new data are lost.
- The disk cannot write two files at the same time.
~ The kernel puts the writes in order and carries them out one after another; the disk does not lose data because of two files.
> The solution is a higher priority for the acquisition process, a larger buffer or a real-time OS.

:::simboli
t_\mathrm{o} | turnaround time | t_\mathrm{o} = t_\mathrm{k} - t_\mathrm{p} | ms
t_\mathrm{k} | completion time of the process | | ms
t_\mathrm{p} | arrival time of the process | | ms
t_\mathrm{w} | waiting time | t_\mathrm{w} = t_\mathrm{o} - b | ms
b | burst time of the process on the processor | | ms
\bar{t} | average waiting time | | ms
\bar{t}_{\mathrm{r}} | average response time | | ms
t_{\mathrm{w},1}, t_{\mathrm{w},2}, t_{\mathrm{w},3} | waiting times of the individual processes | | ms
n_\mathrm{b} | number of blocks of the file | n_\mathrm{b} = \lceil s/B \rceil | –
s | size of the file | | B
B | size of a block | | B
N | number of files | | –
q | quantum (time slice) | | ms
:::
