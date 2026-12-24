/-
vir: content/lessons/KEM-OS-8/periodni-sistem.md
sha256: 2b64a87ab1d2fca0f5ba9714142aee16eb7c7f91ca451ec9e963e4853d60d4d3
Model: razporeditev elektronov `lupine e` je pravilo lekcije (2, 8, 8, ostali v naslednjo lupino; prvih 20 elementov), `zunanji e` število
valenčnih elektronov. Lega prvih 20 elementov (`perioda`, `skupina`) je vpisana kot podatek iz tabele lekcije (kalij in kalcij: 4. perioda,
1. in 2. skupina); pravila, ki lego povežejo z razporeditvijo, so preverjena za vse te elemente. Nevtralni atom ima toliko elektronov, kolikor
je njegovo vrstno število.
Ni v Leanu: podobnost kemijskih lastnosti, kovine in nekovine, imena skupin, lastnosti iz tabele, zgodovina, število vseh elementov, period in
skupin, atomske mase, elementi z Z > 20 (brom), simulacija.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_OS_8.PeriodniSistem

/-- Razporeditev `e` elektronov po lupinah K, L, M, N: v prvo gresta največ 2, v drugo in tretjo največ 8, ostali v četrto
(velja za prvih 20 elementov). -/
def lupine (e : ℕ) : List ℕ := [min e 2, min (e - 2) 8, min (e - 10) 8, e - 18].filter (0 < ·)

/-- Število zunanjih elektronov: elektroni v zadnji zasedeni lupini. -/
def zunanji (e : ℕ) : ℕ := (lupine e).getLastD 0

/-- Skupina prvih 20 elementov (podatek: lega v periodnem sistemu). -/
def skupina (z : ℕ) : ℕ :=
  [0, 1, 18, 1, 2, 13, 14, 15, 16, 17, 18, 1, 2, 13, 14, 15, 16, 17, 18, 1, 2].getD z 0

/-- Perioda prvih 20 elementov (podatek: vrstica v periodnem sistemu). -/
def perioda (z : ℕ) : ℕ := if z ≤ 2 then 1 else if z ≤ 10 then 2 else if z ≤ 18 then 3 else 4

/-- Pravilo polnjenja: 1. lupina največ 2, 2. in 3. največ 8, ostali v naslednjo; natrij ima 2, 8, 1.
trditev: KEM-OS-8/periodni-sistem#polnjenje
besedilo: »Pri prvih $20$ elementih gresta v 1. lupino največ $2$ elektrona, v 2. največ $8$, v 3. prav tako $8$, ostali v naslednjo lupino. Natrij z $11$ elektroni ima tako razporeditev 2, 8, 1.« -/
theorem polnjenje : (∀ z ∈ Finset.Icc 1 20, (lupine z).sum = z ∧ (lupine z).getD 0 0 ≤ 2 ∧ (lupine z).getD 1 0 ≤ 8 ∧
    (lupine z).getD 2 0 ≤ 8) ∧ lupine 11 = [2, 8, 1] := by decide

example := polnjenje.1 11 (by decide)

/-- Perioda je število lupin; Na (2, 8, 1) je v 3., Li (2, 1) v 2. periodi; prva perioda ima 2 elementa, druga in tretja po 8.
trditev: KEM-OS-8/periodni-sistem#perioda
besedilo: »**4. Perioda pove število lupin.** Številka periode je enaka številu lupin, v katerih so elektroni. Natrij (2, 8, 1) ima tri lupine in je v 3. periodi. Litij (2, 1) ima dve lupini in je v 2. periodi. Prva perioda ima le dva elementa (H, He), ker gresta v 1. lupino samo dva elektrona; druga in tretja imata po osem.« -/
theorem perioda_lupine : (∀ z ∈ Finset.Icc 1 20, perioda z = (lupine z).length) ∧ (lupine 11 = [2, 8, 1] ∧ perioda 11 = 3) ∧
    (lupine 3 = [2, 1] ∧ perioda 3 = 2) ∧ ((Finset.Icc 1 20).filter fun z => perioda z = 1).card = 2 ∧
    ((Finset.Icc 1 20).filter fun z => perioda z = 2).card = 8 ∧ ((Finset.Icc 1 20).filter fun z => perioda z = 3).card = 8 := by
  decide

