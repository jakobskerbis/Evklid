---
izvirnik: 5cc0b195f54b
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

While cooking, you have an app with video recipes open on your phone. The app takes up $2\,\text{GB}$. The phone has $128\,\text{GB}$ of storage and $6\,\text{GB}$ of main memory. When you first open the app, you wait a few seconds, and then the recipe runs smoothly. When you restart the phone, you wait again.

Why does a phone have two different “memories”? Why does an app that is already on the phone need time to open? And who decides which app gets space when music and a timer for the pasta are running at the same time?

The answers lie in the structure of the computer. Once you know them, you can choose a suitable computer for working with data from the field or the laboratory, you understand why a program slows down, and you know what “the program is written in Python” means.

## Razlaga

**The kitchen and the computer.** You know a kitchen, so let us start there. In it there are things you can touch (cooker, worktop, fridge) and instructions you cannot hold (recipes). A computer is divided in the same way:

- **hardware** is the physical parts: processor, memory, disk, screen, keyboard;
- **software** is the programs: sequences of instructions that tell the hardware what to do.

Without a recipe the cook does not know what to cook; without a kitchen a recipe cooks nothing. The same holds for a computer. From here on we build on the differences between a kitchen and a computer.

**The processor: a cook who knows only tiny movements.** The **processor** (CPU, central processing unit) executes instructions. It has an **arithmetic logic unit**, which calculates and compares, and a **control unit**, which takes the instructions in order and carries them out. For every instruction it repeats the same cycle: it fetches the instruction, decodes it and executes it. The first difference from the cook: the processor does not understand “fry the onion”. It knows only very simple instructions, e.g. “add two numbers” or “jump to another instruction”. The second difference: speed. The processor has an internal clock that “beats” steadily; one beat is a **clock cycle**, and in each one the processor completes a step of an instruction. A processor with a clock frequency of $3\,\text{GHz}$ performs $3$ billion clock cycles per second, so $3 \cdot 10^{6}$ in one millisecond.

**Memory: the worktop and the pantry.** A cook does not cook straight from the pantry, but first brings the ingredients to the worktop. A computer also has two kinds of storage:

| property | main memory (RAM) | storage (SSD, hard disk) |
|---|---|---|
| in the kitchen | worktop | pantry, fridge |
| reading speed | very high, about $20\,\text{GB/s}$ | lower, $0.15$ to $3\,\text{GB/s}$ |
| when switched off | the contents are lost | the contents remain |
| usual size | $4$ to $32\,\text{GB}$ | $128\,\text{GB}$ to a few TB |

Here is the third difference: the kitchen worktop stays full when you leave, but RAM loses everything when the power is switched off. That is why you have to **save** your work, that is, move it from the worktop to the pantry.

:::premisli
The recipe app has a size of $2\,\text{GB}$, and it is read from storage at a speed of $500\,\text{MB/s}$. Approximately how many seconds does the first opening take? Why is the second opening almost instant as long as the app is still in RAM?
---
Approximately $\dfrac{2000\,\text{MB}}{500\,\text{MB/s}} = 4\,\text{s}$. When the app is already in RAM, it does not have to be transferred from storage; from RAM at $20\,\text{GB/s}$ the same amount would be read in $0.1\,\text{s}$, that is $40$ times faster. After a restart the RAM is empty, so you wait again.
:::

**Input and output devices.** The keyboard, mouse, microphone, camera and sensors bring data into the computer (**input**). The screen, loudspeaker and printer send it out (**output**). All the parts are connected by **buses**, a kind of corridor between the worktop, the cook and the door.

**The operating system: the head chef.** In a large kitchen the head chef keeps an overview: which cook is free, where there is space on the worktop, when the food goes out. In a computer this is done by the **operating system** (OS), e.g. Windows, macOS, Linux, Android or iOS. Its tasks are the following:

