/-
vir: content/lessons/KEM-OS-8/kovalentna-vez.md
sha256: 69076325d96bedabf0e3ba28b3cf129d74f6202150c8379846578fa17843e25b
Model: atom v molekuli ima `z` zunanjih elektronov, `b` veznih parov (vsaka črtica je en par, dvojna vez šteje 2, trojna 3) in `l` neveznih
parov. V vsak vezni par prispeva en svoj elektron, v nevezni par dva: `z = b + 2 l`. Ob atomu preštejemo oba elektrona vsakega para:
`2 b + 2 l`. `Poln c z b l` pomeni, da jih je natanko `c` (8, pri vodiku 2). Iz tega sledi `b = 8 - z` (dokazano; velja za 4 ≤ z ≤ 8, kar
so nekovine lekcije). Vezi med atomoma štejemo z naravnimi števili, vsota ob atomu je njegov `b`.
Ni v Leanu: da nekovini elektrone delita in da polna lupina pomeni obstojnost (izkustvo), privlak jeder, oblika molekul, tališče in vrelišče,
risbe, simulaciji, zgodbe; Lewisove risbe so zajete le s štetjem parov.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_OS_8.KovalentnaVez

/-- Atom z `z` zunanjimi elektroni, `b` veznimi in `l` neveznimi pari ima ob sebi natanko `c` elektronov. -/
def Poln (c z b l : ℕ) : Prop := z = b + 2 * l ∧ 2 * b + 2 * l = c

/-- Oddaja elektrona med atomoma klora (7 zunanjih): prejemnik jih ima 8, dajalec 6 in je od osmih dlje kot prej.
trditev: KEM-OS-8/kovalentna-vez#oddaja
besedilo: »Če atom A odda en elektron atomu B, ima B osem zunanjih elektronov, A pa le še šest. A je zdaj od polne lupine dlje kot prej.« -/
theorem oddaja (a b a' b' : ℕ) (ha : a = 7) (hb : b = 7) (h1 : a' + 1 = a) (h2 : b' = b + 1) :
    b' = 8 ∧ a' = 6 ∧ 8 - a < 8 - a' := by omega

example := oddaja 7 7 6 8 rfl rfl rfl rfl

/-- Klor v Cl₂: šest svojih drugih elektronov in oba iz skupnega para je 8.
trditev: KEM-OS-8/kovalentna-vez#klor-osem
besedilo: »Vsak atom zdaj šteje svojih šest drugih zunanjih elektronov in oba elektrona skupnega para: $6 + 2 = 8$« -/
theorem klor_osem (b l : ℕ) (h : Poln 8 7 b l) : b = 1 ∧ 2 * l = 6 ∧ 2 * l + 2 * b = 6 + 2 ∧ 6 + 2 = 8 := by
  unfold Poln at h; omega

example := klor_osem 1 3 (by unfold Poln; decide)

/-- Vodik: z enim elektronom ima natanko en skupni par in šteje 2 elektrona (nevezne pare ima 0).
trditev: KEM-OS-8/kovalentna-vez#vodik-par
besedilo: »En skupni par. Vsak atom šteje $2$ elektrona« -/
theorem vodik_par (b l : ℕ) : Poln 2 1 b l ↔ b = 1 ∧ l = 0 := by unfold Poln; omega

/-- Klor: en vezni in trije nevezni pari, 1 · 2 + 3 · 2 = 8.
trditev: KEM-OS-8/kovalentna-vez#klor-pari
besedilo: »Vsak atom klora ima eno črtico (en vezni par) in tri nevezne pare. Preštej elektrone ob enem atomu: $1 \cdot 2 + 3 \cdot 2 = 8$.« -/
theorem klor_pari (b l : ℕ) : (Poln 8 7 b l ↔ b = 1 ∧ l = 3) ∧ 1 * 2 + 3 * 2 = 8 := ⟨by unfold Poln; omega, rfl⟩

/-- Število vezi je število elektronov, ki manjkajo do osmih (pri vodiku do dveh); velja za 4 ≤ z ≤ 8, ko je preostalih sodo.
trditev: KEM-OS-8/kovalentna-vez#stevilo-vezi
besedilo: »Atom tvori toliko vezi, kolikor elektronov mu manjka do osmih (vodiku do dveh)« -/
theorem stevilo_vezi (z b l : ℕ) : (Poln 8 z b l ↔ b + z = 8 ∧ l + 4 = z) ∧ (Poln 2 1 b l → b + 1 = 2) := by
  unfold Poln; omega

example := (stevilo_vezi 7 1 0).2 (by unfold Poln; decide)

/-- Obrazec v = 8 - z.
besedilo-kratko: ves obrazec v svoji vrstici
trditev: KEM-OS-8/kovalentna-vez#obrazec
besedilo: »$$v = 8 - z$$« -/
theorem obrazec (z b l : ℕ) (h : Poln 8 z b l) : (b : ℤ) = 8 - z := by unfold Poln at h; omega

