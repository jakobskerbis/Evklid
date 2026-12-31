---
izvirnik: fb91951f6ac4
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

At the beginning of the 1970s the Unix operating system was being developed at Bell Labs. Doug McIlroy proposed that programs should not be large and versatile but small, and that the output of one should become the input of the next, as with water pipes. Ken Thompson built **pipes** into the system and into the shell. Since then the principle has been: every program does one thing well, and we combine programs into chains. The **bash** shell (Bourne Again Shell) was created at the end of the 1980s for the GNU project and is today the default shell of most Linux systems.

Why does a computer scientist need this? Because data often do not come in a nice form. Imagine that you get a thousand files with measurements of temperature and precipitation from weather stations and have to find out how many hot days each station had. In the shell you do this with one line, without writing a program. You need the same skills on servers without a graphical interface, for compiling programs in C and for the scripts you will write in the next lesson.

## Razlaga

We start every section with a thought that seems self-evident but is wrong, and we correct it.

### Wrong thought 1: “the command itself understands what I have typed”

**Definition.** A **shell** is a program that reads a command line, parses it and starts other programs. It is not part of the kernel of the operating system but an ordinary user process.

When you type `ls -l *.csv`, the program `ls` never sees the asterisk. The shell processes the line in this order:

1. it splits it into **words** (spaces separate, quotes join);
2. it performs **expansions**: `~` into the home directory, <code>&#36;NAME</code> into the value of a variable, <code>&#36;(command)</code> into the output of a command, then **wildcards** (`*` any sequence of characters, `?` one character, `[abc]` one character from a set) into a list of matching file names;
3. it sets up the **redirections** (see below);
4. it starts the program and passes it the list of words as arguments.

So the program `ls` gets the arguments `-l`, `copy.csv`, `measurements.csv`. A test:

```bash
echo *.csv
# output: copy.csv measurements.csv
echo '*.csv'
# output: *.csv
```

Single quotes prevent all expansions. If the pattern does not match any file, bash leaves it unchanged (`echo nothing*.xyz` prints `nothing*.xyz`).

Files form a tree of directories with the root `/`. An **absolute path** starts with `/` (`/home/ana/data/measurements.csv`), a **relative** one is read from the current directory, which is printed by `pwd`; `.` is the current directory, `..` its parent, `~` the home directory. So `cd ../archive` goes one directory up and then into `archive`.

The basic commands we need: `pwd`, `cd`, `ls`, `cp`, `mv`, `rm`, `mkdir`, `cat`, `man` (the manual for any command) and the filters `head`, `tail`, `grep`, `cut`, `sort`, `uniq`, `wc`.

### Wrong thought 2: “permissions are a property of the user”

In Linux it is the **file** that has permissions (more precisely, its inode), for three classes: the **owner** (u), the **group** (g) and **others** (o). Each class has three permissions:

- `r` (read): for a file, read its contents; for a directory, list the names in it;
- `w` (write): for a file, change its contents; for a directory, create, rename and delete files in it;
- `x` (execute): for a file, run it as a program; for a directory, enter it (`cd`) and access the files in it.

`ls -l` prints, for example, `-rw-r-----`: the first character is the kind (`-` file, `d` directory), then there are three characters each for u, g, o. **Octal notation** converts each group of three into a digit: $r = 4$, $w = 2$, $x = 1$, absence $0$. `rw-` is $4 + 2 = 6$, `r--` is $4$, `---` is $0$, together `640`.

New files get their permissions from the **umask**: it says which bits we *take away* from the default permissions `666` for files and `777` for directories. With `umask 022` a new file gets `644`, a new directory `755`.

:::premisli
A directory has the permissions `r--` for others (without `x`). Can another user read a file in it if the file itself has the permission `r` for everyone?
---
No. The user can list the names in the directory but cannot get to the file, because access to the contents of a directory requires `x`. Permissions are checked on every directory of the path, not only on the final file.
:::

An important consequence: deleting a file is a change of the *directory*. You can delete a file without the `w` permission if you have `w` and `x` on the directory it is in.

### Wrong thought 3: “output always goes to the screen”

When it starts, every process gets three **file descriptors** (numbers of open streams):

