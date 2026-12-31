---
izvirnik: 789c10c0a4d3
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A two-minute experiment, with your phone in your hand. In a messaging app, write `*the exam is tomorrow*` to a friend and send it. The asterisks disappear and the text is bold. You did not press a “bold” button. You wrote **markup**, and the app turned it into formatting when you sent the message.

Now try to get the formula $\dfrac{x^2+1}{\sqrt{2}}$ into a message. It does not work. In a word processor with buttons, insert the same fraction through the “Equation” menu and time yourself: most people need half a minute and about ten taps. In LaTeX you write the same thing as `\frac{x^2+1}{\sqrt{2}}`: 22 characters, typed in a few seconds.

LaTeX is a markup language, like the asterisks in the message, except that it can do much more: it numbers sections, equations and theorems by itself, updates the references to them and puts the bibliography in order. Term papers, theses and almost all mathematical articles are written in it.

## Razlaga

**1. What you already know: markup instead of a button.** In a message, asterisks around a word mean “bold”. In LaTeX the same idea is written with a **command**: it begins with a backslash `\`, and its argument stands in curly braces.

| message | LaTeX | output |
|---|---|---|
| `*urgent*` | `\textbf{urgent}` | **urgent** |
| `_maybe_` | `\emph{maybe}` | *maybe* |
| (not possible) | `\frac{1}{2}` | $\frac{1}{2}$ |

The main change compared with an editor with buttons: you do not see the appearance while you write. You write a **source file** with the extension `.tex`, and the program `pdflatex` **compiles** it into a PDF. The markup disappears only when you compile, just as the asterisks disappear only when you send. Online editors compile on a server, so they also work on a phone.

**2. The structure of a document.** Every file has two parts.

<pre><code>&#92;documentclass[12pt]{article}
&#92;usepackage[british]{babel}
&#92;usepackage{amsmath, amssymb, amsthm}
&#92;newtheorem{theorem}{Theorem}
&#92;title{The Smartphone Battery}
&#92;author{Ana Novak}

&#92;begin{document}
&#92;maketitle
&#92;section{Introduction}
A phone uses most of its energy for the screen.
&#92;section{The Energy of the Battery}
% this is a comment, it is not visible in the PDF
&#92;end{document}
</code></pre>

- The **preamble** is everything before `\begin{document}`. Here you choose the type of document (`article`, `book`) and load **packages** that add commands: `babel` for hyphenation in the chosen language, `amsmath` for maths environments. It is like the settings of a phone: you do not see it, but it determines the appearance.
- The **body** is between `\begin{document}` and `\end{document}`. This is the content.
- `\section{...}` and `\subsection{...}` number the headings by themselves: 1, 2, 2.1. So you do not write the numbers, LaTeX does that.

An empty line starts a new paragraph, and several spaces count as one. In newer installations the letters č, š and ž work without additional packages.

**3. Maths mode.** You write a formula in the middle of a sentence between two dollar signs, <code>&#36;a+b&#36;</code>. You write a displayed formula on its own line between <code>&#92;[</code> and <code>&#92;]</code>. Something messages do not have at all: between the dollar signs a different language applies.

- Spaces are ignored: <code>&#36;a+b&#36;</code> and <code>&#36;a + b&#36;</code> give the same thing.
- Letters are italic, because they stand for variables.
- `^` makes a power, `_` a subscript. In the table below, notice where they are followed by curly braces.
- Functions and Greek letters are commands: `\sin`, `\log`, `\lim`, `\alpha`, `\pi`.

| you type | you get |
|---|---|
| <code>&#36;x&#95;1^2 + x&#95;2^2&#36;</code> | $x_1^2 + x_2^2$ |
| <code>&#36;&#92;sqrt{a^2+b^2}&#36;</code> | $\sqrt{a^2+b^2}$ |
| <code>&#36;&#92;sum&#95;{k=1}^{n} k&#36;</code> | $\sum_{k=1}^{n} k$ |
| <code>&#36;&#92;int&#95;0^1 x^2&#92;,dx&#36;</code> | $\int_0^1 x^2\,dx$ |
| <code>&#36;&#92;sin&#92;alpha&#36;</code> | $\sin\alpha$ |

The command `\,` is a small space. Write text inside a formula with the command `\text{...}`. Write a decimal comma as `{,}`: <code>&#36;3{,}5&#36;</code> gives $3\text{,}5$, while <code>&#36;3,5&#36;</code> gives $3, 5$, with a space as in a list.

:::premisli
What does <code>&#36;x^10&#36;</code> print? Predict from the table: why does <code>&#92;sum&#95;{k=1}^{n}</code> have curly braces, but <code>x&#95;1^2</code> does not?
---
It prints $x^10$. `^` and `_` act on only **one character**: only the one goes into the exponent, while the zero stays down on the line next to $x$. The correct way is <code>&#36;x^{10}&#36;</code>, which gives $x^{10}$.
:::

**4. Environments.** You enclose a longer part of the document with a special role in an **environment**: `\begin{name}` ... `\end{name}`. In an editor with buttons you would click an icon for a list; here you open an environment.

- `itemize` makes bullet points, `enumerate` a numbered list; every item begins with `\item`.
- `equation` displays a formula and gives it a sequential number on the right, for example $(1)$.
- `align` writes several lines, aligned at the character `&`; the command `\\` ends a line.
- `theorem` is one you create yourself: the command `\newtheorem{theorem}{Theorem}` in the preamble. It is printed as “**Theorem 1.**” with italic text.
- `proof` from the `amsthm` package prints “*Proof.*” and a small square $\square$ at the end.

You must also close every environment that you open; you close nested ones in reverse order, like brackets.

**5. References.** You mark the place you will refer to with `\label{name}`. You write the reference with `\ref{name}` (just the number) or `\eqref{name}` (the equation number in brackets). You choose the name, LaTeX chooses the number. If you insert a new equation before this one, the references correct themselves. It is customary for the name to tell the kind: `eq:energy`, `thm:sum`.

:::premisli
After the first compilation the reference shows “??” instead of a number, and after the second the correct number. Why?
---
LaTeX reads the file from the start to the end, and when it meets the reference it does not yet know a label that comes only later. During the first compilation it writes the labels and numbers into an auxiliary file `.aux`, and in the second it reads this file right at the start.
:::

**6. Bibliography.** You write the list of sources at the end of the document in the `thebibliography` environment. You start each source with `\bibitem{key}`, and in the text you refer to it with `\cite{key}`. The sources number themselves and the reference is printed as [1]. The character `~` is a space at which the line must not break.

<pre><code>The formula for the sum can be found in~&#92;cite{gkp}.

&#92;begin{thebibliography}{9}
&#92;bibitem{gkp} R.~L.~Graham, D.~E.~Knuth, O.~Patashnik,
  &#92;emph{Concrete Mathematics}, Addison-Wesley, 1994.
&#92;end{thebibliography}
</code></pre>

For longer works you keep the sources in a `.bib` file and include them with BibTeX or biber: only the sources you cite appear in the list, and you change the style with a single command.

## Rešeni primeri

### Example 1: a sentence with inline formulas

In a term paper about phones you want this output: “A battery with charge $Q = 4000\,\mathrm{mAh}$ lasts $t = \frac{Q}{I} = 16\,\mathrm{h}$ at an average current of $I = 250\,\mathrm{mA}$.”

**Podatki:** the desired output above: ordinary text, three formulas in the middle of the sentence, a fraction, the units mAh, mA and h
**Iščemo:** the LaTeX source code for this sentence

:::formula
Inline formula: <code>&#36;...&#36;</code>; fraction: `\frac{numerator}{denominator}`; upright unit: `\mathrm{...}`, with `\,` before it.
:::

**Rešitev:**

1. We write the text normally, and each formula between its own dollar signs, because it is part of the sentence.
2. Units are not variables, so they are upright: `\mathrm{mAh}`, with the space `\,` before it.
3. We write the fraction with `\frac{Q}{I}`. The calculation $4000 : 250 = 16$ is correct, so we can write it.
4. The code:

<pre><code>A battery with charge &#36;Q = 4000&#92;,&#92;mathrm{mAh}&#36; lasts &#36;t = &#92;frac{Q}{I} = 16&#92;,&#92;mathrm{h}&#36;
at an average current of &#36;I = 250&#92;,&#92;mathrm{mA}&#36;.
</code></pre>

5. Answer: we write the sentence with the code above; LaTeX reads a line break in the source file as a space.

### Example 2: a numbered equation and a reference to it

You want a displayed equation $E = U \cdot Q$ with the number $(1)$ on the right, and below it the sentence: “For a battery with voltage $3\text{,}85\,\mathrm{V}$ and charge $4\,\mathrm{Ah}$, $(1)$ gives $E = 15\text{,}4\,\mathrm{Wh}$.” The number in the sentence should correct itself if you later add a new equation before this one.

**Podatki:** the equation $E = U \cdot Q$ with a number, $U = 3\text{,}85\,\mathrm{V}$, $Q = 4\,\mathrm{Ah}$, $E = 15\text{,}4\,\mathrm{Wh}$, a reference that updates itself
**Iščemo:** the code with a suitable environment and reference

:::formula
`\begin{equation}` ... `\label{name}` ... `\end{equation}`, a reference with `\eqref{name}`, the decimal comma `{,}`.
:::

**Rešitev:**

1. The number comes from the `equation` environment; a formula between <code>&#92;[</code> and <code>&#92;]</code> would have none.
2. Inside the environment we add `\label{eq:energy}`, which links the name to the number.
3. In the sentence we write `\eqref{eq:energy}`; this prints the number together with the brackets.
4. We check the calculation: $3\text{,}85 \cdot 4 = 15\text{,}4$. We write the decimal commas as `{,}`.
5. The code:

<pre><code>&#92;begin{equation}
  E = U &#92;cdot Q &#92;label{eq:energy}
&#92;end{equation}
For a battery with voltage &#36;3{,}85&#92;,&#92;mathrm{V}&#36; and charge
&#36;4&#92;,&#92;mathrm{Ah}&#36;, &#92;eqref{eq:energy} gives
&#36;E = 15{,}4&#92;,&#92;mathrm{Wh}&#36;.
</code></pre>

6. Answer: the `equation` environment with a label, and a reference with `\eqref`; after two compilations it prints $(1)$.

### Example 3: a theorem, a proof, a reference and a source

In a term paper you want this output:

> **Theorem 1.** *For every natural number $n$, $1 + 2 + \dots + n = \frac{n(n+1)}{2}$.*
>
> *Proof.* We add the sums in both orders: $n$ pairs with the sum $n+1$. $\square$
>
> By Theorem 1 the sum of the numbers from 1 to 100 is equal to 5050 [1].
>
> **References:** [1] R. L. Graham, D. E. Knuth, O. Patashnik, *Concrete Mathematics*, Addison-Wesley, 1994.

**Podatki:** the text of the theorem, the proof and the sentence, the source (authors, title, publisher, year); the numbers “1” of the theorem and the source should appear by themselves
**Iščemo:** the lines in the preamble and the code for the body

:::formula
`\newtheorem{theorem}{Theorem}` in the preamble; the environments `theorem` and `proof`; `\label` + `\ref`; `\bibitem` + `\cite`.
:::

**Rešitev:**

1. To the preamble we add `\usepackage{amsthm}` and `\newtheorem{theorem}{Theorem}`, otherwise the environment `theorem` does not exist.
2. We enclose the theorem in the `theorem` environment and give it the label `thm:sum`. The formula is part of the sentence, so it is between dollar signs.
3. We enclose the proof in `proof`; the environment itself adds the small square at the end.
4. We refer to the theorem with `\ref{thm:sum}` (it is not an equation, so without brackets) and to the source with `\cite{gkp}`. We check: $\frac{100 \cdot 101}{2} = 5050$.
5. The code of the body:

<pre><code>&#92;begin{theorem}&#92;label{thm:sum}
For every natural number &#36;n&#36;,
&#36;1 + 2 + &#92;dots + n = &#92;frac{n(n+1)}{2}&#36;.
&#92;end{theorem}
&#92;begin{proof}
We add the sums in both orders:
&#36;n&#36; pairs with the sum &#36;n+1&#36;.
&#92;end{proof}
By Theorem~&#92;ref{thm:sum} the sum of the numbers from 1 to 100
is equal to 5050~&#92;cite{gkp}.

&#92;begin{thebibliography}{9}
&#92;bibitem{gkp} R.~L.~Graham, D.~E.~Knuth, O.~Patashnik,
  &#92;emph{Concrete Mathematics}, Addison-Wesley, 1994.
&#92;end{thebibliography}
</code></pre>

6. Answer: two lines in the preamble and four building blocks in the body (theorem, proof, reference, sources); after two compilations “Theorem 1” and “[1]” are printed.

### Example 4: your turn – correct a classmate's code

A classmate sends you this code: <code>The screen has a diagonal of &#36;6,1&#36; inches, a resolution of &#36;2532 x 1170&#36; and an aspect ratio of &#36;2532/1170&#36;.</code> In the PDF there is a space after the comma, there is an italic $x$ between the numbers, and the ratio should be written as a fraction.

**Podatki:** the code above; three mistakes: the decimal comma, the multiplication sign, the way the ratio is written
**Iščemo:** the corrected code

:::formula
The decimal comma `{,}`, the sign $\times$ with the command `\times`, a fraction with `\frac{a}{b}`.
:::

**Rešitev:**

1. The decimal comma: <code>&#36;6{,}1&#36;</code>.
2. Correct the multiplication sign and the ratio too, then check:

:::premisli
What is the complete corrected code?
---
<code>The screen has a diagonal of &#36;6{,}1&#36; inches, a resolution of &#36;2532 &#92;times 1170&#36; and an aspect ratio of &#36;&#92;frac{2532}{1170}&#36;.</code> In maths mode the letter x stands for the variable $x$, so it is italic; you get the sign $\times$ with the command `\times`.
:::

## Pogoste napake

- **A comma without curly braces.** <code>&#36;3,5&#36;</code> gives $3, 5$. LaTeX understands a comma in a formula as a separator between listed elements and adds a space after it. Write <code>&#36;3{,}5&#36;</code>.
- **A power or a subscript without braces.** <code>&#36;x^10&#36;</code> gives $x^10$, <code>&#36;a&#95;12&#36;</code> gives $a_12$. Only one character goes into the exponent or the subscript. Write <code>&#36;x^{10}&#36;</code> and <code>&#36;a&#95;{12}&#36;</code>.
- **A function without the backslash.** <code>&#36;sin x&#36;</code> gives $sin x$: LaTeX sees a product of the four variables $s$, $i$, $n$ and $x$. The command `\sin` prints an upright name with the right spacing: $\sin x$.
- **Text between dollar signs.** <code>&#36;v is speed&#36;</code> gives $v is speed$: the spaces disappear and the letters are italic. Write text outside the dollar signs or in `\text{...}`.
- **Numbers typed by hand.** A “(3)” typed by hand does not follow changes. Use `\label` and `\eqref`. If a reference shows “??” after two compilations, the name in `\ref` does not match the name in `\label`.

## Povzetek

- LaTeX is a markup language: you write a source file `.tex`, and a program compiles it into a PDF.
- Structure: in the preamble `\documentclass` and the packages (`babel`, `amsmath`, `amsthm`), the content between `\begin{document}` and `\end{document}`; `\section` numbers itself.
- Maths mode: an inline formula between two dollar signs, a displayed one on its own line; spaces are ignored, `^` and `_` act on one character, hence the braces; functions with `\sin`, `\log`; decimal comma `{,}`; text with `\text`.
- Environments `\begin{...}` ... `\end{...}`: `itemize`, `enumerate`, `equation` (with a number), `align`, theorems with `\newtheorem`, `proof`.
- References: `\label` + `\ref` or `\eqref`; sources: `thebibliography`, `\bibitem` + `\cite`. For correct numbers, compile twice.

## Za izpit

You must be able to state:
- what the preamble and the body of a document are, and what `\documentclass`, `\usepackage` and `\newtheorem` do;
- the difference between an inline formula, a displayed formula between <code>&#92;[</code> and <code>&#92;]</code>, and the `equation` environment;
- the rules of maths mode: spaces, italic letters, `^` and `_` acting on one character, functions as commands, `\text`, decimal comma `{,}`;
- how the pair `\label` and `\ref` or `\eqref` works, and why two compilations are needed (the `.aux` file);
- how `\bibitem` and `\cite` produce a numbered list of sources;
- the rule about closing nested environments.

### Task 1

Here is a complete document:

<pre><code>&#92;documentclass{article}
&#92;usepackage[british]{babel}
&#92;usepackage{amsmath, amsthm}
&#92;newtheorem{theorem}{Theorem}
&#92;begin{document}
&#92;section{Introduction}
In Section~&#92;ref{sec:sums} we prove Theorem~&#92;ref{thm:odd}.
&#92;section{Sums}&#92;label{sec:sums}
&#92;subsection{The sum of natural numbers}
&#92;begin{equation}
  &#92;sum&#95;{k=1}^{n} k = &#92;frac{n(n+1)}{2} &#92;label{eq:gauss}
&#92;end{equation}
&#92;subsection{The sum of odd numbers}
&#92;begin{theorem}&#92;label{thm:odd}
For every natural number &#36;n&#36;,
&#92;begin{equation}
  &#92;sum&#95;{k=1}^{n} (2k-1) = n^2. &#92;label{eq:odd}
&#92;end{equation}
&#92;end{theorem}
&#92;begin{proof}
By &#92;eqref{eq:gauss} the sum is equal to
&#36;2 &#92;cdot &#92;frac{n(n+1)}{2} - n = n^2&#36;.
&#92;end{proof}
For &#36;n = 20&#36;, from &#92;eqref{eq:odd} we get &#36;400&#36;,
and from &#92;eqref{eq:gaus} &#36;210&#36;~&#92;cite{gkp}.

&#92;begin{thebibliography}{9}
&#92;bibitem{knuth} D.~E.~Knuth, &#92;emph{The &#92;TeX book},
  Addison-Wesley, 1986.
&#92;bibitem{gkp} R.~L.~Graham, D.~E.~Knuth, O.~Patashnik,
  &#92;emph{Concrete Mathematics}, Addison-Wesley, 1994.
&#92;end{thebibliography}
&#92;end{document}
</code></pre>

(a) You compile the document twice. Write down what is printed in place of each of the references `\ref`, `\eqref` and `\cite`, in the order in which they stand in the file. (b) One of the references is wrong even after any number of compilations. Which one, and why? (c) You correct the mistake from (b), insert a new `\section{Notation}` between the sections Introduction and Sums, and a new `equation` environment immediately after `\subsection{The sum of natural numbers}`. What is printed in the places of the same references after two compilations? (d) Check the values $400$ and $210$ in the last sentence.

**Rešitev:**

1. Sections: Introduction gets the number $1$, Sums $2$, the subsections $2.1$ and $2.2$. The label `sec:sums` stands after `\section{Sums}`, so it means $2$.
2. Equations are counted in order through the whole document: `eq:gauss` is $(1)$, `eq:odd` is $(2)$. Theorems have their own counter: `thm:odd` is Theorem $1$, even though it contains equation $(2)$.
3. The sources are numbered in the order of the list: `knuth` is [1], `gkp` is [2].
4. (a) In order, this is printed: “In Section 2 we prove Theorem 1”, “By (1) the sum is equal to”, “from (2) we get”, “and from (??)”, “[2]”.
5. (b) The wrong one is `\eqref{eq:gaus}`: there is no label with this name, because the equation is called `eq:gauss`. There is no such label in the `.aux` file, so “??” remains no matter how many times you compile. Correction: `\eqref{eq:gauss}`.
6. (c) The section Sums becomes $3$. The new equation gets the number $(1)$, so `eq:gauss` is now $(2)$ and `eq:odd` is $(3)$. The theorem remains $1$ and the source `gkp` remains [2], because the counters of theorems and sources have not changed.
7. The output after the change: “In Section 3 we prove Theorem 1”, “By (2) the sum is equal to”, “from (3) we get”, “and from (2)”, “[2]”.
8. (d) The sum of the first $20$ odd numbers is $20^2 = 400$. The sum of the numbers from $1$ to $20$ is $\frac{20 \cdot 21}{2} = 210$. Both values are correct.
9. Answer: before the change $2$, $1$, $(1)$, $(2)$, $(??)$, [2]; after the change $3$, $1$, $(2)$, $(3)$, $(2)$, [2]. No number had to be corrected in the source file, only the wrong name of a label.

### Task 2

Explain precisely why two compilations are needed for correct references. Then justify what is printed in place of the reference `\eqref{eq:energy}` if, in a document that has already been compiled twice and in which this equation has the number $(3)$, you insert a new numbered equation before it and compile only once.

**Rešitev:**

1. LaTeX reads the source file once, from the start to the end. It determines the number of an equation only when it reaches its `equation` environment.
2. A reference can stand before the label. At that point LaTeX does not yet know the number, so it cannot print it from what it has already read.
3. The solution is the auxiliary file `.aux`. During compilation LaTeX writes every pair label → number into it. At the start of the next compilation it reads this file and prints the references from it.
4. First compilation: there is no `.aux` file yet, so all the references show “??”, but the pairs are written down. Second compilation: the references are printed from `.aux`, and the numbers are correct.
5. So a reference always shows the state from the **previous** compilation.
6. In the question: the `.aux` file from the previous compilation says `eq:energy` → $3$. In a single compilation after the insertion LaTeX reads this old value, so the reference prints $(3)$, while the equation already carries the new number $(4)$.
7. Answer: the outdated number $(3)$ is printed, not “??”. The reference now points to a different equation, the one that has the number $(3)$ from now on, which is more dangerous than “??”, because you do not notice the mistake. Only the second compilation gives $(4)$. So compile twice after every change of the numbering.

### Task 3

A classmate sends you part of an assignment that does not compile:

<pre><code>&#92;begin{enumerate}
&#92;item Let &#36;a&#95;12 = 2,5&#36; and &#36;f(x) = sin x^10&#36;.
&#92;item Since &#36;f(0) = 0 by definition&#36;, we use equation (1):
&#92;begin{equation}
  4 &#92;cdot a&#95;{12} = 10 &#92;label{eq:product}
&#92;end{enumerate}
&#92;end{equation}
</code></pre>

The desired output is a numbered list with two items; the second contains the numbered equation $4 \cdot a_{12} = 10$, to which the text refers. (a) Find all the mistakes and write the corrected code. (b) Justify which mistake prevents compilation and which only spoil the appearance. (c) Check whether the equation holds for the given value of $a_{12}$.

**Rešitev:**

1. <code>&#36;a&#95;12&#36;</code> gives $a_12$: only one character goes into the subscript. Correct: <code>&#36;a&#95;{12}&#36;</code>.
2. <code>&#36;2,5&#36;</code> gives $2, 5$ with a space after the comma. Correct: <code>&#36;2{,}5&#36;</code>.
3. <code>&#36;sin x^10&#36;</code> gives $sin x^10$: the name of the function is italic, like a product of variables, and only the one is in the exponent. Correct: <code>&#36;&#92;sin x^{10}&#36;</code>.
4. The text “by definition” stands between dollar signs, so it is printed in italics and without spaces. We close the dollar sign after <code>f(0) = 0</code>.
5. The “(1)” typed by hand does not follow changes of the numbering. Correct: `\eqref{eq:product}`, with a non-breaking space `~` before it.
6. The environments are closed in the wrong order: `equation` was opened last, so we must close it first, and only then `enumerate`.
7. (a) The corrected code:

<pre><code>&#92;begin{enumerate}
&#92;item Let &#36;a&#95;{12} = 2{,}5&#36; and &#36;f(x) = &#92;sin x^{10}&#36;.
&#92;item Since &#36;f(0) = 0&#36; by definition, we use
equation~&#92;eqref{eq:product}:
&#92;begin{equation}
  4 &#92;cdot a&#95;{12} = 10 &#92;label{eq:product}
&#92;end{equation}
&#92;end{enumerate}
</code></pre>

8. (b) Only the mistake from step 6 prevents compilation: at `\end{enumerate}` LaTeX finds that the `equation` environment is open and reports an error. The mistakes from steps 1 to 5 compile without a warning; they spoil the appearance (steps 1 to 4) or the reliability of the reference (step 5), so you have to look for them in the PDF yourself.
9. (c) $4 \cdot 2\text{,}5 = 10$, the equation holds.
10. Answer: seven corrections (subscript, decimal comma, `\sin`, power, text outside the dollar signs, a reference with `\eqref`, the order of `\end`); only the wrong nesting stops the compilation.

## Drugače: Na sliki

The path from the source file to the PDF:

:::risba skica
opis: At the top, the first compilation: two arrows lead from the file paper.tex, one to the file paper.aux, where the pairs of label and number are written, the other to paper.pdf, where the references are still printed as two question marks. At the bottom, the second compilation: arrows lead from the files paper.tex and paper.aux to paper.pdf, where the references are the correct numbers 1, 2 and so on.
območje: 0; 0 .. 20; 13
pravokotnik: 0,3; 9 .. 5,9; 10,5 | modra
napis: 3,1; 9,75 | paper.tex | sredina | debelo
napis: 3,1; 10,7 | 1st compilation | nad
pravokotnik: 11; 10,3 .. 19,5; 12,7 | oranžna
napis: 15,25; 11,95 | paper.aux | sredina | debelo
napis: 15,25; 11,05 | label → number | sredina
pravokotnik: 11; 6,8 .. 19,5; 9,2 | siva
napis: 15,25; 8,45 | paper.pdf | sredina | debelo
napis: 15,25; 7,55 | references: ?? | sredina
puščica: 5,9; 9,75 -> 11; 11,5
puščica: 5,9; 9,75 -> 11; 8
črta: 0,3; 6,1 -> 19,5; 6,1 | črtkano siva
pravokotnik: 0,3; 2,9 .. 5,9; 4,4 | modra
napis: 3,1; 3,65 | paper.tex | sredina | debelo
napis: 3,1; 4,6 | 2nd compilation | nad
pravokotnik: 0,3; 0,4 .. 5,9; 1,9 | oranžna
napis: 3,1; 1,15 | paper.aux | sredina | debelo
pravokotnik: 11; 1,2 .. 19,5; 3,6 | zelena
napis: 15,25; 2,85 | paper.pdf | sredina | debelo
napis: 15,25; 1,95 | references: 1, 2, … | sredina
puščica: 5,9; 3,65 -> 11; 2,8
puščica: 5,9; 1,15 -> 11; 2
podnapis: The first compilation writes the labels into paper.aux, the second reads them and prints the numbers.
:::

The structure of a document as a tree:

:::risba skica
opis: A tree of the document. At the top is the preamble with documentclass, packages and newtheorem. Below it is document with three branches: section Introduction, section The Energy of the Battery and thebibliography. The branch The Energy of the Battery has two leaves, equation (1) and theorem 1, and an arrow labelled label points to each of them. The branch thebibliography has the leaf bibitem [1], and an arrow labelled cite points to it.
območje: 0; 0 .. 20; 10
napis: 0,5; 9,3 | preamble | desno | debelo
napis: 6; 9,3 | documentclass, packages, | desno
napis: 6; 8,5 | newtheorem | desno
napis: 0,5; 7,3 | document | desno | debelo
črta: 1; 6,9 -> 1; 2,3
črta: 1; 6,3 -> 1,8; 6,3
napis: 2; 6,3 | section Introduction | desno
črta: 1; 5,3 -> 1,8; 5,3
napis: 2; 5,3 | section The Energy of the Battery | desno
črta: 3; 4,9 -> 3; 3,3
črta: 3; 4,3 -> 3,8; 4,3
napis: 4; 4,3 | equation (1) | desno
puščica: 14; 4,3 -> 10,5; 4,3 | | | oranžna
napis: 14,2; 4,3 | label | desno | oranžna
črta: 3; 3,3 -> 3,8; 3,3
napis: 4; 3,3 | theorem 1 | desno
puščica: 14; 3,3 -> 10,5; 3,3 | | | oranžna
napis: 14,2; 3,3 | label | desno | oranžna
črta: 1; 2,3 -> 1,8; 2,3
napis: 2; 2,3 | thebibliography | desno
črta: 3; 1,9 -> 3; 1,3 -> 3,8; 1,3
napis: 4; 1,3 | bibitem [1] | desno
puščica: 14; 1,3 -> 10,5; 1,3 | | | oranžna
napis: 14,2; 1,3 | cite | desno | oranžna
podnapis: The structure of a document as a tree; the arrows show the places where a name is attached.
:::

An orange arrow to the left means: a name is attached here, and `\ref` or `\cite` translates it into a number.

## Drugače: Uporaba v stroki

A research mathematician submits an article in its source form `.tex`: the arXiv server compiles it by itself, and journals have their own document class. When a journal requires a different appearance, you replace the line `\documentclass` in the preamble and the body stays the same.

An article with $40$ numbered equations, $12$ theorems and $30$ sources is written by several co-authors at the same time. The reviewer demands a new lemma at the beginning: the numbers shift, but since all the references are written with `\ref`, `\eqref` and `\cite`, two compilations are enough. By hand you would have to check every reference separately. That is why co-authors agree on the names of labels in advance (`eq:`, `thm:`, `lem:`).

Mathematicians take the data about sources from the databases MathSciNet and zbMATH, which offer an entry for the `.bib` file for every article. At a faculty you also submit your thesis in a template, which is really a ready-made preamble.

## Preveri se

? Which row of the table “you type → you get” is correct?
- <code>&#36;x^10&#36;</code> → $x^{10}$
~ Without curly braces only the one goes into the exponent, and the output is $x^10$.
+ <code>&#36;x&#95;{12}&#36;</code> → $x_{12}$
- <code>&#36;sin x&#36;</code> → $\sin x$
~ Without the backslash LaTeX prints the italic letters $s$, $i$, $n$ as a product of variables: $sin x$.
- <code>&#36;3,5&#36;</code> → $3\text{,}5$
~ A comma without curly braces gets a space, as in a list: $3, 5$.
> The curly braces make sure that the whole number $12$ goes into the subscript. The other rows show three common mistakes.

? On a phone you type the formula $\int_0^1 x^2\,dx$ in LaTeX, without the dollar signs. Approximately how many characters do you type?
- approximately $5$
~ That is the number of visible symbols, but the command `\int` has four characters, and the limits and spaces add a few more.
+ approximately $15$
- approximately $60$
~ The commands are short: the integral is `\int`, the limits are `_0^1`. You would need that many characters for a very long formula.
> The code `\int_0^1 x^2\,dx` has $16$ characters, which is faster than inserting it through menus.

? Why do we write `\sin x` in maths mode and not `sin x`?
- Because `sin x` causes an error during compilation.
~ The compilation succeeds; the mistake is only in the appearance.
- Because `\sin` calculates the value of the sine.
~ LaTeX does not calculate anything, it only typesets text and formulas.
+ Because without the backslash LaTeX understands the letters sin as a product of three variables and prints them in italics.
> `\sin` prints the upright name of the function with the right spacing before the argument: $\sin x$ instead of $sin x$.

? In the PDF you want a displayed equation $a^2 + b^2 = c^2$ with the number $(1)$ on the right, to which you will refer later. Which code gives this?
- <code>&#36;a^2 + b^2 = c^2&#36;</code>
~ This is an inline formula: it is not displayed and has no number.
- <code>&#92;[ a^2 + b^2 = c^2 &#92;]</code>
~ The formula is displayed but has no number, so you cannot refer to it by a number.
+ `\begin{equation} a^2 + b^2 = c^2 \label{eq:pyth} \end{equation}`
- `\begin{itemize} \item a^2 + b^2 = c^2 \end{itemize}`
~ `itemize` is a list, not a maths environment; a power outside maths mode causes an error.
> The number comes from the `equation` environment, and the label `\label{eq:pyth}` makes the reference with `\eqref{eq:pyth}` possible.

? An equation with the label `eq:energy` now has the number $(3)$, and the text says “from `\eqref{eq:energy}` it follows”. You insert a new numbered equation before it and compile the document twice. What does the PDF say?
- “from (3) it follows”
~ A label is a name, not a number. When the number of the equation changes, the reference changes too.
- “from ?? it follows”
~ “??” remains only after a single compilation or with a wrong label name.
- “from eq:energy it follows”
~ The name of a label is never printed in the PDF, it serves only as a link.
+ “from (4) it follows”
> The new equation gets the number $(3)$, the old one $(4)$; the reference looks up the current number of the label.

:::simboli
E | energy of the battery | E = U \cdot Q | Wh | an example of a displayed equation with a number
U | voltage of the battery | | V |
Q | charge of the battery | | Ah | in the example also mAh
I | average current | | mA |
t | operating time of the battery | t = \dfrac{Q}{I} | h |
n | natural number in the theorem | | |
x | variable | | | italic in maths mode; the multiplication sign is $\times$
:::