example := obrazec 6 2 2 (by unfold Poln; decide)

/-- Za vodik: v = 2 - z = 1.
trditev: KEM-OS-8/kovalentna-vez#obrazec-vodik
besedilo: »Za vodik velja $v = 2 - z$« -/
theorem obrazec_vodik (z b l : ℕ) (h : Poln 2 z b l) (hz : z = 1) : (b : ℤ) = 2 - z ∧ b = 1 := by unfold Poln at h; omega

example := obrazec_vodik 1 1 0 (by unfold Poln; decide) rfl

/-- Vrstica O: z = 6 da 2 vezi, kar ustreza natanko dvema enojnima vezema (H₂O) oziroma eni dvojni (O₂).
besedilo-kratko: vrstica tabele
trditev: KEM-OS-8/kovalentna-vez#tabela-o
besedilo: »| O | 6 | 2 | $\mathrm{H_2O}$, $\mathrm{O_2}$ |« -/
theorem tabela_o (b l : ℕ) (h : Poln 8 6 b l) : b = 2 ∧ (∀ n, n * 1 = b ↔ n = 2) := by
  unfold Poln at h; exact ⟨by omega, fun n => by omega⟩

example := tabela_o 2 2 (by unfold Poln; decide)

/-- Kisik z enojno vezjo bi štel 5 + 2 = 7 elektronov; pri dvojni ima dva nevezna para in 4 + 4 = 8.
trditev: KEM-OS-8/kovalentna-vez#kisik-dvojna
besedilo: »Pri enojni vezi vsak kisik prispeva en elektron v par, pet jih obdrži. Šteje $5 + 2 = 7$ elektronov, en manjka. Zato si delita še en par: dvojna vez. Vsak kisik ima tedaj dva nevezna para in dva vezna: $4 + 4 = 8$.« -/
theorem kisik_dvojna : 6 - 1 = 5 ∧ 5 + 2 = 7 ∧ (∀ l, ¬ Poln 8 6 1 l) ∧ (∀ b l, Poln 8 6 b l ↔ b = 2 ∧ l = 2) ∧
    2 * 2 + 2 * 2 = 4 + 4 ∧ 4 + 4 = 8 := by
  refine ⟨rfl, rfl, fun l => ?_, fun b l => ?_, rfl, rfl⟩ <;> unfold Poln <;> omega

/-- Primer 1, pravili za število vezi.
trditev: KEM-OS-8/kovalentna-vez#primer1-pravilo
besedilo: »$v = 8 - z$, za vodik $v = 2 - z$« -/
theorem primer1_pravilo (z b l : ℕ) : (Poln 8 z b l → (b : ℤ) = 8 - z) ∧ (Poln 2 1 b l → (b : ℤ) = 2 - 1) := by
  unfold Poln; omega

example := (primer1_pravilo 6 2 2).1 (by unfold Poln; decide)
example := (primer1_pravilo 6 1 0).2 (by unfold Poln; decide)

/-- Primer 1: kisik 8 - 6 = 2 vezi, vodik 2 - 1 = 1; kisik sprejme natanko dva soseda z enojno vezjo.
trditev: KEM-OS-8/kovalentna-vez#primer1-vezi
besedilo: »Kisik tvori $v = 8 - 6 = 2$ vezi, vsak vodik $v = 2 - 1 = 1$ vez. Kisik je zato v sredini, vodika sta ob njem.« -/
theorem primer1_vezi (b l b' l' : ℕ) (hO : Poln 8 6 b l) (hH : Poln 2 1 b' l') : b = 8 - 6 ∧ b = 2 ∧ b' = 2 - 1 ∧ b' = 1 ∧
    ∀ n, n * b' = b ↔ n = 2 := by
  unfold Poln at *
  have h1 : b = 2 := by omega
  have h2 : b' = 1 := by omega
  subst h1 h2
  refine ⟨rfl, rfl, rfl, rfl, fun n => by omega⟩

example := primer1_vezi 2 2 1 0 (by unfold Poln; decide) (by unfold Poln; decide)

/-- Primer 1: od šestih elektronov kisiku ostanejo štirje, dva nevezna para.
trditev: KEM-OS-8/kovalentna-vez#primer1-nevezni
besedilo: »Za vezi kisik porabi dva od šestih elektronov. Ostanejo mu štirje, to sta dva nevezna para.« -/
theorem primer1_nevezni (b l : ℕ) (h : Poln 8 6 b l) : b = 2 ∧ 6 - b = 4 ∧ 2 * l = 4 ∧ l = 2 := by unfold Poln at h; omega

example := primer1_nevezni 2 2 (by unfold Poln; decide)

