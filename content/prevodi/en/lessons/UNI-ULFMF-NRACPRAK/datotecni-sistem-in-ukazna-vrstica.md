---
izvirnik: bd71cfba8ab0
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Your classmate Miha says: “The command line is just an old-fashioned file explorer without pictures. Everything you do in it, you can do just as fast with the mouse.”

Let us test the claim. On every clear night a telescope at an observatory takes about $400$ images of the night sky. Every morning the images have to be moved into their own directory, separated from the notes and renamed by object. With the mouse this means hundreds of clicks every day. On the command line it is one command. Better still: you can write the commands into a file and run them again tomorrow without clicking anything.

Miha is partly right. Both ways work with the same files and the same directories. The difference is in *how* you tell them what you want. This lesson teaches you the second way: how to move between directories, which commands you need every day and how to build a script from commands. Without this knowledge you will not be able to run Python programs, compile LaTeX documents or process measurement data.

## Razlaga

**1. The same tree, a different view.** Files on a disk are organised into **directories** (folders). A directory can contain files and other directories. This creates a **tree**: at the top is the **root**, and branches grow out of it. In a file explorer you see the tree as windows with icons. On the command line you do not see it, so you have to picture it. An example is the tree of the astronomer Ana:

:::risba skica
opis: A directory tree. The root / contains the directory home, which contains the directory ana, which contains the directory astro. In astro there are the directories mars and jupiter. In mars there are the directory images and the file measurements.csv, and in jupiter there is the file moons.txt.
območje: 0; 0 .. 14; 9
napis: 0,5; 8,5 | / | desno
črta: 0,9; 8,15 -> 0,9; 7,5 -> 1,9; 7,5 | siva
napis: 2; 7,5 | home/ | desno
črta: 2,4; 7,15 -> 2,4; 6,5 -> 3,4; 6,5 | siva
napis: 3,5; 6,5 | ana/ | desno
črta: 3,9; 6,15 -> 3,9; 5,5 -> 4,9; 5,5 | siva
napis: 5; 5,5 | astro/ | desno
črta: 5,4; 5,15 -> 5,4; 4,5 -> 6,4; 4,5 | siva
napis: 6,5; 4,5 | mars/ | desno
črta: 6,9; 4,15 -> 6,9; 3,5 -> 7,9; 3,5 | siva
napis: 8; 3,5 | images/ | desno
črta: 6,9; 4,15 -> 6,9; 2,5 -> 7,9; 2,5 | siva
napis: 8; 2,5 | measurements.csv | desno
črta: 5,4; 5,15 -> 5,4; 1,5 -> 6,4; 1,5 | siva
napis: 6,5; 1,5 | jupiter/ | desno
črta: 6,9; 1,15 -> 6,9; 0,5 -> 7,9; 0,5 | siva
napis: 8; 0,5 | moons.txt | desno
:::

**2. Where am I?** In a file explorer you can see which folder is open. On the command line you are always “in” exactly one directory. We call it the **current (working) directory**. The command `pwd` (*print working directory*) prints it:

```text
ana@pc:~/astro/mars> pwd
/home/ana/astro/mars
```

The text before the command is the **prompt**. It shows the user name, the computer name and the current directory. (It often ends with a dollar sign; here `>` is used instead.) The character `~` is short for the **home directory**, here `/home/ana`.

**3. A path is the address of a file.** A file explorer shows the address in the bar at the top of the window. On the command line you write it yourself. You separate directory names with a slash `/`. There are two kinds of path:

- an **absolute path** starts with `/` (at the root): `/home/ana/astro/jupiter/moons.txt`. It is valid no matter where you are.
- a **relative path** does not start with `/`. It is read from the current directory onwards: from `/home/ana/astro`, `jupiter/moons.txt` is the same file.

Two special names: `.` is the current directory, and `..` is the directory one level up (the parent).

:::premisli
Ana is in `/home/ana/astro/mars`. Where does `cd ..` take her, and where does `cd /`? Make a prediction before you read on.
---
`cd ..` moves her one level up, to `/home/ana/astro`. `cd /` sends her to the root of the tree, because the path starts with a slash and is therefore absolute.
:::

**4. Basic commands next to mouse actions.** Every mouse action has its own command. Let us put them side by side:

