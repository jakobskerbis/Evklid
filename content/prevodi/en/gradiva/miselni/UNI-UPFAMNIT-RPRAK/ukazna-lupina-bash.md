---
izvirnik: db510413083e
avtor: AI
stanje: osnutek
---
- The shell parses the line
  - words, expansions, redirections, execution
  - the asterisk is expanded by the shell, not the command
  - single quotes stop expansions
- Permissions
  - owner, group, others
  - octal $r = 4$, $w = 2$, $x = 1$
  - `x` on a directory means entry
- Umask
  - takes bits away from 666 or 777
  - `umask 022` gives 644 and 755
- Descriptors
  - 0 stdin, 1 stdout, 2 stderr
  - `>` empties, `>>` appends
  - `> f 2>&1` from left to right
- Pipes and filters
  - the two processes run at the same time
  - `grep`, `cut`, `sort`, `uniq -c`, `wc`
  - `uniq` needs sorted input
- Exit status
  - 0 means success
  - `&&` and `||`
  - a pipeline returns the status of the last command
