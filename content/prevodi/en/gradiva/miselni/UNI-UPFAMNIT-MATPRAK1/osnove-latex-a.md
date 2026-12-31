---
izvirnik: fdda37542f5a
avtor: AI
stanje: osnutek
---
- Markup instead of a button
  - command: `\command{argument}`, e.g. `\textbf{urgent}`
  - you compile a `.tex` file with `pdflatex` into a PDF
- Preamble and body
  - `\documentclass`, `\usepackage`, `\newtheorem`
  - content between `\begin{document}` and `\end{document}`
  - `\section` numbers itself: 1, 2, 2.1
- Maths mode
  - inline between two dollar signs, displayed on its own line
  - `x^{10}`, `a_{12}`: without braces only one character
  - `\sin`, `\text{…}`, decimal comma `3{,}5`
- Environments
  - `itemize`, `enumerate`, `equation`, `align`
  - `theorem` with `\newtheorem`, `proof` from `amsthm`
  - close them in reverse order
- References
  - `\label{eq:name}`, then `\ref` or `\eqref`
  - compile twice: the numbers are stored in `.aux`
  - “??” after two compilations: the name does not match the label
- Bibliography
  - `thebibliography`, `\bibitem{key}`, `\cite{key}`
  - longer works: a `.bib` file and BibTeX