| With the mouse | Command | Example |
|---|---|---|
| open a folder | `cd` | `cd images` |
| look at the contents | `ls` | `ls -l` |
| new folder | `mkdir` | `mkdir archive` |
| copy | `cp` | `cp a.txt b.txt` |
| move, rename | `mv` | `mv a.txt archive/` |
| delete | `rm` | `rm old.txt` |
| open a text file | `cat` | `cat moons.txt` |

The general form is *command, options, arguments*, separated by spaces. An **option** (e.g. `-l` for `ls`) changes how a command behaves: `ls -l` also prints the size and the date. An **argument** says what the command works on. You get a description of a command with `man ls` or `ls --help`.

**5. Three differences that matter.** The table shows that commands and clicks correspond. The differences are more important.

*There is no recycle bin.* A file deleted with `rm` does not go to the recycle bin. It disappears at once and you cannot bring it back.

*A pattern instead of selecting.* With the mouse you click each file separately. On the command line you write a **pattern**: the asterisk `*` means “any sequence of characters”. The command `mv *.fits raw/` moves all files with the extension `.fits` (a format for astronomical images) at once.

*Precision.* A file explorer forgives a lot. The command line does not. On Linux, upper-case and lower-case letters are different (`Images` is not `images`), and a space separates arguments. So you put a name with a space in quotation marks: `cd "night sky"`.

:::premisli
A directory contains `m31.fits`, `m42.fits` and `m42.png`. Which files does the pattern `m42.*` match, and which does `*.fits` match?
---
`m42.*` matches `m42.fits` and `m42.png`, because both start with `m42.`. `*.fits` matches `m31.fits` and `m42.fits`, because both end with `.fits`. The file `m42.fits` matches both patterns.
:::

**6. A script: commands that the computer remembers.** A file explorer does not remember clicks. Commands, however, can be written into a plain text file, one line after another. Such a file is called a **script**. It usually has the extension `.sh`:

```bash
#!/bin/bash
# organise.sh: tidy up the night images
mkdir -p raw
mv *.fits raw/
ls raw
```

The first line (the *shebang*) says which program executes the script. Lines with `#` are comments. The option `-p` for `mkdir` means: create the directory if it does not exist yet, otherwise do not report an error.

You can run the script in two ways:

- `bash organise.sh`, or
- first, once, `chmod +x organise.sh` (permission to execute), then `./organise.sh`.

Why `./`? The shell (the program that reads your commands) looks for commands only in certain system directories, not in the current one. With `./` you tell it to take the script from exactly the current directory.

A script executes commands just as if you had typed them yourself, and it does so **in the directory from which you run it**. This detail causes many surprises.