/-- Primer 1: 2 · 2 + 2 · 2 = 8, vodik šteje 2 elektrona.
trditev: KEM-OS-8/kovalentna-vez#primer1-preverjanje
besedilo: »Preverimo kisik (dva vezna in dva nevezna para): $2 \cdot 2 + 2 \cdot 2 = 8$. Vsak vodik ima en vezni par, torej $2$ elektrona.« -/
theorem primer1_preverjanje : 2 * 2 + 2 * 2 = 8 ∧ Poln 8 6 2 2 ∧ Poln 2 1 1 0 ∧ 2 * 1 + 2 * 0 = 2 := by unfold Poln; decide

/-- Primer 1, odgovor: v H₂O imajo kisik (dve enojni vezi, dva nevezna para) in oba vodika polno lupino; druge možnosti ni.
trditev: KEM-OS-8/kovalentna-vez#primer1
besedilo: »Odgovor: kisik je z enojnima vezema povezan z dvema vodikoma in ima še dva nevezna para; vsi atomi imajo polno zunanjo lupino.« -/
theorem primer1 (r₁ r₂ l l₁ l₂ : ℕ) : Poln 8 6 (r₁ + r₂) l ∧ Poln 2 1 r₁ l₁ ∧ Poln 2 1 r₂ l₂ ↔
    r₁ = 1 ∧ r₂ = 1 ∧ l = 2 ∧ l₁ = 0 ∧ l₂ = 0 := by unfold Poln; omega

/-- Primer 2: elektroni, ki ne gredo v vez, so v neveznih parih; v = 8 - z.
trditev: KEM-OS-8/kovalentna-vez#primer2-pravilo
besedilo: »$v = 8 - z$; elektroni, ki ne gredo v vez, tvorijo nevezne pare« -/
theorem primer2_pravilo (z b l : ℕ) (h : Poln 8 z b l) : (b : ℤ) = 8 - z ∧ z - b = 2 * l := by unfold Poln at h; omega

example := primer2_pravilo 5 3 1 (by unfold Poln; decide)

/-- Primer 2: dušik tvori 8 - 5 = 3 vezi, zato so v formuli trije vodiki.
trditev: KEM-OS-8/kovalentna-vez#primer2-vezi
besedilo: »Dušik tvori $v = 8 - 5 = 3$ vezi. Vsaka gre do enega vodika, kar se ujema s tremi vodiki v formuli.« -/
theorem primer2_vezi (b l n : ℕ) (h : Poln 8 5 b l) : b = 8 - 5 ∧ b = 3 ∧ (n * 1 = b ↔ n = 3) := by unfold Poln at h; omega

example := primer2_vezi 3 1 3 (by unfold Poln; decide)

/-- Primer 2: ostaneta 5 - 3 = 2 elektrona, en nevezni par.
trditev: KEM-OS-8/kovalentna-vez#primer2-nevezni
besedilo: »Za tri vezi dušik porabi tri elektrone. Ostaneta $5 - 3 = 2$ elektrona, to je en nevezni par.« -/
theorem primer2_nevezni (b l : ℕ) (h : Poln 8 5 b l) : b = 3 ∧ 5 - b = 5 - 3 ∧ 5 - 3 = 2 ∧ l = 1 := by unfold Poln at h; omega

example := primer2_nevezni 3 1 (by unfold Poln; decide)

/-- Primer 2: dušik šteje 3 · 2 + 1 · 2 = 8 elektronov.
trditev: KEM-OS-8/kovalentna-vez#primer2-preverjanje
besedilo: »Preverimo dušik: $3 \cdot 2 + 1 \cdot 2 = 8$.« -/
theorem primer2_preverjanje : 3 * 2 + 1 * 2 = 8 ∧ Poln 8 5 3 1 := by unfold Poln; decide

/-- Primer 2, odgovor: v NH₃ so vse tri vezi enojne, dušik ima en nevezni par.
trditev: KEM-OS-8/kovalentna-vez#primer2
besedilo: »Odgovor: dušik ima tri vezne pare (tri enojne vezi) in en nevezni par.« -/
theorem primer2 (r₁ r₂ r₃ l l₁ l₂ l₃ : ℕ) :
    Poln 8 5 (r₁ + r₂ + r₃) l ∧ Poln 2 1 r₁ l₁ ∧ Poln 2 1 r₂ l₂ ∧ Poln 2 1 r₃ l₃ ↔
      r₁ = 1 ∧ r₂ = 1 ∧ r₃ = 1 ∧ l = 1 ∧ l₁ = 0 ∧ l₂ = 0 ∧ l₃ = 0 := by unfold Poln; omega

/-- Primer 3, pravilo: v vsoto `v = 8 - z` šteje enojna vez 1, dvojna 2.
trditev: KEM-OS-8/kovalentna-vez#primer3-pravilo
besedilo: »$v = 8 - z$; vsaka črtica je en skupni par, dvojna vez šteje kot dve vezi« -/
theorem primer3_pravilo (z e d l : ℕ) (h : Poln 8 z (e * 1 + d * 2) l) : ((e + 2 * d : ℕ) : ℤ) = 8 - z := by
  unfold Poln at h; omega