example := perioda_lupine.1 11 (by decide)

/-- Skupina in valenčni elektroni: v 1. in 2. skupini enako, v 13. do 18. za 10 manj; 17. skupina: 7; helij ima 2.
trditev: KEM-OS-8/periodni-sistem#skupina
besedilo: »V skupinah $1$ in $2$ je njihovo število enako številki skupine. V skupinah od $13$ do $18$ je enako številki skupine, zmanjšani za $10$: v 17. skupini je $17 - 10 = 7$ valenčnih elektronov. Izjema je helij v 18. skupini, ki ima samo $2$ elektrona.« -/
theorem skupina_zunanji : (∀ z ∈ Finset.Icc 1 20, skupina z ≤ 2 → zunanji z = skupina z) ∧
    (∀ z ∈ Finset.Icc 1 20, 13 ≤ skupina z → z ≠ 2 → zunanji z = skupina z - 10) ∧
    (∀ z ∈ Finset.Icc 1 20, skupina z = 17 → zunanji z = 17 - 10 ∧ 17 - 10 = 7) ∧ skupina 2 = 18 ∧ zunanji 2 = 2 := by decide

example := skupina_zunanji.1 12 (by decide) (by decide)
example := skupina_zunanji.2.1 16 (by decide) (by decide) (by decide)
example := skupina_zunanji.2.2.1 17 (by decide) (by decide)

/-- Natrij in kalij imata oba po 1 valenčni elektron.
trditev: KEM-OS-8/periodni-sistem#natrij-kalij
besedilo: »Natrij (2, 8, 1) in kalij (2, 8, 8, 1) imata oba po $1$ valenčni elektron.« -/
theorem natrij_kalij : lupine 11 = [2, 8, 1] ∧ lupine 19 = [2, 8, 8, 1] ∧ zunanji 11 = 1 ∧ zunanji 19 = 1 := by decide

/-- Litij (2, 1) ima en valenčni elektron in je v isti skupini kot natrij.
trditev: KEM-OS-8/periodni-sistem#litij
besedilo: »En valenčni elektron (2, 1). Ker je v isti skupini kot natrij« -/
theorem litij : lupine 3 = [2, 1] ∧ zunanji 3 = 1 ∧ skupina 3 = skupina 11 := by decide

/-- Vodik ima en elektron, torej 1 valenčni elektron kot Li, Na in K.
trditev: KEM-OS-8/periodni-sistem#vodik
besedilo: »Vodik ima en elektron, torej $1$ valenčni elektron kot alkalijske kovine.« -/
theorem vodik : lupine 1 = [1] ∧ zunanji 1 = 1 ∧ skupina 1 = 1 ∧ ∀ z ∈ [3, 11, 19], zunanji z = zunanji 1 := by decide

example := vodik.2.2.2 11 (by decide)

/-- Pravilo iz primera 1: številka periode je število lupin z elektroni.
trditev: KEM-OS-8/periodni-sistem#primer1-perioda
besedilo: »številka periode = število lupin z elektroni« -/
theorem primer1_perioda : ∀ z ∈ Finset.Icc 1 20, perioda z = (lupine z).length := perioda_lupine.1

example := primer1_perioda 12 (by decide)

/-- Pravilo iz primera 1: v 1. in 2. skupini je številka skupine število valenčnih elektronov.
trditev: KEM-OS-8/periodni-sistem#primer1-skupina
besedilo: »številka skupine = število valenčnih elektronov (skupini 1 in 2)« -/
theorem primer1_skupina : ∀ z ∈ Finset.Icc 1 20, skupina z = 1 ∨ skupina z = 2 → skupina z = zunanji z := by decide

example := primer1_skupina 12 (by decide) (by decide)

/-- Primer 1: 2, 8, 2 so tri lupine, 3. perioda.
trditev: KEM-OS-8/periodni-sistem#primer1-lupine
besedilo: »Preštejemo lupine: 2, 8 in 2 so **tri lupine**, zato je magnezij v **3. periodi**.« -/
theorem primer1_lupine : lupine 12 = [2, 8, 2] ∧ (lupine 12).length = 3 ∧ perioda 12 = 3 := by decide