:::risba skica
opis: A rectangle labelled process. An arrow labelled 0 stdin leads into it from above. An arrow labelled 1 stdout leads out of it to the right, and an arrow labelled 2 stderr leads downwards.
območje: 0; 10 .. 308; 172
enota: 1
napis: 154; 160 | 0 stdin | sredina
puščica: 154; 150 -> 154; 112
pravokotnik: 104; 72 .. 204; 110 | modra
napis: 154; 91 | process | sredina | debelo
puščica: 204; 91 -> 288; 91 | 1 stdout | nad
puščica: 154; 72 -> 154; 34
napis: 154; 22 | 2 stderr | sredina
:::

By default $0$ is the keyboard, while $1$ and $2$ are the screen. **Redirections** change where a descriptor points *before* the program is started:

- `command > f`: stdout to the file `f`; the file is first **emptied**;
- `command >> f`: stdout to the **end** of the file;
- `command < f`: stdin from the file;
- `command 2> f`: stderr to the file;
- `command > f 2>&1`: stdout to `f`, then stderr to wherever stdout points *at that moment*;
- `/dev/null`: a special file that discards everything.

Redirections are carried out **from left to right**. So `command 2>&1 > f` is not the same as `command > f 2>&1`: in the first case stderr copies the old target of stdout (the screen), and only then do we redirect stdout to `f`.

### Wrong thought 4: “a pipe is a temporary file”

**Definition.** A **pipe** `command1 | command2` connects the stdout of the first process to the stdin of the second. Both processes run **at the same time**; the kernel keeps a small buffer between them. When it is full, the first process waits; when it is empty, the second waits.

A program that reads stdin and writes stdout is a **filter**. Since the data are not stored in intermediate files, a pipe also works for a stream that cannot be stored (the endless output of a sensor).

**Exit status.** Every program returns an integer at the end: $0$ means success, anything else an error. The shell stores it in <code>&#36;?</code>. The operator `a && b` runs `b` only if `a` succeeded; `a || b` only if `a` did not succeed. The status of a pipeline is the status of the **last** command in it.

:::premisli
What is left in the file `data.csv` after the command `sort data.csv > data.csv`?
---
Nothing, the file is empty. The shell first sets up the redirection and empties the file, and only then starts `sort`, which reads an empty file. The correct way is `sort -o data.csv data.csv`, or sorting into a temporary file and then `mv`.
:::

## Rešeni primeri

All the examples use the file `measurements.csv` with made-up daily measurements from three weather stations (a header and $11$ lines):

```text
date,station,tmax,precipitation
2025-07-01,Ljubljana,31.2,0.0
2025-07-01,Koper,30.4,0.0
2025-07-01,Maribor,32.0,0.0
2025-07-02,Ljubljana,33.5,0.0
2025-07-02,Koper,31.1,0.0
2025-07-02,Maribor,29.8,4.2
2025-07-03,Ljubljana,28.4,12.6
2025-07-03,Koper,29.9,0.0
2025-07-03,Maribor,27.1,18.0
2025-07-04,Ljubljana,30.6,0.0
2025-07-04,Maribor,31.4,0.0
```

The decimal point here is part of the notation in the file, as programs read it.

### Example 1 (easier): permissions for a shared research folder

A climate data group has the file `measurements.csv` and the script `import.sh`. The owner should be able to do everything, the members of the group should read the measurements and read and run the script, others nothing. Which octal permissions do you set? What does `-rw-r-----` mean? What permissions does a new file get with `umask 027`?

**Podatki:** requirements for the file: u `rw`, g `r`, o nothing; for the script: u `rwx`, g `rx`, o nothing; umask `027`; default `666` for files and `777` for directories
**Iščemo:** the `chmod` commands, the meaning of the output, the permissions of a new file and a new directory

:::formula
digit of a class $= 4r + 2w + x$, where $r, w, x \in \{0, 1\}$; new permissions: the default ones without the bits that are in the umask
:::

**Rešitev:**

1. Measurements: u $4 + 2 = 6$, g $4$, o $0$, so `chmod 640 measurements.csv`.
2. Script: u $4 + 2 + 1 = 7$, g $4 + 1 = 5$, o $0$, so `chmod 750 import.sh`.
3. `-rw-r-----` is an ordinary file (`-`) with the permissions `rw-` (6), `r--` (4), `---` (0), so `640`, which is exactly the first requirement.
4. Umask `027` takes `w` (2) away from the group and everything (7) from others. File: from `666`, `640` remains. Directory: from `777`, `750` remains. A test with `touch` and `stat -c '%a'` does print `640` and `750`.
5. Answer: `chmod 640 measurements.csv`, `chmod 750 import.sh`; with `umask 027` new files get `640` and new directories `750`.

