---
izvirnik: c61d9553b651
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In a workshop a CNC machine is milling a steel plate. Its program is a sequence of lines such as `G1 X120 Y80 F300`: move the tool in a straight line to the point $(120, 80)$ with a feed rate of $300\,\mathrm{mm/min}$. The machine does not know what a “slot” or a “hole” is; it knows only movements. A few floors higher, an engineer writes a query in a materials database: “find all steels with a yield strength above $300\,\mathrm{MPa}$ and sort them by price”. She does not say *how* the computer should search; she says only *what* she wants.

Both situations hide the same structure: an instruction to a machine can be written very close to what the machine carries out directly, or very close to what a human wants. In between there are several levels. Programming languages are arranged on the same ladder, from the zeros and ones that a processor understands to languages in which you describe only the desired result.

When you choose a language for a task (controlling a measuring device, processing measurements, a database of samples), you choose a level on this ladder. Below you will learn:

- what **machine language**, **assembly language**, **high-level languages** and **fourth-generation languages** are,
- how a program reaches the processor: **assembler**, **compiler**, **interpreter**,
- what you gain and what you lose at each level (speed, control, portability, speed of writing).

## Razlaga

**The ladder of languages.** First the picture. The processor is at the bottom, and the higher you go, the closer everything is to a human:

:::risba skica
opis: A ladder of five layers above the processor, from bottom to top. 1st generation: 00101101, machine language. 2nd generation: ADD 13, assembly language. 3rd generation: C, Java, HOW, readable. 4th generation: SQL, WHAT I want. 5th generation: Prolog, rules, logic. At the very bottom is the PROCESSOR.
območje: 0; 0 .. 30; 12
pravokotnik: 0; 0 .. 30; 2 | siva
napis: 15; 1 | PROCESSOR | sredina | debelo
pravokotnik: 0; 2 .. 30; 12
črta: 0; 4 -> 30; 4
črta: 0; 6 -> 30; 6
črta: 0; 8 -> 30; 8
črta: 0; 10 -> 30; 10
napis: 0,6; 11 | 5th gen. | desno
napis: 7; 11 | Prolog | desno
napis: 16; 11 | rules, logic | desno
napis: 0,6; 9 | 4th gen. | desno
napis: 7; 9 | SQL | desno
napis: 16; 9 | WHAT I want | desno
napis: 0,6; 7 | 3rd gen. | desno
napis: 7; 7 | C, Java | desno
napis: 16; 7 | HOW, readable | desno
napis: 0,6; 5 | 2nd gen. | desno
napis: 7; 5 | ADD 13 | desno
napis: 16; 5 | assembly lang. | desno
napis: 0,6; 3 | 1st gen. | desno
napis: 7; 3 | 00101101 | desno
napis: 16; 3 | machine lang. | desno
:::

Each level hides the details of the one below. One line at a higher level means many lines at a lower one. We will now walk up the ladder from bottom to top with the same tiny calculation.

**The teaching processor.** To see real instructions, let us imagine a simple processor. It has one register, the **accumulator** (ACC), in which it calculates, and a memory of $16$ cells with addresses from $0$ to $15$. Every instruction is $8$ bits long: the upper $4$ bits are the **operation code** (what to do), the lower $4$ bits are the **address** of a cell. Each cell holds $16$ bits: an instruction occupies the lower $8$, and a data value is an integer from $-32\,768$ to $32\,767$.

- `0001` LOAD $a$: loads the contents of cell $a$ into ACC
- `0010` ADD $a$: increases ACC by the contents of cell $a$
- `0011` SUB $a$: subtracts the contents of cell $a$ from ACC
- `0100` STORE $a$: stores ACC in cell $a$
- `0101` JZ $a$: jumps to instruction $a$ if ACC $= 0$
- `0110` JMP $a$: always jumps to instruction $a$
- `0111` JN $a$: jumps to instruction $a$ if ACC $< 0$
- `0000` HALT: stops