/-- Primer 1: zunanja lupina ima 2 elektrona, 2. skupina.
trditev: KEM-OS-8/periodni-sistem#primer1-zunanja
besedilo: »Zunanja lupina ima **2 elektrona**. Pri skupinah 1 in 2 je to kar številka skupine, zato je magnezij v **2. skupini**.« -/
theorem primer1_zunanja : zunanji 12 = 2 ∧ skupina 12 = 2 := by decide

/-- Primer 1: 2 + 8 + 2 = 12.
trditev: KEM-OS-8/periodni-sistem#primer1-vsota
besedilo: »Preverimo: $2 + 8 + 2 = 12$, kar ustreza vrstnemu številu magnezija.« -/
theorem primer1_vsota : 2 + 8 + 2 = 12 ∧ (lupine 12).sum = 12 := by decide

/-- Primer 1, odgovor: element z razporeditvijo 2, 8, 2 je v 3. periodi in 2. skupini; na tem mestu je edini (Z = 12).
trditev: KEM-OS-8/periodni-sistem#primer1
besedilo: »magnezij je v 3. periodi in 2. skupini« -/
theorem primer1 : (perioda 12 = 3 ∧ skupina 12 = 2) ∧ ∀ z ∈ Finset.Icc 1 20, perioda z = 3 ∧ skupina z = 2 ↔ z = 12 := by decide

example := primer1.2 12 (by decide)

/-- Pravilo iz primera 2: valenčnih elektronov je za 10 manj, kot je številka skupine (13 do 18, brez helija).
trditev: KEM-OS-8/periodni-sistem#primer2-pravilo
besedilo: »število valenčnih elektronov = številka skupine $-\ 10$ (skupine 13 do 18)« -/
theorem primer2_pravilo : ∀ z ∈ Finset.Icc 1 20, 13 ≤ skupina z → z ≠ 2 → zunanji z = skupina z - 10 := skupina_zunanji.2.1

example := primer2_pravilo 17 (by decide) (by decide) (by decide)

/-- Pravilo iz primera 2: pri elementih z vsaj tremi lupinami sta notranji lupini polni (2 in 8).
trditev: KEM-OS-8/periodni-sistem#primer2-notranje
besedilo: »notranje lupine so polne: v 1. lupini $2$, v 2. lupini $8$ elektronov« -/
theorem primer2_notranje : ∀ z ∈ Finset.Icc 1 20, 3 ≤ (lupine z).length → (lupine z).take 2 = [2, 8] := by decide

example := primer2_notranje 17 (by decide) (by decide)

/-- Primer 2: elementi 3. periode imajo tri lupine.
trditev: KEM-OS-8/periodni-sistem#primer2-lupine
besedilo: »3. perioda pomeni **tri lupine** z elektroni.« -/
theorem primer2_lupine : ∀ z ∈ Finset.Icc 1 20, perioda z = 3 → (lupine z).length = 3 := by decide

example := primer2_lupine 17 (by decide) (by decide)

/-- Primer 2: 17. skupina pomeni 17 - 10 = 7 valenčnih elektronov; v 3. periodi so v tretji lupini.
trditev: KEM-OS-8/periodni-sistem#primer2-valencni
besedilo: »17. skupina pomeni $17 - 10 = 7$ **valenčnih elektronov**, ki so v tretji, zunanji lupini.« -/
theorem primer2_valencni : 17 - 10 = 7 ∧ ∀ z ∈ Finset.Icc 1 20, skupina z = 17 → perioda z = 3 →
    zunanji z = 7 ∧ (lupine z).getD 2 0 = 7 := by decide

example := primer2_valencni.2 17 (by decide) (by decide) (by decide)

/-- Primer 2: 3. perioda ima v notranjih lupinah 2 in 8 elektronov.
trditev: KEM-OS-8/periodni-sistem#primer2-polni
besedilo: »Notranji lupini sta polni: v prvi sta $2$ elektrona, v drugi $8$.« -/
theorem primer2_polni : ∀ z ∈ Finset.Icc 1 20, perioda z = 3 → (lupine z).getD 0 0 = 2 ∧ (lupine z).getD 1 0 = 8 := by decide