### Example 2: where the output goes

Predict the contents of the files after the commands and then check (the file `none.csv` does not exist):

```bash
echo first > a.txt
echo second > a.txt
echo third >> a.txt
ls measurements.csv none.csv \
  > output.txt 2> errors.txt
```

What is the exit status of the last command?

**Podatki:** a sequence of four commands, `measurements.csv` exists, `none.csv` does not
**Iščemo:** the contents of `a.txt`, `output.txt`, `errors.txt`, and <code>&#36;?</code>

:::formula
`>` empties and writes, `>>` appends to the end, `2>` redirects stderr; the status $0$ means success
:::

**Rešitev:**

1. The first command writes `first`. The second empties the file and writes `second`, so `first` disappears.
2. The third appends `third` to the end. In `a.txt` there are the lines `second` and `third`.
3. `ls` prints the name of the existing file to stdout, so `output.txt` contains the line `measurements.csv`.
4. The message about the non-existent file (`cannot access 'none.csv'`, translated in a Slovenian environment) goes to stderr, that is, to `errors.txt`.
5. Since one argument did not succeed, `ls` returns a non-zero status; in GNU `ls` this is $2$.
6. Answer: `a.txt` contains `second` and `third`, `output.txt` the name `measurements.csv`, `errors.txt` the error message, and <code>&#36;?</code> is $2$.

### Example 3 (harder): hot days by station

From `measurements.csv` find out: (a) how many measurements each station has, sorted by number; (b) the three warmest measurements; (c) how many hot days ($t_\mathrm{max} \ge 30\,^\circ\mathrm{C}$) each station had. The header must not be counted.

**Podatki:** `measurements.csv` with a header and $11$ lines; fields separated by a comma: date, station, tmax, precipitation
**Iščemo:** three pipelines and their outputs

:::formula
`tail -n +2` skips the header, `cut -d, -fN` selects a field, `sort | uniq -c` counts equal lines, `sort -t, -kN -nr` sorts by a field numerically in descending order, `grep -E` selects lines by a pattern
:::

**Rešitev:**

1. (a) We select field 2, sort (because `uniq` merges only *neighbouring* equal lines), count and sort by number:

```bash
tail -n +2 measurements.csv |
  cut -d, -f2 | sort |
  uniq -c | sort -nr
```

   Output: `4 Maribor`, `4 Ljubljana`, `3 Koper`.

2. (b) We sort whole lines by the third field:

```bash
tail -n +2 measurements.csv |
  sort -t, -k3 -nr |
  head -n 3
```

   Output: `2025-07-02,Ljubljana,33.5,0.0`, `2025-07-01,Maribor,32.0,0.0`, `2025-07-04,Maribor,31.4,0.0`, that is, Ljubljana $33.5$ (2 July), Maribor $32.0$ (1 July) and Maribor $31.4$ (4 July).

3. (c) A hot day is a line in which the third field starts with `3` and has two digits before the point. Since all the values are below $40$, the pattern `,3[0-9]\.[0-9],` is enough:

```bash
grep -E ',3[0-9]\.[0-9],' \
  measurements.csv | cut -d, -f2 |
  sort | uniq -c | sort -nr
```

   Output: `3 Ljubljana`, `2 Maribor`, `2 Koper`; altogether $3 + 2 + 2 = 7$ hot days. The header does not have to be removed, because it does not match the pattern.
4. Why not `uniq -c` without `sort`: the lines are sorted by date, so the same station would appear several times separately.
5. Answer: Maribor and Ljubljana have $4$ measurements each, Koper $3$; the warmest is Ljubljana on 2 July with $33.5\,^\circ\mathrm{C}$; Ljubljana had $3$ hot days, Maribor and Koper $2$ each. For values from $40$ upwards the pattern would also have to include `4[0-9]`.

### Example 4: your turn – sorting in place

A colleague wanted to sort the file `copy.csv` (a copy of `measurements.csv`, $12$ lines) with the command `sort copy.csv > copy.csv`. After the command the file has $0$ bytes. Explain and correct.

**Podatki:** `copy.csv` with $12$ lines, the command `sort copy.csv > copy.csv`, the result $0$ bytes
**Iščemo:** the cause and the correct command