The instructions are executed in order from address $0$, unless a jump specifies otherwise. The program and the data are in the same memory; this is the **von Neumann architecture**, which almost all of today's computers have.

**1. Machine language (1st generation).** **Definition.** Machine language is the set of instructions that a processor executes directly, written as binary numbers. Every family of processors (x86 in laptops, ARM in phones) has its own *instruction set*. A program that adds the lengths of two bars from cells $13$ and $14$ and stores the sum in cell $12$ is, in machine language:

```text
0001 1101
0010 1110
0100 1100
0000 0000
```

We read it using the binary notation from the previous lesson: `0001` is LOAD, `1101` is $13$. We write it more briefly in hexadecimal: `1D 2E 4C 00`. The processor understands nothing else.

*Preizkus:* how many different operation codes do $4$ bits allow? ($2^4 = 16$; we use $8$ of them.)

**2. Assembly language (2nd generation).** **Definition.** Assembly language is machine language written with short word labels for the instructions (**mnemonics**: LOAD, ADD) and with names instead of numbers. The same program:

```text
LOAD 13   ; ACC = bar 1
ADD 14    ; ACC = ACC + bar 2
STORE 12  ; sum into cell 12
HALT
```

The program that translates assembly code into machine code is the **assembler**. The essential point is the **one-to-one** ratio: every line is exactly one machine instruction. Assembly language is therefore tied to one family of processors, just like machine language. The programmer has complete control over the registers and memory, so we still use it today for the most critical parts: starting up a computer, drivers, microcontrollers in sensors.

*Preizkus:* can the same assembly program run without changes on an ARM processor and an x86 one? (No: they have different instructions and registers.)

**3. High-level languages (3rd generation).** **Definition.** A high-level programming language is independent of the processor and uses notation close to mathematics and natural language: named variables, expressions, conditions, loops, functions. The same calculation in C or Python is a single line:

```python
length = bar1 + bar2
```

One statement of a high-level language is translated into several machine instructions. Because the language is not tied to a processor, the program is **portable** at the level of source code: we compile it separately for each processor. This group includes Fortran (1957, the first widely used high-level language, for scientific computing), C, C++, Java, C#, Python, JavaScript.

A high-level language reaches the processor in two ways.

- A **compiler** reads the whole source program and translates it **in advance** into machine code; an executable file is produced, which runs without the compiler. Examples: C, C++, Fortran. It reports errors in the code before the program even runs.
- An **interpreter** reads the program **as it runs**, statement by statement, and executes each one immediately. There is no separate executable file; the interpreter must be on the computer. Examples: Python, JavaScript, bash.

A middle way is common: Java and C# are translated into **intermediate code (bytecode)** for a virtual machine, which translates it into machine code during execution (**JIT** compilation, *just in time*). Bytecode is portable even as a file.

:::premisli
Why does a compiled C program with a long loop of millions of repetitions usually run faster than the same program executed by an interpreter?
---
A compiler does the work of translation once, in advance, and also optimises the code while doing so. An interpreter has to read and parse every statement in the loop again at each repetition, which is extra work on top of the calculation itself. Over a million repetitions this overhead adds up.
:::

High-level languages are also divided by **style** (paradigm): **procedural** (a sequence of instructions and functions, C), **object-oriented** (data and procedures together in objects, Java), **functional** (computation as the composition of functions, Haskell). The procedural and object-oriented styles are **imperative**: the programmer describes *how* to reach the result, with a sequence of instructions that change the values of variables. The functional style, by contrast, is already **declarative**: a program is a composition of functions without changing variables, and the compiler chooses the order of computation. The most widely used high-level languages (C, Java, Python) are mainly imperative, so below we will compare them with 4GLs.

**4. Fourth-generation languages.** **Definition.** Fourth-generation languages (4GLs) are intended for a particular field and are **declarative**: you describe *what* you want, and the system itself chooses *how*. The best known is SQL for databases:

```sql
SELECT name FROM materials
WHERE yield_strength > 300
ORDER BY price;
```

