---
izvirnik: 92c247c5434c
naslov: Kaj pomeni limita zaporedja
simulacija: zaporedje
moznosti: {"mode": "splosno"}
trajanje: 1:30
avtor: AI
stanje: pregledano
---

## 0:00

The terms of the sequence $a_n = \frac{1}{n}$ decrease towards $0$. The shaded band is the neighbourhood of the number $0$ with radius $\varepsilon = 0.2$. Watch from which term onwards all the dots are in the band.

- set: sequence = inv
- set: ε (band) = 0.2

## 0:14

The purple dots are the terms from $n = 6$ onwards: all of them lie in the band. Only the first five terms are orange: $a_5 = 0.2$ lies exactly on the edge of the band, so it is not in it.

## 0:26

Let's narrow the band to $\varepsilon = 0.1$. There are more orange dots: all the terms are in the band only from $n = 11$ onwards.

- set: ε (band) = 0.1

## 0:38

For $\varepsilon = 0.05$ this boundary is $n = 21$. A narrower band requires a later index, but such an index always exists.

- set: ε (band) = 0.05

## 0:50

The sequence $a_n = \frac{(-1)^n}{n}$ is not monotonic: its terms jump above and below $0$. For $\varepsilon = 0.1$ all of them are in the band from $n = 11$ onwards, so its limit is also $0$.

- set: sequence = alt
- set: ε (band) = 0.1

## 1:04

For $a_n = (-1)^n$ the terms jump between $-1$ and $1$ all the time. A narrow band around any number does not contain all the terms from some index onwards, so this sequence has no limit and the simulation does not draw a band.

- set: sequence = osc

## 1:18

Rule: $L$ is the limit of a sequence if in every neighbourhood $(L - \varepsilon, L + \varepsilon)$ there lie all the terms from some index onwards. A smaller $\varepsilon$ means a later index.