**7. Windows.** The command line described here is *bash* (Linux, macOS, on Windows via WSL or Git Bash). In PowerShell `cd`, `ls`, `pwd`, `mkdir`, `cp`, `mv`, `rm` and `cat` work in a similar way, but paths are separated by `\`.

## Rešeni primeri

### Example 1 (easier): absolute and relative path

Ana is in the directory `/home/ana/astro/mars` (the tree above). She wants to print the file `moons.txt` from the directory `jupiter`. Write the command with an absolute path and with a relative path.

**Podatki:** current directory `/home/ana/astro/mars`; the file `moons.txt` is in `/home/ana/astro/jupiter`; the command `cat` prints the contents
**Iščemo:** the `cat` command with an absolute path and with a relative path

:::formula
Absolute path: from the root `/` downwards. Relative path: from the current directory; `..` means one level up.
:::

**Rešitev:**

1. The absolute path goes from the root: `/home/ana/astro/jupiter/moons.txt`.
2. For the relative path we first find the common ancestor. This is `astro`, one level above `mars`, so we start with `..`.
3. From `astro` we go down into `jupiter` and take the file: `../jupiter/moons.txt`.
4. Answer: `cat /home/ana/astro/jupiter/moons.txt` or `cat ../jupiter/moons.txt`. The first command works from any directory, the second only from `mars`.

### Example 2: tidying up with a pattern

The directory `images` contains $12$ files: $9$ images with the extension `.fits` and $3$ `.txt` notes. Ana runs `mkdir raw` and then `mv *.fits raw/`. How many entries does `ls` then print in the directory `images`?

**Podatki:** $12$ files, of which $9$ are `.fits` and $3$ are `.txt`; the commands `mkdir raw` and `mv *.fits raw/`
**Iščemo:** the number of entries printed by `ls`

:::formula
Entries after the commands = before $-$ moved files $+$ new directories
:::

**Rešitev:**

1. `mkdir raw` adds one new entry, the directory `raw`.
2. The pattern `*.fits` matches all $9$ images, and `mv` moves them into `raw`. They are no longer in `images`.
3. We count: $12 - 9 + 1 = 4$.
4. Answer: `ls` prints $4$ entries, the three `.txt` notes and the directory `raw`. The images have not disappeared; you can see them with `ls raw`.

### Example 3 (harder): a script run from the wrong directory

The script `organise.sh` (Explanation, point 6) is saved in the directory `/home/ana/night`. On the first night $40$ `.fits` images were created there. Ana runs the script in the right directory. The next night $35$ new images arrive. This time Ana is in her home directory `~` and types `bash night/organise.sh`. What happens, and how should she run the script correctly? How many images are there in `raw` then?

**Podatki:** the script is in `/home/ana/night`; 1st night $40$ images, 2nd night $35$ images; the second time it is run from `/home/ana`
**Iščemo:** what the second run does, the correct command and the final number of images in `night/raw`

:::formula
A script executes commands in the directory from which you run it, not in the directory where it is saved.
:::

**Rešitev:**

1. First run from `night`: `night/raw` is created with $40$ images.
2. Second run from `~`: `mkdir -p raw` creates a *new*, empty directory `~/raw`, because the relative path is read from `~`.
3. `mv *.fits raw/` looks for images in `~`, where there are none. The command reports an error (`cannot stat '*.fits'`), and the $35$ new images stay in `night`.
4. Correct: `cd ~/night` and then `bash organise.sh`. This time `mkdir -p` does not report an error, even though `raw` already exists.
5. `raw` then contains $40 + 35 = 75$ images.
6. Answer: running it from the wrong directory creates an empty `~/raw` and moves nothing. After it is run from `night`, there are $75$ images in `night/raw`.

### Example 4: your turn

Ana is now in `/home/ana/astro/mars/images`. Again she wants to print `moons.txt` from `/home/ana/astro/jupiter`, this time with a relative path.

**Podatki:** current directory `/home/ana/astro/mars/images`; target `/home/ana/astro/jupiter/moons.txt`
**Iščemo:** the `cat` command with a relative path

:::formula
Each `..` means one level up; from the common ancestor you go down.
:::

**Rešitev:**

1. The common ancestor is again `astro`.
2. From `images` to `astro` you have to go two levels up: first to `mars`, then to `astro`.
3. Put the path together yourself, then check:

:::premisli
What is the command?
---
`cat ../../jupiter/moons.txt`. The first `..` leads to `mars`, the second to `astro`, then you go down into `jupiter`.
:::

## Pogoste napake

- **“A command does the same thing wherever I am.”** A relative path is read from the current directory, so `cat measurements.csv` works in one directory and reports `No such file or directory` in another. Fix: first `pwd`, then the path; or use an absolute path.
- **“Deleted files go to the recycle bin.”** With `rm` there is no recycle bin. `rm *` in the wrong directory deletes all the files in it. Fix: before deleting with a pattern, run `ls` with the same pattern and see what it will match.
- **A path with a slash at the start.** `cd /images` does not mean “the directory images here”, but “the directory images in the root”, which does not exist. Fix: a relative path has no `/` at the start.
- **Spaces and capital letters.** `cd night sky` is understood as two arguments; `Images` and `images` are two different directories. Fix: quotation marks around the name; better still, use names without spaces and in lower case.
- **“The script does not start, so it is broken.”** The error `Permission denied` for `./organise.sh` means only that the file does not have permission to execute. Fix: `chmod +x organise.sh` or `bash organise.sh`.

## Povzetek

- Files form a directory tree with the root `/`; `~` is the home directory, `.` the current one, `..` the parent.
- An absolute path starts with `/` and is valid everywhere; a relative one is read from the current directory (`pwd`).
- Basic commands: `pwd`, `cd`, `ls`, `mkdir`, `cp`, `mv`, `rm`, `cat`. Form: command, options, arguments.
- `*` in a pattern means any sequence of characters; `rm` deletes for good, without a recycle bin.
- A script is a text file with commands (`#!/bin/bash` at the top). You run it with `bash name.sh` or, after `chmod +x`, with `./name.sh`. The commands are executed in the directory from which you run it.