We do not write a loop over the rows and do not decide on the order of the search: the database management system chooses the procedure itself, e.g. it uses an index. 4GLs also include report and form generators, and languages for high-level statistics and mathematics (a formula in a spreadsheet, a regression command in a statistics package). The price of convenience: the language is good only in its own field; you cannot write a general program (a driver, a game) in SQL.

The **5th generation** usually means logic programming (Prolog): you give facts and rules, and the system itself searches for a solution. This division into generations is historical and not sharp; Python, for example, also has declarative elements.

:::premisli
An engineer has to read a sensor on a microcontroller in a measuring cell $10\,000$ times per second and control the response within a precisely specified time. Another has to select, from a database of $50\,000$ tests, the samples that broke below $200\,\mathrm{MPa}$. Which level of the ladder do you choose for each task, and why?
---
The first task needs complete control over timing and hardware: C, which is compiled into machine code, and for the most critical part even assembly language. The second is a query on data, which SQL describes in one line and the database system executes efficiently; writing a loop in a lower-level language would take longer and be more prone to errors.
:::

**What we gain and lose.** A comparison by level (“+” means an advantage; “speed” means the speed of the program and control over the machine, “writing” means ease of writing and portability):

| level | speed | writing |
|---|---|---|
| machine | $+ + +$ | $-$ |
| assembly | $+ + +$ | $-$ |
| high-level | $+ +$ | $+ +$ |
| 4GL | $+$ | $+ + +$ |

Going up, **abstraction** increases: fewer lines, fewer errors, portability. Going down, **control** over the machine increases.

## Rešeni primeri

### Example 1 (easier)

Two steel bars with lengths $600\,\mathrm{cm}$ and $450\,\mathrm{cm}$ are welded together with an overlap of $30\,\mathrm{cm}$. The lengths are in cells $13$, $14$ and $15$ of the teaching processor. Write a program in assembly language that writes the length of the welded bar into cell $12$, and translate it into machine code (binary and hexadecimal).

**Podatki:** $L_1 = 600\,\mathrm{cm}$ in cell $13$, $L_2 = 450\,\mathrm{cm}$ in cell $14$, overlap $p = 30\,\mathrm{cm}$ in cell $15$, result into cell $12$; instruction = $4$ bits of code + $4$ bits of address
**Iščemo:** the assembly program, the machine code, the value in cell $12$

:::formula
$L = L_1 + L_2 - p$. Codes: LOAD `0001`, ADD `0010`, SUB `0011`, STORE `0100`, HALT `0000`.
:::

**Rešitev:**

1. Break the calculation into steps that the processor knows: load $L_1$, add $L_2$, subtract $p$, store.
2. Assembly program: `LOAD 13`, `ADD 14`, `SUB 15`, `STORE 12`, `HALT`.
3. Write the addresses in binary: $13 = 1101_2$, $14 = 1110_2$, $15 = 1111_2$, $12 = 1100_2$.
4. Machine code: `0001 1101`, `0010 1110`, `0011 1111`, `0100 1100`, `0000 0000`.
5. Write each group of four bits as one hexadecimal digit: `1D 2E 3F 4C 00`.
6. Execution: ACC $= 600$, then $600 + 450 = 1050$, then $1050 - 30 = 1020$; this is stored.
7. Answer: the program has $5$ instructions (`1D 2E 3F 4C 00`), cell $12$ contains $1020$, and the welded bar is $1020\,\mathrm{cm}$ long.

### Example 2

The memory of the teaching processor contains, from address $0$ onwards, the machine code `1D 2D 2E 2E 4F 00`. Cell $13$ contains $120$ and cell $14$ contains $80$ (the sides of a rectangular metal sheet in millimetres). Work out the assembly program, trace the value of ACC and say what the program calculates.

**Podatki:** machine code `1D 2D 2E 2E 4F 00`, $M[13] = 120$, $M[14] = 80$ (in mm)
**Iščemo:** the assembly code, the values of ACC, the meaning of the result