example := primer3_pravilo 4 0 2 0 (by unfold Poln; decide)

/-- Primer 3: ogljik 8 - 4 = 4 vezi, kisik 8 - 6 = 2.
trditev: KEM-OS-8/kovalentna-vez#primer3-vezi
besedilo: »Ogljik tvori $v = 8 - 4 = 4$ vezi, vsak kisik $v = 8 - 6 = 2$ vezi.« -/
theorem primer3_vezi (b l b' l' : ℕ) (hC : Poln 8 4 b l) (hO : Poln 8 6 b' l') :
    b = 8 - 4 ∧ b = 4 ∧ b' = 8 - 6 ∧ b' = 2 := by unfold Poln at *; omega

example := primer3_vezi 4 0 2 2 (by unfold Poln; decide) (by unfold Poln; decide)

/-- Primer 3: ogljik s štirimi vezmi do dveh kisikov (vsak ima 2 vezi) mora z vsakim deliti dva para.
trditev: KEM-OS-8/kovalentna-vez#primer3-dvojni
besedilo: »Ogljik ima le dva soseda. Da bi imel štiri vezi, mora z vsakim kisikom deliti dva para. Tako ima tudi vsak kisik svoji dve vezi.« -/
theorem primer3_dvojni (r₁ r₂ l l₁ l₂ : ℕ) (hC : Poln 8 4 (r₁ + r₂) l) (h1 : Poln 8 6 r₁ l₁) (h2 : Poln 8 6 r₂ l₂) :
    r₁ + r₂ = 4 ∧ r₁ = 2 ∧ r₂ = 2 ∧ l₁ = 2 ∧ l₂ = 2 := by unfold Poln at *; omega

example := primer3_dvojni 2 2 0 2 2 (by unfold Poln; decide) (by unfold Poln; decide) (by unfold Poln; decide)

/-- Primer 3: kisiku po dvojni vezi ostanejo štirje elektroni, dva nevezna para.
trditev: KEM-OS-8/kovalentna-vez#primer3-nevezni
besedilo: »Vsak kisik za dvojno vez porabi dva elektrona. Ostanejo mu štirje, torej dva nevezna para.« -/
theorem primer3_nevezni (l : ℕ) (h : Poln 8 6 2 l) : 6 - 2 = 4 ∧ 2 * l = 4 ∧ l = 2 := by unfold Poln at h; omega

example := primer3_nevezni 2 (by unfold Poln; decide)

/-- Primer 3: ogljik 2 · 4 = 8, kisik 4 + 2 · 2 = 8.
trditev: KEM-OS-8/kovalentna-vez#primer3-preverjanje
besedilo: »Preverimo ogljik: $2 \cdot 4 = 8$. Preverimo kisik: $4 + 2 \cdot 2 = 8$.« -/
theorem primer3_preverjanje : 2 * 4 = 8 ∧ 4 + 2 * 2 = 8 ∧ Poln 8 4 4 0 ∧ Poln 8 6 2 2 := by unfold Poln; decide

/-- Primer 3, odgovor: CO₂ ima dve dvojni vezi, ogljik nima neveznih parov, kisika po dva (edina možnost).
trditev: KEM-OS-8/kovalentna-vez#primer3
besedilo: »Odgovor: v molekuli $\mathrm{CO_2}$ sta dve dvojni vezi; ogljik nima neveznih parov, vsak kisik ima dva.« -/
theorem primer3 (r₁ r₂ l l₁ l₂ : ℕ) : Poln 8 4 (r₁ + r₂) l ∧ Poln 8 6 r₁ l₁ ∧ Poln 8 6 r₂ l₂ ↔
    r₁ = 2 ∧ r₂ = 2 ∧ l = 0 ∧ l₁ = 2 ∧ l₂ = 2 := by unfold Poln; omega

/-- Primer 4, pravilo: atom z edinim sosedom ima z njim vseh `8 - z` vezi, zato je pri dveh enakih atomih red vezi `8 - z`.
trditev: KEM-OS-8/kovalentna-vez#primer4-pravilo
besedilo: »$v = 8 - z$; vse vezi gredo do edinega soseda« -/
theorem primer4_pravilo (z r l₁ l₂ : ℕ) (h1 : Poln 8 z r l₁) (h2 : Poln 8 z r l₂) : (r : ℤ) = 8 - z ∧ l₁ = l₂ := by
  unfold Poln at *; omega

example := primer4_pravilo 5 3 1 1 (by unfold Poln; decide) (by unfold Poln; decide)

/-- Primer 4: vsak dušik tvori 8 - 5 = 3 vezi.
trditev: KEM-OS-8/kovalentna-vez#primer4-vezi
besedilo: »Vsak atom dušika tvori $v = 8 - 5 = 3$ vezi.« -/
theorem primer4_vezi (b l : ℕ) (h : Poln 8 5 b l) : b = 8 - 5 ∧ b = 3 := by unfold Poln at h; omega