- it schedules the processor: each program gets a short **time slice**, then it is the next one's turn;
- it shares out RAM among the programs and keeps them apart so that they do not corrupt one another's data;
- it manages the files in storage (folders, names, access rights);
- through **drivers** (small programs that know how to operate one type of device) it talks to devices, e.g. to a printer or a camera;
- it provides the user interface (windows, icons, touch).

The difference from the head chef: the OS switches between programs so quickly (every few milliseconds) that they seem to you to run at the same time. The programs that you use yourself (a browser, a spreadsheet, the recipe app) are called **application software**. The OS and the drivers are **system software**.

:::premisli
Ten programs are running at the same time on a tablet in the kitchen, and each gets a slice of $10\,\text{ms}$. Predict: will the pasta timer “be late” if it has to refresh its digits every few tenths of a second?
---
No. The timer gets its turn every $10 \cdot 10\,\text{ms} = 100\,\text{ms}$, that is $10$ times per second. This is enough to refresh the digits every few tenths of a second.
:::

**Programming languages: what language the recipe is in.** The processor understands only **machine code**: sequences of zeros and ones that stand for its simple instructions. Writing like that is like writing a recipe in muscle movements. That is why people write in **high-level programming languages** (Python, C, Java, R), where one statement, e.g. `mean = sum(yields) / len(yields)`, stands for hundreds of machine instructions. In between is **assembly language**: machine instructions written as short words, e.g. `ADD`.

A high-level language has to be translated. There are two ways:

- a **compiler** translates the whole program into machine code in advance; an executable file is produced (e.g. C);
- an **interpreter** reads the program as it goes, statement by statement, and executes it immediately (e.g. Python).

In the kitchen: a compiler is like a translated cookbook given to a foreign cook; an interpreter is like a person standing next to the cook and translating the recipe sentence by sentence.

## Rešeni primeri

### Example 1 (easier): photos of recipes

A high-resolution photo of a dish takes up $4\,\text{MB}$. How many such photos fit on a $64\,\text{GB}$ memory card?

**Podatki:** size of a photo $4\,\text{MB}$, capacity of the card $64\,\text{GB}$, $1\,\text{GB} = 1000\,\text{MB}$
**Iščemo:** the number of photos $N$

:::formula
$N = \dfrac{\text{capacity}}{\text{size of one photo}}$
:::

**Rešitev:**

1. Express both quantities in the same unit: $64\,\text{GB} = 64 \cdot 1000\,\text{MB} = 64000\,\text{MB}$.
2. Divide: $N = \dfrac{64000\,\text{MB}}{4\,\text{MB}} = 16000$.
3. Answer: approximately $16000$ photos fit on the card (slightly fewer, because the file system uses some of the space).

### Example 2: hard disk or SSD

A video recipe with a size of $1.2\,\text{GB}$ has to be loaded into RAM before it is played. A hard disk reads at a speed of $150\,\text{MB/s}$, an SSD at $600\,\text{MB/s}$. How long does loading take in each case?

**Podatki:** size $1.2\,\text{GB}$, $v_{\text{disk}} = 150\,\text{MB/s}$, $v_{\text{SSD}} = 600\,\text{MB/s}$
**Iščemo:** the loading time $t$ for both

:::formula
$t = \dfrac{\text{amount of data}}{\text{reading speed}}$
:::

**Rešitev:**

1. Convert to MB: $1.2\,\text{GB} = 1200\,\text{MB}$, because the speed is given in MB/s.
2. Hard disk: $t = \dfrac{1200\,\text{MB}}{150\,\text{MB/s}} = 8\,\text{s}$.
3. SSD: $t = \dfrac{1200\,\text{MB}}{600\,\text{MB/s}} = 2\,\text{s}$.
4. Answer: from the hard disk we wait $8\,\text{s}$, from the SSD only $2\,\text{s}$, which is four times less.

### Example 3 (harder): how the OS shares out the processor