:::formula
The first hexadecimal digit is the operation code, the second is the address; `1` LOAD, `2` ADD, `4` STORE, `0` HALT; $\mathrm{D} = 13$, $\mathrm{E} = 14$, $\mathrm{F} = 15$.
:::

**Rešitev:**

1. Take it apart (*disassemble* it): `1D` = LOAD 13, `2D` = ADD 13, `2E` = ADD 14, `2E` = ADD 14, `4F` = STORE 15, `00` = HALT.
2. ACC in order: after LOAD $120$, after the first ADD $120 + 120 = 240$.
3. After the second ADD $240 + 80 = 320$, after the third $320 + 80 = 400$.
4. STORE writes $400$ into cell $15$; HALT stops the processor.
5. The program calculates $2a + 2b$, that is the perimeter of a rectangle with sides $a$ and $b$.
6. Answer: the perimeter of the sheet is $400\,\mathrm{mm}$, written in cell $15$. In a high-level language this would be a single line, `perimeter = 2*a + 2*b`; the teaching processor has no multiplication, so the program adds the same cell twice.

### Example 3 (harder)

A warehouse has $n$ identical steel plates of mass $m$. The teaching processor has no multiplication instruction. (a) Write an assembly program that calculates the total mass $S = n \cdot m$ with a loop. Cells: $12$: $n$, $13$: $m$, $14$: $S$ (initially $0$), $15$: the constant $1$. (b) Translate it into machine code. (c) How many instructions does the processor execute for $n = 3$, and how many for $n = 1000$? (d) Write the same calculation in a high-level language and in SQL, if the plates are rows of the table `plates` with the column `mass`.

**Podatki:** $M[12] = n$, $M[13] = m$, $M[14] = 0$, $M[15] = 1$; instructions LOAD, ADD, SUB, STORE, JZ, JMP, HALT; $n = 3$ and $n = 1000$
**Iščemo:** the assembly program, the machine code, the number of executed instructions, the notation at higher levels

:::formula
Loop: while $n \ne 0$, add $m$ to $S$ and decrease $n$ by $1$. Codes: JZ `0101`, JMP `0110`. Number of executed instructions = (instructions in one pass) $\cdot\, n$ + instructions on exit.
:::

**Rešitev:**

1. (a) Plan: at the start of the loop we check $n$; if it is $0$, we jump to the end. Otherwise we decrease $n$ and add $m$ to $S$, then jump to the start.
2. Program (address: instruction):
```text
0: LOAD 12   ; ACC = n
1: JZ 8      ; n = 0 -> end
2: SUB 15    ; n - 1
3: STORE 12
4: LOAD 14   ; ACC = S
5: ADD 13    ; S + m
6: STORE 14
7: JMP 0
8: HALT
```
3. (b) Machine code: `1C 58 3F 4C 1E 2D 4E 60 00`; in `58`, `5` is the code for JZ and `8` is the target address; in `60`, `6` is the code for JMP and `0` is the target.
4. (c) One pass through the loop executes the instructions at addresses $0$ to $7$, that is $8$ instructions. On exit, LOAD, JZ (which jumps) and HALT are also executed, that is $3$.
5. For $n = 3$: $8 \cdot 3 + 3 = 27$ instructions; at the end $S = 3m$, and cell $12$ contains $0$, because the loop has used up $n$.
6. For $n = 1000$: $8 \cdot 1000 + 3 = 8003$ instructions. The number grows linearly with $n$, because the teaching processor multiplies by repeated addition; real processors have a multiplication instruction.
7. (d) High-level language (Python): `S = n * m`; the compiler or interpreter itself chooses the machine instruction for multiplication.
8. SQL (4GL): `SELECT SUM(mass) FROM plates;` Here we give neither $n$ nor a loop: the system itself counts and adds up the rows, so it works even if the plates are not identical.
9. Answer: the loop with $9$ instructions (`1C 58 3F 4C 1E 2D 4E 60 00`) executes $27$ instructions for $n = 3$ and $8003$ for $n = 1000$. At level 3 the same calculation is one expression, at level 4 it is one query that describes only the desired result.

