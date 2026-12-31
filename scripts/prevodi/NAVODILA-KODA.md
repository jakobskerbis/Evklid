# Translating texts inside Evklid's code (exercises, simulations, 3D, screens)

For translator and reviewer agents. Language, tone, terms, symbols, names and exams: exactly as in `scripts/prevodi/NAVODILA.md` (read »Conventions« and »Terms« there first).
British English, decimal point, pupil is "you". These are short pieces of an app: exercise texts, hints, explanations of mistakes, button and slider labels, picture captions.

## Format
Input: `number|text`. Output: the **same numbers**, one line each, no blank lines, no comments.
- `⟨1:expr⟩` is a value the program puts in (the code after the colon is only a hint; later in the line it appears as `⟨1⟩`). Write `⟨1⟩`. You may move it; keep every one.
  Look at the code hint: `⟨1:n⟩ ur` is a number, `⟨2:P.ime⟩` a word translated on another line. A value that is a noun can stand in any case in Slovenian; in English make the sentence work with the plain noun (`Izračunaj maso ⟨1⟩.` → `Calculate the mass of ⟨1⟩.`).
  A value you cannot know (`⟨2:k === 1 ? "a" : "i"⟩`, a Slovenian word ending): leave it out if the English needs no ending. The tool then only warns.
- `⟦1:$…$⟧` is a formula without words: write `⟦1⟧`. Use each one once; you may move them.
- Other formulas are written out because they contain Slovenian words: translate only the words (`m_{raztopine}` → `m_\text{solution}`, `\text{pot}` → `\text{distance}`), keep all else, including `\mathrm{…}` units and every backslash.
- `⏎` is a new line: keep them. HTML tags and `&nbsp;` stay; translate text and `aria-label`, `title`, `alt` values between them.
- Spaces at the ends are kept by the tool. A piece can be part of a sentence (`, ki ima maso`): translate it so that it still joins.
- `12?|word` may be an internal name instead of a text. Is it a word a pupil could read? Translate it. An id, file, CSS class, key (`telo/zenski.glb`, `lab-voda`)? Answer `12|=`. A trailing `⟦tip⟧` only names the place in the code; leave it out.
- Very short texts count too: `⟨1⟩ je ⟨2⟩.` → `⟨1⟩ is ⟨2⟩.`, ` v $n$` → ` in $n$`. One missing »je« keeps the whole exercise Slovenian. Before a noun that the program puts in, write `a(n) ⟨1⟩`; it becomes "a" or "an".
- `=` also means "same in English" (`Mol`, `Kripton (Kr)` when nothing changes).
- `12?|/^Zapisano/` is a regular expression that the code tests on text shown on the screen: write the expression that matches the **English** text of that place (`/^Recorded/`), with the same groups and flags. Look up the English text in the dictionary of the module that shows it. `test/jezik/koda-bere-zaslon.test.js` checks this.
- `12!|text`: only when the numbers must differ (»3 krat« → "three times").

## Things that break the app if you get them wrong
- **Same text → same translation.** Options of one question are different texts and must stay different in English.
  A repeated text appears only in the first file; the tool copies its translation to the others, so translate it so that it works everywhere.
- Noun lists by number (`meter, metra, metri, metrov`): four forms on one or four lines. Give singular for the first, plural for the rest (`metre, metres, metres, metres`).
- Comma lists that the program splits (`mah, praprot, smreka`): same number of items, same order. The same for ` | ` and `;` lists.
- Search words for the 3D atlas (`koleno kolena`): the English words a pupil would type (`knee`).
- Short labels stay short (button, axis, table head): about as long as the Slovenian.
- A sentence starting with a value: the program may capitalise it; do not add words before it only for that.

## Work loop
For each name in your batch file `/tmp/prevod/ks/<NNN>.txt`: Read `/tmp/prevod/koda-in/<name>.txt` completely, translate, Write `/tmp/prevod/koda-out/<name>.txt` in one go, then run
`node scripts/prevodi/koda.mjs sestavi <source>.js /tmp/prevod/koda-out/<name>.txt` (source: the name with `__` → `/`, without `@1`, `@2` …).
Fix every `NAPAKA` (edit the out file, run again). `opozorilo` lines are possible leftovers: fix real ones. If a text is unclear, look it up in the source file with `grep -n`; do not read whole source files.
Translate yourself; no scripts or services that translate. A factual or arithmetical error in the source: translate it faithfully and report file and text.
Do not run git, do not change other files. Final message: files done, files not done, source errors found. Nothing else.

## Review
Reviewer: read the pairs side by side (`koda-in` and `koda-out`), check meaning, terms, numbers, units, that values fit the sentence and options stay different; correct the out file and run `sestavi` again.
Pictures of lessons (`public/skice-lekcij/*/slike.html`) have their own tool: `scripts/prevodi/skice.mjs`. A dictionary entry added by hand (a word that the tool does not list, e.g. `"S V J Z": "N E S W"`) stays while the text exists in the code.
After all batches: `sestavi-vse /tmp/prevod/koda-out` (repeated texts), `preveri 20` (same numbers and answers in both languages), `stanje` (what is left).