## Za izpit

You should be able to state:
- what the root `/`, the home directory `~`, the current directory `.` and the parent `..` are, and what `pwd` prints;
- the definitions of an absolute and a relative path, and how you get the absolute path from a relative path and the current directory;
- what `cd`, `ls`, `mkdir` (and the option `-p`), `cp`, `mv`, `rm` and `cat` do, and the general form of a command: command, options, arguments;
- what a pattern with the asterisk `*` matches and why `rm` with a pattern is dangerous;
- what a script is, what the line `#!/bin/bash` means, the two ways of running it and in which directory its commands are executed.

### Task 1

The directory `/home/ana/night` contains $58$ files: $30$ images with names of the form `m31_….fits`, $18$ images of the form `m42_….fits`, $6$ `.png` pictures, $3$ `.txt` notes and the script `process.sh`:

```bash
#!/bin/bash
mkdir -p m31
mkdir -p archive
mv m31_*.fits m31/
cp *.txt archive/
rm *.png
ls
```

(a) Ana is in `/home/ana/night` and types `bash process.sh`. How many entries does the last command `ls` print? How many files are there in `m31` and how many in `archive`? (b) Then she types `cd m31` and `bash ../process.sh`. What does each command of the script do, and what does `ls` print? (c) How many files (not counting directories) are there after both runs in the whole tree under `/home/ana/night`?

**Rešitev:**

1. First run, the current directory is `night`. The two `mkdir -p` commands create the directories `m31` and `archive`: $2$ new entries.
2. The pattern `m31_*.fits` matches $30$ images; `mv` moves them into `m31`. The images `m42_….fits` do not start with `m31_`, so they stay.
3. `cp *.txt archive/` makes copies of the three notes in `archive`; the originals stay, and the number of entries in `night` does not change.
4. `rm *.png` permanently deletes $6$ pictures.
5. Entries in `night`: $58 + 2 - 30 - 6 = 24$. These are $18$ `m42` images, $3$ notes, the script and two directories: $18 + 3 + 1 + 2 = 24$. In `m31` there are $30$ files, in `archive` there are $3$.
6. Second run, the current directory is `night/m31`. The path `../process.sh` points to the script one level up, but the commands are executed in `night/m31`. So the two `mkdir -p` commands create the new directories `night/m31/m31` and `night/m31/archive`.
7. `mv m31_*.fits m31/` finds all $30$ images in the current directory and moves them one more level down, into `night/m31/m31`.
8. `cp *.txt archive/` and `rm *.png` report an error (`No such file or directory`), because there is no `.txt` or `.png` file in `night/m31`. They change nothing; the script continues with the next line.
9. `ls` prints $2$ entries: `archive` and `m31`. The directory `night/m31/archive` is empty.
10. Files in the tree: in `night` there are $18 + 3 + 1 = 22$, in `night/archive` $3$, in `night/m31/m31` $30$. Altogether $22 + 3 + 30 = 55$. Check: $58 - 6 + 3 = 55$ ($6$ pictures deleted, $3$ copies added).
11. Answer: (a) `ls` prints $24$ entries, there are $30$ files in `m31` and $3$ in `archive`; (b) `night/m31/m31` with $30$ images and an empty `night/m31/archive` are created, `cp` and `rm` report an error, `ls` prints $2$ entries; (c) there are $55$ files in the tree.

### Task 2

State precisely the definitions of an absolute and a relative path. Ana is in the directory `/home/ana/astro/mars/images` (the tree from the Explanation). For each path, write down the absolute path it means and justify whether it exists: (a) `../measurements.csv`, (b) `../../jupiter/moons.txt`, (c) `/astro/mars`, (d) `./../../jupiter/..`, (e) `../../../../..`.

**Rešitev:**