### Example 4: your turn

In the loop from Example 3, the contents of cell $12$ are $0$ at the end. How would you change the program so that it preserves $n$?

**Podatki:** the program from Example 3; cell $11$ is free
**Iščemo:** a change that preserves the value of $n$

:::formula
We make a copy of a value with LOAD from the original cell and STORE into a free cell.
:::

**Rešitev:**

1. The loop must count in another cell, not in $12$.
2. At the start we add two instructions that copy $n$ into cell $11$, and in the loop we replace every address $12$ with $11$.
3. Finish it yourself: write down the two instructions at the start and think about what happens to the target addresses of the jumps.

:::premisli
What is the corrected program?
---
`0: LOAD 12`, `1: STORE 11`, then the loop from address $2$: `LOAD 11`, `JZ 10`, `SUB 15`, `STORE 11`, `LOAD 14`, `ADD 13`, `STORE 14`, `JMP 2`, `HALT` at address $10$. Because the two instructions were inserted at the start, all the addresses shift by $2$; the target of the JMP jump is now $2$ (not $0$, otherwise we would make the copy again every time and the loop would not end), and the target of JZ is $10$. With **symbolic labels** (e.g. `loop:`) the assembler would work out the addresses by itself.
:::

## Pogoste napake

- **“A computer understands Python (or C).”** A processor executes only the machine code of its own family. A program in C has to be translated by a compiler; a program in Python is executed by an interpreter, which is itself a program in machine code.
- **Assembly language is “portable because it is text”.** Mnemonics are only a one-to-one notation for machine instructions; another processor has different instructions and registers. It is a high-level language that is portable, and even then only as source code, not as a compiled file.
- **Mixing up a compiler and an interpreter.** A compiler translates everything in advance and creates an executable file; an interpreter translates and executes as it goes. Whether a language is “compiled” or “interpreted” is a property of the implementation, not of the language: there are compilers for Python and interpreters for C.
- **“A higher generation is always better.”** Generation does not mean quality. SQL is excellent for queries and useless for a driver; for a microcontroller with $2\,\mathrm{kB}$ of memory, C is a better choice than Python.
- **Confusing a 4GL with a “modern” language.** Python and Java are newer than SQL, but they are 3rd-generation languages, because the programmer describes the procedure (how). A 4GL is characterised by being declarative (what) and by a narrow field.

## Povzetek

- Machine language (1st gen.): binary instructions that the processor executes directly; every family of processors has its own instruction set.
- Assembly language (2nd gen.): mnemonics, one line = one machine instruction; translated by an assembler; not portable, complete control.
- High-level languages (3rd gen.): independent of the processor, one statement = several instructions; mostly imperative (how), the functional style is declarative; compiler (in advance, executable file) or interpreter (as it runs); a middle way is bytecode and JIT.
- 4GL: declarative (what), for one field, e.g. SQL; 5th gen.: logic programming (Prolog).
- Going up, abstraction and speed of writing increase; going down, control and speed of execution increase.

## Za izpit

You must be able to state:

- the definitions of a machine language, an assembly language, a high-level language and a 4th-generation language, with at least two examples;
- the difference between an assembler, a compiler and an interpreter, and what bytecode and JIT compilation are;
- why assembly language is tied to the processor and in what sense a high-level language is portable;
- the difference between imperative (how) and declarative (what) notation;
- how to translate a short program from assembly language into machine language and back, and how to trace its execution.

### Task 1

In materials testing we store the yield strengths of two steels: $a = 235\,\mathrm{MPa}$ in cell $12$ and $b = 355\,\mathrm{MPa}$ in cell $13$. (a) Write an assembly program for the teaching processor that writes the larger of the two values into cell $14$. (b) Translate it into machine code. (c) Trace the execution and count the executed instructions. (d) How many bits must an instruction have if we increase the memory to $64$ cells and keep the $4$-bit operation code?