example := primer2_polni 17 (by decide) (by decide)

/-- Primer 2: 2 + 8 + 7 = 17 elektronov.
trditev: KEM-OS-8/periodni-sistem#primer2-skupaj
besedilo: »Skupaj: $2 + 8 + 7 = 17$ elektronov.« -/
theorem primer2_skupaj : 2 + 8 + 7 = 17 ∧ (lupine 17).sum = 2 + 8 + 7 := by decide

/-- Primer 2, preverjanje in odgovor: v 3. periodi in 17. skupini je natanko Z = 17 z razporeditvijo 2, 8, 7.
trditev: KEM-OS-8/periodni-sistem#primer2
besedilo: »klorov atom ima $17$ elektronov, razporejenih 2, 8, 7.« -/
theorem primer2 : (∀ z ∈ Finset.Icc 1 20, perioda z = 3 ∧ skupina z = 17 ↔ z = 17) ∧ lupine 17 = [2, 8, 7] := by decide

example := primer2.1 17 (by decide)

/-- Pravilo iz primera 3: enako število valenčnih elektronov imata (brez helija) natanko elementa iste skupine.
trditev: KEM-OS-8/periodni-sistem#primer3-skupina
besedilo: »elementi z enakim številom valenčnih elektronov (ista skupina)« -/
theorem primer3_skupina : ∀ a ∈ Finset.Icc 1 20, ∀ b ∈ Finset.Icc 1 20, a ≠ 2 → b ≠ 2 → (zunanji a = zunanji b ↔ skupina a = skupina b) := by
  decide

example := primer3_skupina 11 (by decide) 19 (by decide) (by decide) (by decide)

/-- Pravilo iz primera 3: polnjenje po 2, 8, 8 (Z = 18 zapolni tri lupine, 19. in 20. elektron gresta v četrto).
trditev: KEM-OS-8/periodni-sistem#primer3-polnjenje
besedilo: »lupine se polnijo po $2$, $8$, $8$ elektronov (prvih 20 elementov)« -/
theorem primer3_polnjenje : lupine 2 = [2] ∧ lupine 10 = [2, 8] ∧ lupine 18 = [2, 8, 8] ∧ lupine 19 = [2, 8, 8, 1] ∧
    lupine 20 = [2, 8, 8, 2] ∧ ∀ z ∈ Finset.Icc 1 20, (lupine z).sum = z := by decide

example := primer3_polnjenje.2.2.2.2.2 7 (by decide)

/-- Pravilo iz primera 3: perioda in skupina iz razporeditve.
trditev: KEM-OS-8/periodni-sistem#primer3-lega
besedilo: »številka periode = število lupin; številka skupine = število valenčnih elektronov (skupini 1 in 2)« -/
theorem primer3_lega : (∀ z ∈ Finset.Icc 1 20, perioda z = (lupine z).length) ∧
    ∀ z ∈ Finset.Icc 1 20, skupina z ≤ 2 → skupina z = zunanji z := by decide

example := primer3_lega.1 19 (by decide)
example := primer3_lega.2 19 (by decide) (by decide)

/-- Primer 3: natrij ima 1 valenčni elektron in je v 1. skupini.
trditev: KEM-OS-8/periodni-sistem#primer3-natrij
besedilo: »Natrij ima $1$ valenčni elektron (**1. skupina**)« -/
theorem primer3_natrij : zunanji 11 = 1 ∧ skupina 11 = 1 := by decide

/-- Primer 3: kalij z 19 elektroni ima 2, 8, 8, 1 in en zunanji elektron.
trditev: KEM-OS-8/periodni-sistem#primer3-kalij
besedilo: »$\mathrm{K}$: $19$ elektronov, razporeditev 2, 8, 8, 1; **1 zunanji elektron**.« -/
theorem primer3_kalij : lupine 19 = [2, 8, 8, 1] ∧ zunanji 19 = 1 := by decide