1. An absolute path starts with `/` and lists the directories from the root downwards; it means the same thing regardless of the current directory. A relative path does not start with `/` and is read from the current directory; `.` means the current directory, `..` its parent.
2. We convert a relative path by appending it to the current directory and taking into account, in order, every `..` (one level up) and `.` (we stay).
3. (a) `..` leads from `images` to `mars`: `/home/ana/astro/mars/measurements.csv`. It exists.
4. (b) Two `..` lead to `astro`, then down: `/home/ana/astro/jupiter/moons.txt`. It exists.
5. (c) The path starts with `/`, so it is absolute and the current directory does not affect it. The root contains only the directory `home`, so `/astro/mars` does not exist.
6. (d) `.` stays in `images`, two `..` lead to `astro`, then we go into `jupiter` and with the last `..` back up: `/home/ana/astro`. It exists; the path is just a longer way of writing `../..`.
7. (e) The current directory is $5$ levels below the root (`home`, `ana`, `astro`, `mars`, `images`). Five `..` therefore lead to the root `/`. It exists.
8. Answer: (a) `/home/ana/astro/mars/measurements.csv`, (b) `/home/ana/astro/jupiter/moons.txt`, (d) `/home/ana/astro` and (e) `/` exist; (c) `/astro/mars` does not exist, because the path is absolute and is read from the root.

### Task 3

Justify whether this claim is true: “A script saved in `/home/ana/night` always organises the files in `/home/ana/night`.” Then state precisely the two ways of running a script and justify why the second one needs `chmod +x` and `./`.

**Rešitev:**

1. The claim is not true. A script is a text file with commands; the shell executes them one after another, just as if you had typed them yourself, in the current directory from which you run the script.
2. Relative paths and patterns in the script (`raw`, `*.fits`) are therefore read from the current directory, not from the directory in which the script is saved. A counterexample is Example 3: `bash night/organise.sh`, run from `~`, creates `~/raw` and moves nothing in `night`.
3. The claim holds only if the current directory when the script is run is `/home/ana/night` (first `cd ~/night`) or if the script contains only absolute paths.
4. The first way of running it: `bash organise.sh`. The program `bash` reads the script as a plain text file, so permission to execute is not needed.
5. The second way: `./organise.sh`. Here the system itself starts the script, so the file must have permission to execute, which you add once with `chmod +x organise.sh`; without it you get `Permission denied`. The first line `#!/bin/bash` says which program executes it.
6. `./` is needed because the shell looks for commands only in certain system directories, not in the current one. `./organise.sh` is a relative path that says: the file `organise.sh` in the current directory `.`.
7. Conclusion: the way of running a script determines only whether permission to execute is needed; the directory in which the commands are executed is the current directory in both cases.

## Drugače: Na sliki

Picture the tree as a map with a “You are here” sign:

:::risba skica
opis: The tree of the directory /home/ana/astro. It contains the directories jupiter and mars. In jupiter there is the file moons.txt, labelled target. Next to the directory mars there is the label you are here. In mars there is the directory images.
območje: 0; 0 .. 16; 5
napis: 0,5; 4,5 | /home/ana/astro | desno
črta: 0,9; 4,15 -> 0,9; 3,5 -> 1,9; 3,5 | siva
napis: 2; 3,5 | jupiter/ | desno
črta: 2,4; 3,15 -> 2,4; 2,5 -> 3,4; 2,5 | siva
napis: 3,5; 2,5 | moons.txt | desno
črta: 0,9; 4,15 -> 0,9; 1,5 -> 1,9; 1,5 | siva
napis: 2; 1,5 | mars/ | desno
črta: 2,4; 1,15 -> 2,4; 0,5 -> 3,4; 0,5 | siva
napis: 3,5; 0,5 | images/ | desno
puščica: 10,5; 2,5 -> 7,7; 2,5 | | | oranžna
napis: 10,5; 2,5 | target | desno | oranžna
puščica: 7,5; 1,5 -> 4,9; 1,5 | | | modra
napis: 7,5; 1,5 | you are here | desno | modra
:::

A relative path is a description of a route on the map: “go up to `astro` (`..`), then down into `jupiter`, take `moons.txt`”. Written down: `../jupiter/moons.txt`. If the “you are here” sign moves to `images`, the description gets longer by one step up: `../../jupiter/moons.txt`.