Four programs are running on a kitchen tablet with one processor core: the recipe, music, messages and a timer. The operating system gives them slices of $10\,\text{ms}$ in turn. How long does the timer wait between two of its slices? How many milliseconds of processor time does it get in one second?

**Podatki:** $4$ programs, slice $10\,\text{ms}$, taking turns in order, $1\,\text{s} = 1000\,\text{ms}$
**Iščemo:** the wait between slices and the timer's processor time in $1\,\text{s}$

:::formula
round $= n \cdot$ slice, wait $= (n - 1) \cdot$ slice
:::

**Rešitev:**

1. One round, in which every program gets one turn: $4 \cdot 10 = 40$ milliseconds.
2. Between two slices of the timer the other three have their turns: it waits $3 \cdot 10 = 30$ milliseconds.
3. One second contains $1000 / 40 = 25$ rounds, because each lasts $40\,\text{ms}$.
4. In every round the timer gets one slice: $25 \cdot 10 = 250$ milliseconds.
5. Answer: the timer waits $30\,\text{ms}$ between slices and in every second it gets $250\,\text{ms}$ of the processor, which is a quarter.

### Example 4: your turn

A phone has $6\,\text{GB}$ of RAM. The operating system uses $2\,\text{GB}$ for itself. The recipe app ($1.5\,\text{GB}$) and music ($0.3\,\text{GB}$) are open. How many more apps of $0.8\,\text{GB}$ each can you open before the OS has to close one or move it out of RAM?

**Podatki:** RAM $6\,\text{GB}$, OS $2\,\text{GB}$, recipes $1.5\,\text{GB}$, music $0.3\,\text{GB}$, new app $0.8\,\text{GB}$
**Iščemo:** the largest whole number of new apps

:::formula
free $= \text{RAM} - \text{OS} - \text{open apps}$, then number $=$ free $: 0.8\,\text{GB}$, rounded down
:::

**Rešitev:**

1. For apps there remain $6 - 2 = 4$ gigabytes.
2. Subtract the apps that are already open and calculate how many new ones fit in as well. Then check:

:::premisli
How much space remains, and how many new apps still fit into RAM?
---
There are $4 - 1.5 - 0.3 = 2.2$ gigabytes free. $\dfrac{2.2}{0.8} = 2.75$, rounded down $2$. You cannot load half an app into RAM, so only two fit.
:::

## Pogoste napake

- **“The phone has 128 GB of memory, so it is fast.”** This mixes up RAM and storage. $128\,\text{GB}$ is the storage (how many files you keep). What counts for programs open at the same time is RAM, which is much smaller.
- **“What is in RAM is saved.”** RAM loses its contents when switched off. An unsaved document disappears, while one saved in storage remains.
- **Mixing GB and MB.** If you divide $1.2\,\text{GB}$ by $150\,\text{MB/s}$ without converting, you get $0.008\,\text{s}$, which is $1000$ times too little. Before dividing, express both quantities in the same unit, and divide the amount by the speed, not the other way round.
- **“The operating system is just the desktop.”** The background and icons are only the interface. At the same time the OS schedules the processor, shares out RAM and manages files and devices, even when you do not see it.
- **“A computer understands Python.”** The processor understands only machine code. A program in Python is executed by an interpreter, while a program in C is first translated into machine code by a compiler.

## Povzetek

- Hardware is the physical parts; software is the programs that tell them what to do.
- The processor (control unit, arithmetic logic unit) fetches, decodes and executes instructions, billions per second.
- RAM is fast and temporary (the worktop); storage (SSD, disk) is slower and permanent (the pantry). A program is loaded from storage into RAM before it is executed.
- Input devices bring data in, output devices send it out; buses connect the parts.
- The operating system schedules the processor in time slices, shares out memory, and manages files and devices (drivers). It is system software; apps are application software.
- The processor understands only machine code. High-level languages are translated by a compiler (in advance) or an interpreter (as it goes).
- Transfer time: $t = \dfrac{\text{amount}}{\text{speed}}$, with the same units.