/-- Primer 3: magnezij ima 2, 8, 2, zunanja lupina 2 elektrona.
trditev: KEM-OS-8/periodni-sistem#primer3-magnezij
besedilo: »$\mathrm{Mg}$: 2, 8, 2; zunanja lupina ima $2$ elektrona.« -/
theorem primer3_magnezij : lupine 12 = [2, 8, 2] ∧ zunanji 12 = 2 := by decide

/-- Primer 3: klor ima 2, 8, 7, zunanja lupina 7 elektronov.
trditev: KEM-OS-8/periodni-sistem#primer3-klor
besedilo: »$\mathrm{Cl}$: 2, 8, 7; zunanja lupina ima $7$ elektronov.« -/
theorem primer3_klor : lupine 17 = [2, 8, 7] ∧ zunanji 17 = 7 := by decide

/-- Primer 3: med K, Mg in Cl ima 1 valenčni elektron (kot natrij) le kalij; magnezij je v isti periodi kot natrij.
trditev: KEM-OS-8/periodni-sistem#primer3-izbira
besedilo: »ker ima prav tako $1$ valenčni elektron. Magnezij je le sosed v 3. periodi.« -/
theorem primer3_izbira : (∀ z ∈ [19, 12, 17], zunanji z = zunanji 11 ↔ z = 19) ∧ zunanji 11 = 1 ∧ perioda 12 = 3 ∧ perioda 11 = 3 ∧
    12 = 11 + 1 := by decide

example := primer3_izbira.1 19 (by decide)

/-- Primer 3: kalij: 4 lupine, 4. perioda; 1 valenčni elektron, 1. skupina; stoji neposredno pod natrijem.
trditev: KEM-OS-8/periodni-sistem#primer3
besedilo: »Štiri lupine pomenijo **4. periodo**, $1$ valenčni elektron pa **1. skupino**. Kalij stoji v tabeli neposredno pod natrijem« -/
theorem primer3 : (lupine 19).length = 4 ∧ perioda 19 = 4 ∧ zunanji 19 = 1 ∧ skupina 19 = 1 ∧ skupina 19 = skupina 11 ∧
    perioda 19 = perioda 11 + 1 := by decide

/-- Napaka »zamenjava skupine in periode«: magnezij ima 2 zunanja elektrona, a je v 3. periodi (3 lupine) in 2. skupini.
trditev: KEM-OS-8/periodni-sistem#napaka-zamenjava
besedilo: »Popravek: perioda (vrstica) = lupine, skupina (stolpec) = zunanji elektroni.« -/
theorem napaka_zamenjava : (∀ z ∈ Finset.Icc 1 20, perioda z = (lupine z).length) ∧
    (∀ z ∈ Finset.Icc 1 20, z ≠ 2 → skupina z = if zunanji z ≤ 2 then zunanji z else zunanji z + 10) ∧ perioda 12 ≠ 2 := by decide

example := napaka_zamenjava.1 12 (by decide)
example := napaka_zamenjava.2.1 12 (by decide) (by decide)

/-- Napaka »prištejem 10 vedno«: pri 1 ali 2 zunanjih elektronih (brez helija) je skupina 1 ali 2, nikoli 11 ali 12.
trditev: KEM-OS-8/periodni-sistem#napaka-deset
besedilo: »Popravek: pri $1$ ali $2$ zunanjih elektronih je skupina $1$ ali $2$ (izjema je helij).« -/
theorem napaka_deset : ∀ z ∈ Finset.Icc 1 20, z ≠ 2 → zunanji z = 1 ∨ zunanji z = 2 → skupina z = zunanji z ∧ skupina z ≠ zunanji z + 10 := by
  decide

example := napaka_deset 12 (by decide) (by decide) (by decide)

/-- Napaka »sosedje so si podobni«: natrij in magnezij sta soseda v periodi, a imata različno valenčnih elektronov.
trditev: KEM-OS-8/periodni-sistem#napaka-sosedje
besedilo: »Natrij in magnezij sta soseda, a imata različno število valenčnih elektronov.« -/
theorem napaka_sosedje : 12 = 11 + 1 ∧ perioda 11 = perioda 12 ∧ zunanji 11 = 1 ∧ zunanji 12 = 2 ∧ zunanji 11 ≠ zunanji 12 := by decide