An absolute path, on the other hand, is the exact address from the top of the map downwards. It does not need the “you are here” sign, so it is always the same.

## Drugače: Uporaba v stroki

In research work the command line is an everyday tool. Longer numerical simulations run on a computing cluster, which has no screen or mouse: you move around it with `cd` and inspect the results with `ls` and `cat`. A simulation that you run for $50$ values of a parameter writes $50$ files of results. With one pattern, for example `mv result_*.csv results/`, you tidy them all away at once. A physicist works the same way with measurements: in one hour a detector writes several hundred files, which nobody organises with a mouse.

In professional work a script is a record of the procedure. It says how the tables and graphs in a paper or a thesis are produced from the raw data, so a colleague can repeat the procedure and get the same results. The rule from the lesson applies here too: relative paths in a script are read from the directory from which you run it. That is why researchers write in the instructions from which directory the script is to be run, and before a longer computation they check with `pwd` where they are.

## Preveri se

? Which statement about the command line is correct?
- `cd /images` opens the directory `images` in the current directory.
~ A slash at the start means the root. You open a directory in the current directory with `cd images`.
+ `..` means the directory one level above the current one.
- Files deleted with `rm` first go to the recycle bin.
~ With `rm` there is no recycle bin; the file is deleted at once and for good.
- `Measurements.csv` and `measurements.csv` are the same file.
~ On Linux, upper-case and lower-case letters in names are different, so these are two different names.
> `..` is the parent of the current directory; `cd ..` moves you one level up.

? A directory contains $5$ `.fits` files, $4$ `.png` files and $2$ `.txt` files. You run `rm *.png`. How many files does `ls` then print?
- $11$
~ You think this if you believe that `rm` only marks files or puts them in the recycle bin. The `.png` files are deleted.
+ $7$
- $4$
~ You have mixed up what stays and what goes: the four `.png` files are deleted, the others stay.
- $0$
~ The pattern `*.png` matches only files that end with `.png`, not all files.
> The $4$ `.png` files are deleted, $5 + 2 = 7$ files remain.

? A classmate reasons: “I am in `/home/ana/astro/mars`. I get to `/home/ana/astro/jupiter` with `cd jupiter`.” Where is the error?
- The correct command would be `cd /jupiter`.
~ `/jupiter` would look for the directory in the root, where it does not exist.
+ `jupiter` is not in `mars` but next to it; the correct command is `cd ../jupiter`.
- The correct command would be `cd jupiter/..`.
~ This path goes through `mars/jupiter`, which does not exist, so `cd` reports an error; even if it did exist, you would stay in `mars`.
> A relative path is read from the current directory. `jupiter` is a sibling of the directory `mars`, so we first go up with `..`.

? How does running `bash organise.sh` differ from `./organise.sh`?
- The first is faster, the second slower.
~ The speed is the same; they differ in whether you need permission to execute.
- The second executes the commands in the script's directory, the first in the current one.
~ Both execute the commands in the current directory, from which you run the script.
+ The first does not need permission to execute, the second needs `chmod +x`.
> With `bash organise.sh` the program `bash` reads the script. With `./organise.sh` the system starts it itself, so it must have permission to execute.

? Every night an observatory takes $400$ `.fits` images, which have to be moved into the directory `raw`. What is the best solution?
- Every morning you select them with the mouse and drag them.
~ It works, but every day you spend the time again, and it is easy to miss one.
- Every morning you type $400$ `mv` commands by hand, one for each image.
~ The pattern `*.fits` matches all the images in one command.
+ A script with `mkdir -p raw` and `mv *.fits raw/`, which you run every morning in the directory with the images.
> The script saves the commands, the pattern matches all the images, and `-p` prevents an error when `raw` already exists.

:::simboli
\text{entries after the commands} | number of entries in the directory after the commands | \text{entries after the commands} = \text{before} - \text{moved files} + \text{new directories} | – |
\text{before} | number of entries in the directory before the commands | | – |
\text{moved files} | number of files that mv moves elsewhere | | – | e.g. all .fits files
\text{new directories} | number of directories created by mkdir | | – | ls prints them as entries
:::