## Za izpit

You must be able to state:
- the difference between hardware and software, and between system software and application software, each with an example;
- the parts of the processor (control unit, arithmetic logic unit), the cycle “fetch, decode, execute”, and what a clock cycle and the clock frequency are;
- the differences between RAM and storage (speed, permanence when switched off, size) and why a program is loaded into RAM before it is executed;
- the tasks of the operating system, and what a time slice and a driver are;
- what machine code, assembly language and a high-level programming language are, and the difference between a compiler and an interpreter;
- the relations $t = \dfrac{\text{amount}}{\text{speed}}$ and round $= n \cdot$ slice, with the same units.

### Task 1

A drone above a vineyard takes $1200$ photos of $25\,\text{MB}$ each and stores them on a $32\,\text{GB}$ memory card ($1\,\text{GB} = 1000\,\text{MB}$). (a) How much space is left on the card? (b) The card reader reads at a speed of $80\,\text{MB/s}$. How long does it take to transfer all the photos to the SSD? (c) The computer has $16\,\text{GB}$ of RAM. The operating system uses $3\,\text{GB}$, the image processing program $2.5\,\text{GB}$, and every open photo takes up $150\,\text{MB}$ of RAM. How many photos can the program have open at the same time? (d) Processing one group of photos needs $90\,\text{s}$ of processor time. Three other programs run on one processor core alongside it, and all of them get slices of $20\,\text{ms}$ in turn. How long does it take to process the group? How many clock cycles does a processor with a clock frequency of $3\,\text{GHz}$ complete in one slice?

**Rešitev:**

1. All the photos together: $1200 \cdot 25 = 30000$ megabytes, that is $30\,\text{GB}$.
2. On the card there remain $32 - 30 = 2$ gigabytes.
3. Transfer: $t = \dfrac{30000\,\text{MB}}{80\,\text{MB/s}} = 375\,\text{s}$, that is $6\,\text{min}$ and $15\,\text{s}$.
4. The RAM free for photos is $16 - 3 - 2.5 = 10.5$ gigabytes, that is $10500\,\text{MB}$.
5. Photos open at the same time: $\dfrac{10500}{150} = 70$.
6. One round of four programs lasts $4 \cdot 20 = 80$ milliseconds; the processing gets one slice in it, that is $20\,\text{ms}$ of the processor.
7. For $90\,\text{s} = 90000\,\text{ms}$ of processor time it needs $\dfrac{90000}{20} = 4500$ slices, that is $4500$ rounds.
8. Duration: $4500 \cdot 80 = 360000$ milliseconds, that is $360\,\text{s}$ or $6\,\text{min}$. The processing gets a quarter of the processor, so it takes four times longer than $90\,\text{s}$.
9. In one slice ($20\,\text{ms} = 0.02\,\text{s}$) the processor completes $3 \cdot 10^{9} \cdot 0.02 = 6 \cdot 10^{7}$ clock cycles.
10. Answer: $2\,\text{GB}$ remain on the card, the transfer takes $375\,\text{s}$, $70$ photos can be open at the same time, processing the group takes about $6\,\text{min}$, and in one slice the processor completes $6 \cdot 10^{7}$ clock cycles.

### Task 2

The same calculation of the mean yield is written once in C and once in Python. State precisely the path by which each of the programs gets from source code to execution on the processor, and justify what software a computer must have if you only want to run the program on it.

**Rešitev:**