/-- Povzetek: skupina in število valenčnih elektronov.
trditev: KEM-OS-8/periodni-sistem#povzetek-skupina
besedilo: »Za 1. in 2. skupino je to številka skupine, za skupine 13 do 18 številka skupine minus 10 (izjema helij: 2)« -/
theorem povzetek_skupina : (∀ z ∈ Finset.Icc 1 20, skupina z ≤ 2 → zunanji z = skupina z) ∧
    (∀ z ∈ Finset.Icc 1 20, 13 ≤ skupina z → z ≠ 2 → zunanji z = skupina z - 10) ∧ zunanji 2 = 2 := by decide

example := povzetek_skupina.1 11 (by decide) (by decide)
example := povzetek_skupina.2.1 17 (by decide) (by decide) (by decide)

/-- Zgodba: od litija naprej se en zunanji elektron ponovi vsakih osem kart: 3, 11, 19.
trditev: KEM-OS-8/periodni-sistem#zgodba
besedilo: »karta z enim zunanjim elektronom ponavlja: litij ($3$), natrij ($11$), kalij ($19$). Vsakič je osem kart naprej: $3 + 8 = 11$, $11 + 8 = 19$.« -/
theorem zgodba : (∀ z ∈ Finset.Icc 3 20, zunanji z = 1 ↔ z = 3 ∨ z = 11 ∨ z = 19) ∧ 3 + 8 = 11 ∧ 11 + 8 = 19 := by decide

example := zgodba.1 11 (by decide)

/-- Recept, korak 1: 2 + 8 + 6 = 16.
trditev: KEM-OS-8/periodni-sistem#recept-1
besedilo: »| 1 | Seštej vse elektrone | $2 + 8 + 6 = 16$ (vrstno število je 16) |« -/
theorem recept_1 : 2 + 8 + 6 = 16 ∧ lupine 16 = [2, 8, 6] := by decide

/-- Recept, korak 2: tri lupine, 3. perioda.
trditev: KEM-OS-8/periodni-sistem#recept-2
besedilo: »| 2 | Preštej lupine | 3 lupine, torej 3. perioda |« -/
theorem recept_2 : [2, 8, 6].length = 3 ∧ perioda 16 = 3 := by decide

/-- Recept, korak 3: v zadnji lupini je 6 valenčnih elektronov.
trditev: KEM-OS-8/periodni-sistem#recept-3
besedilo: »| 3 | Zadnja lupina | 6 valenčnih elektronov |« -/
theorem recept_3 : [2, 8, 6].getLastD 0 = 6 ∧ zunanji 16 = 6 := by decide

/-- Recept, korak 4: 10 + 6 = 16. skupina.
trditev: KEM-OS-8/periodni-sistem#recept-4
besedilo: »| 4 | Skupina | $10 + 6 = 16$, torej 16. skupina |« -/
theorem recept_4 : 10 + 6 = 16 ∧ skupina 16 = 10 + zunanji 16 ∧ skupina 16 = 16 := by decide

/-- Obratno: iz lege sledi razporeditev; za prvih 20 elementov lega (perioda, skupina) natanko določa element.
trditev: KEM-OS-8/periodni-sistem#obratno
besedilo: »perioda da število lupin, skupina valenčne elektrone, notranje lupine so polne.« -/
theorem obratno : (∀ z ∈ Finset.Icc 1 20, (lupine z).length = perioda z ∧
    (lupine z).dropLast = [2, 8, 8].take (perioda z - 1)) ∧
    ∀ a ∈ Finset.Icc 1 20, ∀ b ∈ Finset.Icc 1 20, perioda a = perioda b → skupina a = skupina b → a = b := by decide

example := obratno.1 17 (by decide)
example := obratno.2 17 (by decide) 17 (by decide) rfl rfl