example := primer4_vezi 3 1 (by unfold Poln; decide)

/-- Primer 4: v N₂ si atoma delita tri pare, vsakemu ostane en nevezni par; 4 pari, 8 elektronov.
trditev: KEM-OS-8/kovalentna-vez#primer4
besedilo: »Trojna vez: atoma si delita tri pare. Vsakemu atomu ostaneta $5 - 3 = 2$ elektrona, to je en nevezni par. Formula: ${:}\mathrm{N}{\equiv}\mathrm{N}{:}$ (vsako dvopičje je en nevezni par). Preverba: trije vezni in en nevezni par so $4$ pari, $3 \cdot 2 + 1 \cdot 2 = 8$ elektronov.« -/
theorem primer4 (r l₁ l₂ : ℕ) : (Poln 8 5 r l₁ ∧ Poln 8 5 r l₂ ↔ r = 3 ∧ l₁ = 1 ∧ l₂ = 1) ∧ 5 - 3 = 2 ∧ 3 + 1 = 4 ∧
    3 * 2 + 1 * 2 = 8 := ⟨by unfold Poln; omega, rfl, rfl, rfl⟩

/-- Napaka »vezni par šteje enemu«: tako bi imel kisik v vodi le 2 + 4 = 6 elektronov; če šteje oba iz vsakega para, jih ima 8.
trditev: KEM-OS-8/kovalentna-vez#napaka-sest
besedilo: »**Vezni par šteje samo enemu atomu.** Učenec misli, da ima kisik v vodi le $6$ elektronov, ker je »dva dal stran«. Skupni par pripada obema atomoma. Pravilno: vsak atom šteje oba elektrona vsakega svojega veznega para.« -/
theorem napaka_sest (b l : ℕ) (h : Poln 8 6 b l) : b + 2 * l = 6 ∧ 2 * b + 2 * l = 8 := by unfold Poln at h; omega

example := napaka_sest 2 2 (by unfold Poln; decide)

/-- Napaka »pozabljeni nevezni pari«: samo z dvema črticama ima kisik 4 elektrone, manjkajo 4 (dva para).
trditev: KEM-OS-8/kovalentna-vez#napaka-nevezni
besedilo: »**Pozabljeni nevezni pari.** Narisan je le $\mathrm{H{-}O{-}H}$ brez pik, kisik pa ima tako na risbi le $4$ elektrone. Pravilno: na koncu preštej elektrone ob vsakem atomu; manjkajoče dopiši kot nevezne pare.« -/
theorem napaka_nevezni (l : ℕ) : 2 * 2 + 2 * 0 = 4 ∧ ¬ Poln 8 6 2 0 ∧ (Poln 8 6 2 l ↔ l = 2) := by unfold Poln; omega

/-- Napaka »vodik z dvema vezema«: vodik (z = 1, dva elektrona) ima natanko eno vez in nobenega neveznega para.
trditev: KEM-OS-8/kovalentna-vez#napaka-vodik
besedilo: »Vodik ima samo lupino K, ki je polna z $2$ elektronoma. Pravilno: vodik ima vedno natanko eno vez in nobenega neveznega para« -/
theorem napaka_vodik (b l : ℕ) : (Poln 2 1 b l ↔ b = 1 ∧ l = 0) ∧ ¬ Poln 2 1 2 l ∧ ¬ Poln 8 1 b l := by unfold Poln; omega

/-- Napaka »indeks 2 pomeni dvojno vez«: vez v N₂ je trojna, v H₂ enojna, čeprav imata obe molekuli indeks 2.
trditev: KEM-OS-8/kovalentna-vez#napaka-indeks
besedilo: »vrsto vezi določi $v = 8 - z$; v $\mathrm{N_2}$ je vez trojna, v $\mathrm{H_2}$ enojna.« -/
theorem napaka_indeks (r l₁ l₂ : ℕ) : (Poln 8 5 r l₁ ∧ Poln 8 5 r l₂ → (r : ℤ) = 8 - 5 ∧ r = 3) ∧
    (Poln 2 1 r l₁ ∧ Poln 2 1 r l₂ → r = 1) := by unfold Poln; omega

example := (napaka_indeks 3 1 1).1 (by unfold Poln; decide)
example := (napaka_indeks 1 0 0).2 (by unfold Poln; decide)

/-- Povzetek: vezi H 1, Cl 1, O 2, N 3, C 4.
trditev: KEM-OS-8/kovalentna-vez#povzetek-vezi
besedilo: »Število vezi atoma: $v = 8 - z$, kjer je $z$ število zunanjih elektronov (vodik: $v = 2 - 1 = 1$): H in Cl $1$, O $2$, N $3$, C $4$.« -/
theorem povzetek_vezi (z b l : ℕ) : (Poln 8 z b l → (b : ℤ) = 8 - z) ∧ (Poln 2 1 b l → b = 2 - 1 ∧ b = 1) ∧
    (Poln 8 7 b l → b = 1) ∧ (Poln 8 6 b l → b = 2) ∧ (Poln 8 5 b l → b = 3) ∧ (Poln 8 4 b l → b = 4) := by
  unfold Poln; omega