:::formula
the order of processing: parsing → expansions → redirections → starting the program
:::

**Rešitev:**

1. Before starting `sort` the shell processes the redirection `> copy.csv`.
2. `>` opens the file for writing and empties it.
3. Finish it: what does `sort` read, and which command does what the colleague wanted?

:::premisli
What does `sort` read, and what is the correct way?
---
`sort` reads a file that is already empty and prints nothing, so $0$ bytes remain. Correct: `sort -o copy.csv copy.csv` (`sort` first reads everything and only then writes) or `sort copy.csv > tmp && mv tmp copy.csv`. After the correction the file has $12$ lines again; the header gets sorted in among the data, so it is better to remove it first with `tail -n +2`.
:::

## Pogoste napake

- **“The command understands the asterisk.”** Wildcards are expanded by the shell before it starts the program. So `'*.csv'` in quotes stays an asterisk, while `rm *` deletes everything that the shell lists.
- **`>` instead of `>>`.** A single `>` always empties the file first. A log of measurements that a script writes with `>` always contains only the last line.
- **The order of `2>&1`.** `command 2>&1 > f` sends errors to the screen; to put both into the file write `command > f 2>&1`.
- **`uniq` without `sort`.** `uniq` merges only consecutive equal lines.
- **Permissions on the file only.** To access a file you need `x` on every directory of the path; deletion depends on the permissions of the directory.

## Povzetek