/-- Kviz 1: litij je v 1. skupini in ima 1 valenčni elektron kot natrij in kalij.
trditev: KEM-OS-8/periodni-sistem#kviz1-litij
besedilo: »Litij je v 1. skupini nad natrijem in ima $1$ valenčni elektron, tako kot natrij in kalij.« -/
theorem kviz1_litij : skupina 3 = 1 ∧ zunanji 3 = 1 ∧ zunanji 11 = 1 ∧ zunanji 19 = 1 ∧ perioda 11 = perioda 3 + 1 := by decide

/-- Kviz 1: Li, Na, K imajo 1 valenčni elektron (1. skupina), Mg 2 (2. skupina).
trditev: KEM-OS-8/periodni-sistem#kviz1
besedilo: »Litij, natrij in kalij imajo po $1$ valenčni elektron (1. skupina). Magnezij ima $2$ (2. skupina), čeprav je natrijev sosed.« -/
theorem kviz1 : (∀ z ∈ [3, 11, 19], zunanji z = 1 ∧ skupina z = 1) ∧ zunanji 12 = 2 ∧ skupina 12 = 2 ∧ 12 = 11 + 1 := by decide

example := kviz1.1 3 (by decide)

/-- Kviz 2: enako število lupin imajo elementi iste periode.
trditev: KEM-OS-8/periodni-sistem#kviz2-vrstica
besedilo: »Enako število lupin imajo elementi v isti vrstici (periodi), ne v istem stolpcu.« -/
theorem kviz2_vrstica : (∀ a ∈ Finset.Icc 1 20, ∀ b ∈ Finset.Icc 1 20, (lupine a).length = (lupine b).length ↔ perioda a = perioda b) ∧
    (lupine 19).length ≠ (lupine 11).length := by decide

example := kviz2_vrstica.1 11 (by decide) 12 (by decide)

/-- Kviz 2: navzdol po stolpcu (brez helija) valenčnih elektronov ostane enako, doda se ena lupina.
trditev: KEM-OS-8/periodni-sistem#kviz2-navzdol
besedilo: »Navzdol po stolpcu se število valenčnih elektronov ne spremeni; doda se ena lupina.« -/
theorem kviz2_navzdol : ∀ a ∈ Finset.Icc 1 20, ∀ b ∈ Finset.Icc 1 20, a ≠ 2 → skupina a = skupina b → perioda b = perioda a + 1 →
    zunanji b = zunanji a ∧ (lupine b).length = (lupine a).length + 1 := by decide

example := kviz2_navzdol 11 (by decide) 19 (by decide) (by decide) (by decide) (by decide)

/-- Kviz 2: pod natrijem je ista skupina in naslednja perioda (Z = 19, edini tak).
trditev: KEM-OS-8/periodni-sistem#kviz2
besedilo: »Pod natrijem pomeni isto skupino in naslednjo periodo.« -/
theorem kviz2 : ∀ z ∈ Finset.Icc 1 20, skupina z = skupina 11 ∧ perioda z = perioda 11 + 1 ↔ z = 19 := by decide

example := kviz2 19 (by decide)

/-- Kviz 3: 2, 8, 8, 2 so štiri lupine.
trditev: KEM-OS-8/periodni-sistem#kviz3-lupine
besedilo: »Štiri števila v razporeditvi so res štiri lupine.« -/
theorem kviz3_lupine : lupine 20 = [2, 8, 8, 2] ∧ (lupine 20).length = 4 := by decide

/-- Kviz 3: perioda je število lupin, zato 4. perioda.
trditev: KEM-OS-8/periodni-sistem#kviz3-perioda
besedilo: »Perioda je enaka številu lupin, zato 4. perioda drži.« -/
theorem kviz3_perioda : (∀ z ∈ Finset.Icc 1 20, perioda z = (lupine z).length) ∧ perioda 20 = 4 := by decide

example := kviz3_perioda.1 20 (by decide)

