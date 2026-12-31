---
izvirnik: 23d8680658f6
avtor: AI
stanje: osnutek
---
- Kernel and system calls
  - kernel mode and user mode
  - the shell is an ordinary program
- Process
  - a program being executed, PCB, PID
  - states: ready, running, waiting
  - mistake: going straight from waiting to running
- Scheduling criteria
  - $t_\mathrm{o} = t_\mathrm{k} - t_\mathrm{p}$
  - $t_\mathrm{w} = t_\mathrm{o} - b$
- Algorithms
  - FCFS: convoy effect
  - SJF is optimal when all arrive together, proof by exchange
  - RR with quantum $q$
- Devices
  - drivers, interrupts, DMA
  - polling wastes the processor
- Files
  - directory tree, absolute path
  - blocks $n_\mathrm{b} = \lceil s/B \rceil$
  - rwx permissions, octal $750$
