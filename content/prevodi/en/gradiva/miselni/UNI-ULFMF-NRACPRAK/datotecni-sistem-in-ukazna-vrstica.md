---
izvirnik: 6d5fedb01077
avtor: AI
stanje: osnutek
---
- Directory tree
  - root `/`, home directory `~`
  - `.` current directory, `..` parent
- Current directory
  - `pwd` prints where you are
  - `cd ..` goes one level up
- Absolute and relative path
  - an absolute one starts with `/`, works everywhere
  - relative: `../jupiter/moons.txt` from `mars`
  - careful: `cd /images` looks in the root
- Basic commands
  - `ls`, `mkdir`, `cp`, `mv`, `rm`, `cat`
  - form: command, options, arguments
  - `rm` deletes for good, no recycle bin
- Patterns
  - `*` means any sequence of characters
  - `mv *.fits raw/` moves all the images
- Script
  - first line `#!/bin/bash`
  - `bash organise.sh` or `chmod +x` and `./organise.sh`
  - the commands run in the directory you start from