1. Starting point: the processor understands only machine code, sequences of zeros and ones that stand for its simple instructions. It cannot execute a statement in a high-level language directly.
2. C: the compiler translates the whole program into machine code in advance. An executable file is produced, which is kept in storage.
3. When the program is started, the operating system loads the executable file from storage into RAM and assigns it time slices; the processor fetches, decodes and executes its instructions.
4. Python: there is no translation in advance. The interpreter reads the source code as it goes, statement by statement, and executes each statement immediately. What runs on the processor is the interpreter, which is itself a program in machine code.
5. For the program in C the executable file (and the operating system) is therefore enough on the computer; you no longer need the compiler, because it did its work in advance.
6. For the program in Python an interpreter must be installed on the computer, because the translation takes place during execution, again at every start.
7. Conclusion: in both cases the processor executes machine code; the difference is when it is produced (in advance or as it goes) and which program provides it.

### Task 3

Justify whether this statement is true: “If we replace the hard disk in a computer with an SSD, a program that is already loaded into RAM and is only calculating runs faster.”

**Rešitev:**

1. Storage keeps programs and data permanently; before execution a program is loaded into RAM, because storage is too slow for the processor.
2. Faster storage shortens loading: by $t = \dfrac{\text{amount}}{\text{speed}}$ the time is inversely proportional to the reading speed. A program with a size of $1200\,\text{MB}$ loads from a hard disk at $150\,\text{MB/s}$ in $8\,\text{s}$, and from an SSD at $600\,\text{MB/s}$ in $2\,\text{s}$.
3. When the program is in RAM, the processor takes instructions and data from RAM. The speed of calculation is determined by the clock frequency and by the share of time slices that the operating system assigns to the program; storage takes no part in this.
4. Exceptions: the program reads or writes files while it works; or RAM runs out and the operating system has to move parts of programs out of RAM into storage and read them back. In that case the speed of the storage matters again.
5. Conclusion: in general the statement is not true. An SSD speeds up starting, loading and saving, but not the calculations of a program that is already entirely in RAM.

## Drugače: Na sliki

Draw a computer as a layer cake, from bottom to top:

:::risba skica
opis: Three layers as three rectangles of equal width, stacked on top of one another. At the bottom is the hardware (CPU, RAM, SSD, I/O), above it the operating system (schedules, shares out RAM), above that the applications (recipes, spreadsheet). Above the top layer is you, the user. An arrow points from the user to the applications.
območje: 0; 0 .. 20; 8,5
pravokotnik: 0,5; 0,5 .. 9,5; 2,5 | siva
pravokotnik: 0,5; 2,5 .. 9,5; 4,5 | modra
pravokotnik: 0,5; 4,5 .. 9,5; 6,5 | oranžna
napis: 5; 1,5 | hardware | sredina | debelo
napis: 5; 3,5 | operating system | sredina | debelo
napis: 5; 5,5 | applications | sredina | debelo
napis: 5; 7,9 | you, the user | sredina
puščica: 5; 7,4 -> 5; 6,6
napis: 10; 1,5 | CPU, RAM, SSD, I/O | desno
napis: 10; 3,5 | schedules, shares RAM | desno
napis: 10; 5,5 | recipes, spreadsheet | desno
:::

Each layer talks only to its neighbours. An application does not control the disk itself but asks the OS, and the OS controls the disk through a driver.

In the bottom layer, imagine the processor in the middle. To its left is the RAM, connected by a wide, short corridor (fast). Even further to the left is the storage, connected by a narrower corridor (slower). At the top is the door for input (keyboard, sensor), at the bottom the door for output (screen). All data from storage reaches the processor through RAM.

## Drugače: Uporaba v stroki

What happens when a weather station in an orchard sends a measurement and an agronomist opens it in the office?

1. Every $10$ minutes, sensors for temperature, air humidity and leaf wetness (input devices) measure the values, that is $6 \cdot 24 = 144$ measurements per day.
2. A small processor in the station runs a program that reads the values, keeps them in RAM for a moment and writes them to the station's storage. That is why the measurements remain even if the power fails.
3. The station sends the measurements to the office computer. There the operating system receives the data through the driver of the network device and writes it to a file on the SSD.
4. The agronomist opens a program for forecasting apple scab. The operating system loads it from storage into RAM and assigns it time slices of the processor.
5. The program is written in Python or R, so an interpreter executes it. It reads the file of measurements into RAM, and the processor calculates the risk of infection from the temperatures and leaf wetness.
6. The screen (an output device) shows a graph and a warning, and the printer prints a recommendation for spraying.
7. When the agronomist saves the calculation, the result is written from RAM to storage. Only now can it be sent on, or compared with new measurements next year.