**Rešitev:**

1. (a) Idea: we calculate $a - b$; if it is negative, $b$ is larger, otherwise $a$. We use JN (code `0111`).
2. Program:
```text
0: LOAD 12   ; ACC = a
1: SUB 13    ; ACC = a - b
2: JN 6      ; a < b -> address 6
3: LOAD 12
4: STORE 14  ; larger = a
5: HALT
6: LOAD 13
7: STORE 14  ; larger = b
8: HALT
```
3. (b) Machine code: `1C 3D 76 1C 4E 00 1D 4E 00` (`76` = JN to address $6$).
4. (c) ACC $= 235$, then $235 - 355 = -120$. Since ACC $< 0$, JN jumps to address $6$.
5. At address $6$ ACC $= 355$, STORE writes it into cell $14$, HALT stops. The instructions at addresses $0, 1, 2, 6, 7, 8$ are executed: $6$ instructions in total.
6. When $a = b$, the difference is $0$, JN does not jump and $a$ goes into cell $14$, which is right. The instruction at address $3$ is needed because after the subtraction ACC is $a - b$, not $a$.
7. (d) For $64$ cells we need $\log_2 64 = 6$ address bits; the instruction has $4 + 6 = 10$ bits.
8. Answer: the program of $9$ instructions writes the value $355\,\mathrm{MPa}$ into cell $14$, and $6$ instructions are executed; with $64$ cells an instruction is $10$ bits long.

### Task 2

Describe precisely how a program reaches the processor (a) in assembly language, (b) in C, (c) in Python and (d) in Java. Justify why we can use the same C source file on an x86 laptop and on an ARM phone, but not the same executable file.

**Rešitev:**

1. (a) The assembler translates every line into exactly one machine instruction of the chosen processor; machine code for that family is produced.
2. (b) The C compiler reads the whole program, analyses and optimises it and translates it into the machine code of the chosen processor; the **linker** joins the compiled parts and libraries into one file. An executable file is produced, which runs without the compiler.
3. (c) The Python interpreter reads the source code (it usually first converts it into its own bytecode) and executes it as it goes; the interpreter must be installed on the computer.
4. (d) The Java compiler translates the source code into bytecode for a virtual machine (the JVM). On every computer the JVM executes it and translates the hot parts into machine code as it runs (JIT).
5. Portability: C does not contain the instructions of any processor. For x86 and for ARM there is a compiler that translates the same source code into the machine code of each one separately.
6. An executable file, however, already contains x86 machine instructions; an ARM processor has a different instruction set and cannot execute them.
7. Answer: what is portable is the source code (and in Java the bytecode), not the machine code; the portability of a high-level language means that a compiler or an interpreter exists for each processor.

## Drugače: Z analogijo

Imagine the construction of a steel structure.

- **Machine language** is an instruction to the welder in hand movements: “move the electrode $3\,\mathrm{mm}$ to the left, hold for $0.4\,\mathrm{s}$”. Precise, but nobody would describe a hall like that.
- **Assembly language** is the same movements with names: “weld joint A”. Still step by step, only more readable; but a different welding robot has different movements.
- **A high-level language** is a workshop drawing: “HEA 200 columns at a spacing of $6\,\mathrm{m}$, welded to the beam”. Every workshop carries it out with its own machines (a compiler for its own processor).
- **A 4GL** is the client's order: “I need a $20 \times 40\,\mathrm{m}$ hall for a warehouse”. How to build it is decided by the designer (the database system).

A **compiler** is a designer who first converts the whole drawing into work instructions and hands them to the workshop. An **interpreter** is a foreman who stands beside the workers and reads the drawing to them line by line.

## Drugače: Uporaba v stroki

**Controlling machines.** CNC machines and 3D printers execute G-code, which is close to assembly language in structure: every line is one movement or command to the machine. A G-code file is usually created by a CAM program from a 3D model; the engineer works at a higher level and only checks or corrects individual lines.