example := (povzetek_vezi 6 2 2).1 (by unfold Poln; decide)
example := (povzetek_vezi 6 1 0).2.1 (by unfold Poln; decide)
example := (povzetek_vezi 6 1 3).2.2.1 (by unfold Poln; decide)
example := (povzetek_vezi 6 2 2).2.2.2.1 (by unfold Poln; decide)
example := (povzetek_vezi 6 3 1).2.2.2.2.1 (by unfold Poln; decide)
example := (povzetek_vezi 6 4 0).2.2.2.2.2 (by unfold Poln; decide)

/-- Povzetek: vezni in nevezni pari so skupaj 4 pari (8 elektronov), pri vodiku 1 par (2 elektrona); več kot 4 pari bi bilo več kot 8.
trditev: KEM-OS-8/kovalentna-vez#povzetek-preverba
besedilo: »Preverba ob vsakem atomu: vezni in nevezni pari so skupaj $4$ pari, to je $8$ elektronov (vodik: $1$ par, $2$ elektrona). C, N, O, F so v 2. periodi: lupina L sprejme največ $8$ elektronov, zato atom nikoli nima več kot $4$ parov.« -/
theorem povzetek_preverba (z b l : ℕ) : (Poln 8 z b l → b + l = 4 ∧ 2 * (b + l) = 8) ∧ (Poln 2 1 b l → b + l = 1 ∧ 2 * (b + l) = 2) ∧
    (2 * b + 2 * l ≤ 8 ↔ b + l ≤ 4) := by unfold Poln; omega

example := (povzetek_preverba 6 2 2).1 (by unfold Poln; decide)
example := (povzetek_preverba 6 1 0).2.1 (by unfold Poln; decide)

/-- Povzetek, N₂: trojna vez, 5 - 3 = 2 elektrona ostaneta (en nevezni par), 4 pari, 8 elektronov.
trditev: KEM-OS-8/kovalentna-vez#povzetek-dusik
besedilo: »$\mathrm{N_2}$: dušik (2. perioda, 15. skupina, $z = 5$) tvori $3$ vezi; edini sosed je drugi dušik, zato so vse tri med njima: trojna vez. Ostaneta mu $5 - 3 = 2$ elektrona, to je $1$ nevezni par: ${:}\mathrm{N}{\equiv}\mathrm{N}{:}$. Ob vsakem atomu: $3 + 1 = 4$ pari, $3 \cdot 2 + 1 \cdot 2 = 8$ elektronov.« -/
theorem povzetek_dusik (r l₁ l₂ : ℕ) (h1 : Poln 8 5 r l₁) (h2 : Poln 8 5 r l₂) : r = 3 ∧ 5 - 3 = 2 ∧ l₁ = 1 ∧ l₂ = 1 ∧
    r + l₁ = 3 + 1 ∧ 3 + 1 = 4 ∧ 3 * 2 + 1 * 2 = 8 := by unfold Poln at *; omega

example := povzetek_dusik 3 1 1 (by unfold Poln; decide) (by unfold Poln; decide)

/-- Zgodba: vsak da en elektron v skupni par; vsak šteje šest svojih in dva na sredi, osem.
trditev: KEM-OS-8/kovalentna-vez#zgodba
besedilo: »Zdaj Klemen šteje svojih šest in še dva na sredi, kar je osem. Klara šteje enako, tudi osem.« -/
theorem zgodba (z : ℕ) (hz : z = 7) : z - 1 = 6 ∧ (z - 1) + (1 + 1) = 8 := by omega

example := zgodba 7 rfl

/-- Metan: C 8 - 4 = 4 vezi, H 2 - 1 = 1.
trditev: KEM-OS-8/kovalentna-vez#metan-vezi
besedilo: »Vezi: C $v = 8 - 4 = 4$, H $v = 2 - 1 = 1$.« -/
theorem metan_vezi (b l b' l' : ℕ) (hC : Poln 8 4 b l) (hH : Poln 2 1 b' l') : b = 8 - 4 ∧ b = 4 ∧ b' = 2 - 1 ∧ b' = 1 := by
  unfold Poln at *; omega

example := metan_vezi 4 0 1 0 (by unfold Poln; decide) (by unfold Poln; decide)

/-- Metan: ogljiku ne ostane noben elektron, neveznih parov ni.
trditev: KEM-OS-8/kovalentna-vez#metan-nevezni
besedilo: »Ogljik za vezi porabi vse štiri elektrone: $4 - 4 = 0$, nevezni pari ne ostanejo.« -/
theorem metan_nevezni (b l : ℕ) (h : Poln 8 4 b l) : b = 4 ∧ 4 - b = 0 ∧ l = 0 := by unfold Poln at h; omega