This sequence contains all the parts of the lesson: input, processor, RAM, storage, operating system with drivers, programming language, output. Data from a laboratory balance, a milking robot or a tractor terminal follows the same path.

## Preveri se

? A table has the columns “fast but temporary” and “slower but permanent”. Which pair belongs in them, in this order?
+ RAM | SSD
- SSD | RAM
~ The other way round. RAM is fast and loses its contents when switched off; an SSD is slower and keeps them.
- processor | RAM
~ RAM is not permanent: it empties when switched off. Only storage is permanent.
- RAM | RAM
~ The same device cannot be both temporary and permanent; permanent storage is an SSD or a hard disk.
> RAM is the worktop (fast, temporary), an SSD is the pantry (slower, permanent).

? A game with a size of $3\,\text{GB}$ is loaded from an SSD at a speed of $500\,\text{MB/s}$. Approximately how long does loading take?
- approximately $0.006\,\text{s}$
~ This is what you get if you divide $3$ by $500$ without converting GB to MB.
+ approximately $6\,\text{s}$
- approximately $170\,\text{s}$
~ This is $500 : 3$, a division the wrong way round. Time is the amount divided by the speed.
- approximately $1500\,\text{s}$
~ You do not get the time by multiplying ($3000 \cdot 0.5$) but by dividing the amount by the speed.
> $3\,\text{GB} = 3000\,\text{MB}$, $t = \dfrac{3000\,\text{MB}}{500\,\text{MB/s}} = 6\,\text{s}$.

? Why does a computer need RAM even though it has a large SSD?
- Because an SSD cannot store programs.
~ Programs are precisely in storage (the SSD). At start-up the OS transfers them into RAM.
+ Because storage is too slow for the processor, so while working it keeps the program and data in fast RAM.
- Because RAM keeps data even when switched off.
~ Exactly the opposite: RAM loses its contents when switched off; storage is permanent.
> The processor performs billions of steps per second. It has to get data quickly, so the work takes place in RAM, while storage keeps everything permanently.

? The operating system gives every program a slice of $20\,\text{ms}$, and the programs take turns in order. Each program gets its turn every $100\,\text{ms}$ (from the start of one of its slices to the start of the next). How many programs are running?
- $4$
~ This is the number of other programs. The round of $100\,\text{ms}$ also includes the program's own slice.
+ $5$
- $2000$
~ Slices are not multiplied by the round; the round is the sum of the slices of all the programs.
- $0.2$
~ A division the wrong way round ($20 : 100$). There cannot be fewer programs than one.
> Round $=$ number of programs $\cdot$ slice, so $\dfrac{100\,\text{ms}}{20\,\text{ms}} = 5$.

? A smart oven has a screen, buttons, a temperature sensor, a processor and a program that controls the baking according to the chosen recipe. What is the temperature sensor?
- an output device
~ Output devices send data out (screen, heater). The sensor brings data on the temperature into the device.
+ input hardware
- software
~ You can touch the sensor, so it is hardware. The baking program is software.
- the operating system
~ The operating system is a program that manages devices; the sensor is one of the devices it manages.
> The sensor measures the temperature and sends the data to the processor, so it is an input device, that is hardware.

:::simboli
N | number of photos we store | N = \frac{\text{capacity}}{\text{size of one photo}} | – | round down
t | loading time | t = \frac{\text{amount of data}}{\text{reading speed}} | s
n | number of programs that get slices in turn | | – | a round lasts n slices
:::