**Processing measurements.** To calculate stresses from thousands of measurements, fit curves and draw graphs, we use Python (3rd generation) or MATLAB, which is often counted among 4GLs because of its high-level commands. The numerical libraries are written in C and Fortran, so the calculation is fast even though we write the program in an interpreted language.

**Databases of materials and tests.** Laboratories store the results of tensile tests in databases and search them with SQL; reports from the database are put together by a report generator. This is where a 4GL pays off most: the query is short, and the system executes it efficiently even with millions of rows.

## Drugače: Bolj natančno

**Phases of a compiler.** A compiler works in successive phases: **lexical analysis** cuts the text into basic units (names, numbers, operators); **syntax analysis** builds a tree from them according to the grammar rules of the language; **semantic analysis** checks the meaning (types, declarations); then come **intermediate code**, **optimisation** (e.g. calculating constant expressions during compilation) and **machine code generation** for the chosen processor. That is why the same compiler with a different back end compiles for different processors.

**Turing completeness.** A language is **Turing complete** if it can express every computation that a computer is capable of (a conditional jump and unlimited memory are enough). Our teaching processor with JZ or JN and with memory would be so if the memory were unlimited. All ordinary high-level languages are Turing complete; they are therefore equivalent in *what* they can compute, but differ in how conveniently and how fast.

## Preveri se

? A technician says: “This program is in a language where every line corresponds to exactly one processor instruction, and the instructions are written with words such as MOV and ADD.” Which language is the program in?
- in machine language
~ Machine language is written with numbers (binary or hexadecimal), not with words.
+ in assembly language
- in a high-level language
~ One statement of a high-level language is translated into several processor instructions, not into exactly one.
> Mnemonics (MOV, ADD) and the one-to-one ratio are characteristic of assembly language; an assembler translates it into machine code.

? Arrange from the closest to the processor to the furthest from it: SQL, machine code, C, assembly language.
- C, assembly language, machine code, SQL
~ C is a high-level language and is further from the processor than assembly language; the order is reversed.
+ machine code, assembly language, C, SQL
- assembly language, machine code, SQL, C
~ Assembly language is only a notation for machine code, so machine code is closer to the processor; SQL (4GL) is higher than C.
> Machine code is the 1st generation, assembly language the 2nd, C the 3rd, and SQL is a declarative language of the 4th generation.

? What happens if an executable file that a C compiler created for an x86 processor is transferred to a device with an ARM processor and run?
- It runs the same, because C is a portable language.
~ It is C source code that is portable; the executable file already contains x86 instructions.
- It runs, but more slowly, because ARM interprets it as it goes.
~ A processor does not interpret foreign instructions; that would have to be done by a special program (an emulator), which is not there by default.
+ It does not run, because ARM does not understand x86 machine instructions; the source code has to be compiled for ARM.
> Every family of processors has its own instruction set. We compile the same source file with a compiler for ARM and get a new executable file.

? The teaching processor has $8$-bit instructions: $4$ bits for the operation code and $4$ for the address. How many memory cells can an instruction address directly?
- $4$
~ $4$ is the number of address bits, not the number of different addresses.
- $8$
~ $8$ is the length of the whole instruction; only $4$ bits are for the address.
+ $16$
> With $4$ bits we can write $2^4 = 16$ different addresses, from $0$ to $15$.

? The loop from Example 3 executes $8$ instructions per pass and $3$ instructions on exit. How many instructions does it execute for $n = 50$?
+ $403$
- $400$
~ You forgot the $3$ instructions on exit from the loop (LOAD, JZ, HALT).
- $450$
~ This would be $9$ instructions per pass (all $9$ instructions of the program); HALT is executed only once, on exit.
> $8 \cdot 50 + 3 = 403$ instructions.

:::simboli
L | length of the welded bar | L = L_1 + L_2 - p | cm
L_1, L_2 | lengths of the bars | | cm
p | length of the overlap | | cm
S | total mass of the plates | S = n \cdot m | kg
n | number of plates | | –
m | mass of one plate | | kg
:::