example := metan_nevezni 4 0 (by unfold Poln; decide)

/-- Metan: ogljik šteje 4 · 2 = 8, vsak vodik 2.
trditev: KEM-OS-8/kovalentna-vez#metan-preverba
besedilo: »Preverba ogljika: $4 \cdot 2 = 8$. Vsak vodik: $2$.« -/
theorem metan_preverba : 4 * 2 = 8 ∧ Poln 8 4 4 0 ∧ Poln 2 1 1 0 ∧ 1 * 2 = 2 := by unfold Poln; decide

/-- Metan: vseh zunanjih elektronov je 4 + 4 · 1 = 8, to so štirje vezni pari.
trditev: KEM-OS-8/kovalentna-vez#metan-vsi
besedilo: »Vseh zunanjih elektronov v molekuli je $4 + 4 \cdot 1 = 8$, to so ravno štirje vezni pari.« -/
theorem metan_vsi : 4 + 4 * 1 = 8 ∧ 8 = 2 * 4 := by decide

/-- Kviz 1: v vodi sta natanko dve enojni vezi (dva skupna para, z vsakim vodikom eden).
trditev: KEM-OS-8/kovalentna-vez#kviz1
besedilo: »V vodi sta dve kovalentni vezi: kisik si z vsakim vodikom deli en elektronski par.« -/
theorem kviz1 (r₁ r₂ l l₁ l₂ : ℕ) (hO : Poln 8 6 (r₁ + r₂) l) (h1 : Poln 2 1 r₁ l₁) (h2 : Poln 2 1 r₂ l₂) :
    r₁ = 1 ∧ r₂ = 1 ∧ r₁ + r₂ = 2 ∧ l₁ = 0 ∧ l₂ = 0 := by unfold Poln at *; omega

example := kviz1 1 1 2 0 0 (by unfold Poln; decide) (by unfold Poln; decide) (by unfold Poln; decide)