- The shell parses the line into words, performs expansions (`~`, <code>&#36;NAME</code>, <code>&#36;(…)</code>, `*`, `?`, `[…]`), sets up redirections and starts the program.
- `rwx` permissions for the owner, the group and others; in octal $r = 4$, $w = 2$, $x = 1$; `x` on a directory means entry; the umask takes bits away from `666` or `777`.
- Descriptors: $0$ stdin, $1$ stdout, $2$ stderr. `>` empties, `>>` appends, `2>` errors, `> f 2>&1` both; redirections from left to right.
- A pipe `a | b` connects stdout to stdin, and the two processes run at the same time; the filters `grep`, `cut`, `sort`, `uniq -c`, `wc`, `head`, `tail`.
- The exit status in <code>&#36;?</code>, $0$ is success; `&&` and `||`; the status of a pipeline is the status of the last command.

## Za izpit

You must be able to state:

- the order in which the shell processes a command line, and the consequences (quotes, `sort f > f`);
- the meaning of `r`, `w`, `x` for a file and for a directory, octal notation and the umask;
- the three standard descriptors and all the forms of redirection, including the difference between `> f 2>&1` and `2>&1 > f`;
- what a pipe is, why the two processes run at the same time and what a filter is;
- the exit status, `&&`, `||` and the status of a pipeline.

### Task 1

The directory contains `measurements.csv` (as above) and no file `missing.csv`. The file `report.txt` does not exist at the start. We execute:

```bash
grep -q Kredarica measurements.csv &&
  echo "ok" || echo "missing" \
  >> report.txt 2>&1
cut -d, -f2 missing.csv |
  sort -u > stations.txt \
  2>> report.txt
```

At the end we print the exit status of the last pipeline (<code>echo &#36;?</code>).

(a) What is in `report.txt` and in `stations.txt`? (b) What does the last command print, and why? (c) How would you make the status of a pipeline non-zero if any command in it fails? (d) With a single pipeline calculate how many different days without precipitation there are in `measurements.csv`, and give the number of lines after each step.

**Rešitev:**

1. (a) `grep -q` does not find Kredarica and returns $1$, so `echo "ok"` is not executed, but `echo "missing"` is. The redirection `>>` applies only to this last `echo`, so `report.txt` gets the line `missing`.
2. In the second pipeline `2>> report.txt` stands with `sort`, not with `cut`. So the error of `cut` (the file does not exist) goes to the screen, not to the report. `sort` gets empty input, so `stations.txt` is empty ($0$ bytes).
3. (b) It prints $0$: the status of a pipeline is the status of the last command `sort`, which succeeded, although `cut` did not.
4. (c) `set -o pipefail` before the pipeline; then the status of the pipeline is the status of the last command that failed. We catch the error of `cut` in the report with `cut … 2>> report.txt`.
5. (d) The pipeline and the number of lines:

<pre><code>tail -n +2 measurements.csv |
  grep ',0\.0&#36;' |
  cut -d, -f1 | sort -u | wc -l
</code></pre>

   `tail` gives $11$ lines, `grep` keeps $8$ dry measurements ($11 - 3 = 8$), `cut` keeps all $8$ (only the dates), `sort -u` leaves $4$ different dates, and `wc -l` prints $4$.
6. Answer: (a) `report.txt` contains `missing`, `stations.txt` is empty; (b) $0$; (c) `set -o pipefail`; (d) $4$ days (on every day at least one station had no precipitation).

### Task 2

Describe precisely how bash processes the line `ls -l ~/data/*.csv > list.txt 2>&1`. Justify why `ls -l ~/data/*.csv 2>&1 > list.txt` gives a different result. Explain which permissions a user needs to be allowed to delete the file `~/data/a.csv`.

**Rešitev:**

1. Parsing into words: `ls`, `-l`, `~/data/*.csv`, `>`, `list.txt`, `2>&1`.
2. Expansions: `~` becomes the home directory, e.g. `/home/ana`; the pattern `*.csv` becomes a list of all the files with the extension `.csv` in this directory (or stays unchanged if there are none).
3. Redirections from left to right: descriptor $1$ is opened on `list.txt` (the file is emptied); `2>&1` makes descriptor $2$ a copy of descriptor $1$, so also `list.txt`.
4. The shell starts `ls` with the arguments `-l` and the expanded names. `ls` itself sees neither `~`, nor `*`, nor the redirections.
5. With `2>&1 > list.txt`, $2$ is first copied to the current target of $1$, which is the screen; only then does $1$ point to the file. The errors go to the screen, the list to the file.
6. Deletion: `rm` changes the directory `data` (it removes an entry), so `w` and `x` are needed on `~/data`, and `x` on all the directories above it. The permissions of the file itself do not matter (`rm` only asks if the file does not have `w`). An exception is a directory with the sticky bit (`t`, e.g. `/tmp`): there only the owner of the file or the owner of the directory may delete the file.

## Drugače: Na sliki

Imagine a pipeline as a conveyor belt in a sorting plant.

:::risba skica
opis: A pipeline as a conveyor belt in two rows. Top row: file, an arrow to the station tail, an arrow to the station grep. The belt continues into the bottom row: the station cut, an arrow to the station sort -u, an arrow to the station wc. Below each station is the number of lines that leave it: file 12, tail 11, grep 8, cut 8, sort -u 4, wc prints “4”.
območje: 0; 14 .. 308; 172
enota: 1
napis: 40; 150 | file | sredina
puščica: 76; 150 -> 118; 150
pravokotnik: 120; 134 .. 180; 166 | modra
napis: 150; 150 | tail | sredina
puščica: 180; 150 -> 218; 150
pravokotnik: 220; 134 .. 280; 166 | modra
napis: 250; 150 | grep | sredina
napis: 40; 120 | 12 | sredina
napis: 150; 120 | 11 | sredina
napis: 250; 120 | 8 | sredina
črta: 280; 150 -> 298; 150 -> 298; 98 -> 10; 98 -> 10; 60 -> 28; 60 | puščica
pravokotnik: 30; 44 .. 90; 76 | modra
napis: 60; 60 | cut | sredina
puščica: 90; 60 -> 128; 60
pravokotnik: 130; 44 .. 210; 76 | modra
napis: 170; 60 | sort -u | sredina
puščica: 210; 60 -> 248; 60
pravokotnik: 250; 44 .. 300; 76 | modra
napis: 275; 60 | wc | sredina
napis: 60; 28 | 8 | sredina
napis: 170; 28 | 4 | sredina
napis: 275; 28 | "4" | sredina
:::

Below each station of the belt is the number of lines that leave it (data from Task 1). All the workers work at the same time: `grep` does not wait for `tail` to finish but picks up the lines as soon as they arrive. `sort` is an exception: it cannot sort until it has seen the last line, so it collects everything and only then passes it on. Stderr is a side exit next to each worker that does not join the belt.

## Drugače: Korak za korakom s številkami

The octal notation of permissions is a three-digit number in base $8$, and each digit is three bits.

1. We split `rwxr-x---` into `rwx`, `r-x`, `---`.
2. We write the bits as $1$ or $0$: $111$, $101$, $000$.
3. We convert each group of three: $1 \cdot 4 + 1 \cdot 2 + 1 = 7$, $1 \cdot 4 + 0 \cdot 2 + 1 = 5$, $0$.
4. The result is `750`.
5. Umask `022` in bits is $000\,010\,010$. The default permissions `666` are $110\,110\,110$. Where the umask has $1$ we put $0$: $110\,100\,100$, which is `644`.

Notice that the umask is not subtraction: `666` with the umask `027` gives `640`. The octal subtraction $666 - 027$ would give `637`, in which others would get `rwx`, although the umask takes everything away from them. Only the bits that were switched on are removed.

## Drugače: Uporaba v stroki

- **Climate and environmental databases.** Measurements from stations, satellite data and the results of models are often in thousands of text files. We make the first check (how many files, which stations, missing values) with pipelines of `find`, `grep`, `cut`, `sort`, `uniq`, before we load the data into Python or R.
- **Servers and computing clusters.** Servers and supercomputers have no graphical interface. Jobs for a computing cluster are bash scripts, and logs are examined with `tail -f log | grep ERROR`.
- **Security.** Permissions and the umask determine who can see personal data on a shared server. The mistake `chmod 777` is a common cause of data leaks.
- **Software development.** Compiling and testing programs in C runs from the shell; automatic tests check the exit status (`make && ./test || echo error`).

## Preveri se

? Which of these programs is not a filter?
- `grep`
~ `grep` reads stdin or a file and writes the selected lines to stdout: a filter.
- `sort`
~ `sort` reads lines and writes them sorted: a filter.
+ `cd`
- `wc`
~ `wc` reads the input and writes the number of lines, words and characters: a filter.
> `cd` is not a program that would read and write streams but a built-in shell command that changes the shell's current directory.

? What is the octal notation of the permissions `rwxr-xr--`?
- `751`
~ You swapped the values ($r = 1$, $x = 4$): `r-x` happens to give $5$ again, but `r--` is $4$, not $1$.
+ `754`
- `764`
~ The middle group of three `r-x` is $4 + 1 = 5$, not $6$.
- `457`
~ You read the groups of three in reverse order: the first is the owner (u), then the group (g), and the last is others (o).
> `rwx` $= 7$, `r-x` $= 5$, `r--` $= 4$.

? Every day a script writes a summary of the measurements with <code>echo "&#36;summary" &gt; log.txt</code>. What is the consequence?
- The log grows every day.
~ This would be true for `>>`; a single `>` empties the file every time.
- The shell reports an error, because the file already exists.
~ By default bash overwrites existing files without asking (except with `set -o noclobber`).
+ The log always contains only the last summary.
- The summaries are written to the screen and to the file.
~ The redirection sends stdout only to the file; for both you would need `tee`.
> `>` empties the file before every write; to append, use `>>`.

? A student counts the measurements by station: (1) `tail -n +2 measurements.csv` removes the header; (2) `cut -d, -f2` selects the station; (3) `uniq -c` counts; (4) `sort -nr` sorts by number. Which step is wrong?
- step 1
~ `tail -n +2` does print from the second line onwards.
- step 2
~ The station is the second field and the separator is a comma: correct.
+ step 3, because `sort` is missing before `uniq -c`
- step 4
~ `sort -nr` sorts the lines with counts numerically in descending order: correct.
> `uniq` merges only neighbouring equal lines; the lines are sorted by date, so they must be sorted before `uniq -c`.

? A researcher saves the results of a climate model in `~/project/results.nc` with the permissions `644`. A colleague from the same group reports “Permission denied” when trying to read it. The directory `~/project` has `700`. What is the cause?
+ The group does not have the `x` permission on the directory `~/project`, so it cannot get to the file.
- The file does not have the `x` permission for the group.
~ Reading a file does not require `x` on the file; it requires `r`, which the group has.
- The file has the extension `.nc`, which Linux does not know.
~ Linux does not determine permissions by the extension.
- The colleague should have used `cat` instead of another program.
~ The program does not matter; the kernel checks the permissions on every directory of the path.
> A directory with `700` allows entry only to the owner. The solution is `chmod 750 ~/project` (and `x` on the directories above it).

:::simboli
r | read permission | | | $4$ in octal notation
w | write permission | | | $2$ in octal notation
x | permission to execute or to enter a directory | | | $1$ in octal notation
:::