/-- Kviz 3: pri 1 ali 2 valenčnih elektronih je skupina enaka njihovemu številu (brez helija); kalcij: 4. perioda, 2. skupina.
trditev: KEM-OS-8/periodni-sistem#kviz3
besedilo: »Pri $1$ ali $2$ valenčnih elektronih je številka skupine enaka njihovemu številu (izjema je helij). Desetico prištejemo le pri skupinah od $13$ do $18$. Atom je kalcij v 4. periodi in 2. skupini.« -/
theorem kviz3 : (∀ z ∈ Finset.Icc 1 20, z ≠ 2 → zunanji z = 1 ∨ zunanji z = 2 → skupina z = zunanji z) ∧
    (∀ z ∈ Finset.Icc 1 20, 13 ≤ skupina z → z ≠ 2 → skupina z = zunanji z + 10) ∧ perioda 20 = 4 ∧ skupina 20 = 2 := by decide

example := kviz3.1 20 (by decide) (by decide) (by decide)
example := kviz3.2.1 17 (by decide) (by decide) (by decide)

/-- Kviz 4, napačni odgovor 17: vsota 3 + 14; perioda je število lupin.
trditev: KEM-OS-8/periodni-sistem#kviz4-vsota
besedilo: »Seštel si periodo in skupino. Perioda pove lupine, ne elektronov.« -/
theorem kviz4_vsota : perioda 14 + skupina 14 = 17 ∧ perioda 14 = (lupine 14).length ∧ (lupine 14).sum ≠ 17 := by decide

/-- Kviz 4, napačni odgovor 4: samo valenčni elektroni; v notranjih lupinah jih je še 2 + 8.
trditev: KEM-OS-8/periodni-sistem#kviz4-valencni
besedilo: »To so samo valenčni elektroni. Prišteti moraš še elektrone v obeh notranjih lupinah.« -/
theorem kviz4_valencni : zunanji 14 = 4 ∧ (lupine 14).sum = 2 + 8 + 4 ∧ 2 + 8 + 4 ≠ 4 := by decide

/-- Kviz 4, napačni odgovor 24: 2 + 8 + 14, brez odštete desetice.
trditev: KEM-OS-8/periodni-sistem#kviz4-deset
besedilo: »Številko skupine si vzel za število zunanjih elektronov. V skupinah od 13 do 18 najprej odštej $10$.« -/
theorem kviz4_deset : 2 + 8 + 14 = 24 ∧ zunanji 14 = 14 - 10 ∧ ∀ z ∈ Finset.Icc 1 20, 13 ≤ skupina z → z ≠ 2 → zunanji z = skupina z - 10 := by
  decide

example := kviz4_deset.2.2 14 (by decide) (by decide) (by decide)

/-- Kviz 4: v 3. periodi in 14. skupini je element z 2 + 8 + 4 = 14 elektroni.
trditev: KEM-OS-8/periodni-sistem#kviz4
besedilo: »Lupine: $2$, $8$ in $14 - 10 = 4$, skupaj $2 + 8 + 4 = 14$ (silicij).« -/
theorem kviz4 : 14 - 10 = 4 ∧ 2 + 8 + 4 = 14 ∧ ∀ z ∈ Finset.Icc 1 20, perioda z = 3 ∧ skupina z = 14 ↔ z = 14 ∧ lupine z = [2, 8, 4] := by
  decide

example := kviz4.2.2 14 (by decide)

/-- Kviz 5: helij in vodik imata oba eno lupino (1. perioda); helijeva je z 2 elektronoma polna, vodikova ne.
trditev: KEM-OS-8/periodni-sistem#kviz5-lupina
besedilo: »Oba sta v 1. periodi in imata le eno lupino. Razlika je v zapolnjenosti lupine.« -/
theorem kviz5_lupina : perioda 1 = 1 ∧ perioda 2 = 1 ∧ (lupine 1).length = 1 ∧ (lupine 2).length = 1 ∧ zunanji 2 = 2 ∧ zunanji 1 < 2 := by
  decide

/-- Kviz 5: helijeva edina lupina ima 2 elektrona, kar je največ za 1. lupino.
trditev: KEM-OS-8/periodni-sistem#kviz5
besedilo: »Helijeva edina lupina je z $2$ elektronoma zapolnjena« -/
theorem kviz5 : lupine 2 = [2] ∧ ∀ z ∈ Finset.Icc 1 20, (lupine z).getD 0 0 ≤ 2 := by decide

example := kviz5.2 2 (by decide)

end Evklid.Lekcije.KEM_OS_8.PeriodniSistem