/-- Kviz 2: več zunanjih elektronov pomeni manj vezi; dušiku manjkajo trije.
trditev: KEM-OS-8/kovalentna-vez#kviz2-manjka
besedilo: »Več zunanjih elektronov ne pomeni več vezi. Šteje, koliko jih manjka do osmih: dušiku tri.« -/
theorem kviz2_manjka (z b l z' b' l' : ℕ) (h : Poln 8 z b l) (h' : Poln 8 z' b' l') : (z < z' ↔ b' < b) ∧ b + z = 8 ∧
    8 - 5 = 3 := by unfold Poln at *; omega

example := kviz2_manjka 5 3 1 6 2 2 (by unfold Poln; decide) (by unfold Poln; decide)

/-- Kviz 2: število atomov ne določa vezi: dva atoma z različnim z imata različno število vezi, `v = 8 - z`.
trditev: KEM-OS-8/kovalentna-vez#kviz2-indeks
besedilo: »Indeks pove število atomov, ne vrste vezi. Vez določi $v = 8 - z$.« -/
theorem kviz2_indeks (z b l z' b' l' : ℕ) (h : Poln 8 z b l) (h' : Poln 8 z' b' l') : (b : ℤ) = 8 - z ∧ (b = b' ↔ z = z') := by
  unfold Poln at *; omega

example := kviz2_indeks 5 3 1 6 2 2 (by unfold Poln; decide) (by unfold Poln; decide)

/-- Kviz 2: H₂ 1, O₂ 8 - 6 = 2, N₂ 8 - 5 = 3 skupni pari; vrstni red H₂ < O₂ < N₂.
trditev: KEM-OS-8/kovalentna-vez#kviz2
besedilo: »Vodik tvori $1$ vez, kisik $8 - 6 = 2$, dušik $8 - 5 = 3$: enojna, dvojna in trojna vez.« -/
theorem kviz2 (h o n a b c : ℕ) (h1 : Poln 2 1 h a) (h2 : Poln 8 6 o b) (h3 : Poln 8 5 n c) :
    h = 1 ∧ o = 8 - 6 ∧ o = 2 ∧ n = 8 - 5 ∧ n = 3 ∧ h < o ∧ o < n := by unfold Poln at *; omega

example := kviz2 1 2 3 0 2 1 (by unfold Poln; decide) (by unfold Poln; decide) (by unfold Poln; decide)

/-- Kviz 3: po oddaji ima prejemnik 8, dajalec 6 elektronov.
trditev: KEM-OS-8/kovalentna-vez#kviz3-oddaja
besedilo: »Osem bi jih imel le atom, ki elektron sprejme. Atom, ki ga odda, bi jih imel šest.« -/
theorem kviz3_oddaja (a b : ℕ) (ha : a = 7) (hb : b = 7) : b + 1 = 8 ∧ a - 1 = 6 ∧ a - 1 ≠ 8 := by omega

example := kviz3_oddaja 7 7 rfl rfl

/-- Kviz 3: pri oddaji bi se dajalec oddaljil od osmih; s skupnim parom oba štejeta 6 + 2 = 8.
trditev: KEM-OS-8/kovalentna-vez#kviz3
besedilo: »Pri oddaji bi se en atom od polne lupine oddaljil. S skupnim parom oba štejeta $6 + 2 = 8$.« -/
theorem kviz3 (l : ℕ) (h : Poln 8 7 1 l) : 8 - 7 < 8 - (7 - 1) ∧ 2 * l = 6 ∧ 2 * l + 2 * 1 = 6 + 2 ∧ 6 + 2 = 8 := by
  unfold Poln at h; omega

example := kviz3 3 (by unfold Poln; decide)

/-- Kviz 4, napačni odgovor 0: kisik ima po dveh vezeh še 4 elektrone.
trditev: KEM-OS-8/kovalentna-vez#kviz4-nic
besedilo: »Kisik pa ima po dveh vezeh še štiri elektrone.« -/
theorem kviz4_nic (b l : ℕ) (h : Poln 8 6 b l) : b = 2 ∧ 6 - b = 4 ∧ l ≠ 0 := by unfold Poln at h; omega

example := kviz4_nic 2 2 (by unfold Poln; decide)

/-- Kviz 4, napačni odgovor 4: to so vsi pari ob kisiku, dva od njih sta vezna.
trditev: KEM-OS-8/kovalentna-vez#kviz4-stiri
besedilo: »Prešteti so vsi pari ob kisiku. Dva od njih sta vezna (črtici do vodikov).« -/
theorem kviz4_stiri (b l : ℕ) (h : Poln 8 6 b l) : b + l = 4 ∧ b = 2 := by unfold Poln at h; omega

example := kviz4_stiri 2 2 (by unfold Poln; decide)

/-- Kviz 4: 6 zunanjih, dva za vezi, ostanejo 4: dva nevezna para.
trditev: KEM-OS-8/kovalentna-vez#kviz4
besedilo: »Kisik ima $6$ zunanjih elektronov, dva porabi za vezi, ostanejo $4$: dva nevezna para.« -/
theorem kviz4 (b l : ℕ) (h : Poln 8 6 b l) : b = 2 ∧ 6 - 2 = 4 ∧ 2 * l = 4 ∧ l = 2 := by unfold Poln at h; omega

example := kviz4 2 2 (by unfold Poln; decide)

/-- Kviz 5, napačni odgovor 10: 4 + 6, kisika pa sta dva.
trditev: KEM-OS-8/kovalentna-vez#kviz5-deset
besedilo: »Prištet je le en atom kisika. V molekuli sta dva.« -/
theorem kviz5_deset : 4 + 1 * 6 = 10 ∧ 4 + 2 * 6 ≠ 10 := by decide

/-- Kviz 5, napačni odgovor 24: trije okteti 3 · 8; razlika 8 so elektroni štirih veznih parov, šteti dvakrat.
trditev: KEM-OS-8/kovalentna-vez#kviz5-okteti
besedilo: »To so trije okteti, $3 \cdot 8$. Elektroni v skupnih parih bi bili šteti dvakrat.« -/
theorem kviz5_okteti (r₁ r₂ l : ℕ) (hC : Poln 8 4 (r₁ + r₂) l) :
    3 * 8 = 24 ∧ 3 * 8 - 2 * (r₁ + r₂) = 4 + 2 * 6 := by unfold Poln at *; omega

example := kviz5_okteti 2 2 0 (by unfold Poln; decide)

/-- Kviz 5: 4 + 2 · 6 = 16 elektronov je osem parov: štirje vezni in štirje nevezni.
trditev: KEM-OS-8/kovalentna-vez#kviz5
besedilo: »Ogljik ima $4$, vsak kisik $6$: $4 + 2 \cdot 6 = 16$. To je osem parov: štirje vezni in štirje nevezni.« -/
theorem kviz5 (r₁ r₂ l l₁ l₂ : ℕ) (hC : Poln 8 4 (r₁ + r₂) l) (h1 : Poln 8 6 r₁ l₁) (h2 : Poln 8 6 r₂ l₂) :
    4 + 2 * 6 = 16 ∧ 16 = 2 * 8 ∧ r₁ + r₂ = 4 ∧ l + l₁ + l₂ = 4 ∧ 2 * (r₁ + r₂) + 2 * (l + l₁ + l₂) = 16 := by
  unfold Poln at *; omega

example := kviz5 2 2 0 2 2 (by unfold Poln; decide) (by unfold Poln; decide) (by unfold Poln; decide)

end Evklid.Lekcije.KEM_OS_8.KovalentnaVez
