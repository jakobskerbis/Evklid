/-
vir: content/lessons/MAT-OS-8/cela-stevila.md
sha256: db3af98fe3907ef6bf810dbf9db8f4d69e7b060b8f4dcb8d130e78f73399d3bb
Model: trditve so v ℤ, enota (m) je izpuščena. Številska premica: `lega O e a` = O + a·e je točka, ki pripada številu a
pri izhodišču O in enoti e > 0 (desno = večja koordinata); razdalja točk je `dist`. Kjer lege ne potrebujemo, je razdalja
med a in b |b − a|, razdalja od ničle pa |a − 0| = |a|. Štetje korakov po 1 m od −6 do 9 je število celih števil v
[−6, 9) (Finset.Ico). ℤ = {…, −2, −1, 0, 1, 2, …}: vsako celo število je naravno (> 0), 0 ali nasprotno naravnemu, med
sosednjima ni nobenega.
Ni v Leanu: zgodba o gradbišču, risbi (številska premica, prerez hiše) in simulacija kot slike; postavitev premice pokonci
(»desno pomeni gor«) in navodila (»pomagaj si s premico«); vprašanja in ponujeni odgovori kviza (dokazano je, da napačne
vrednosti niso pravilne).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_8.CelaStevila

/-! ## Zakaj se tega učimo in Razlaga 2 (premisli): Žanova trditev -/

/-- Zakaj se tega učimo in Razlaga 2 (premisli): Žanova trditev »garaža (−6) je višje od kleti (−3)« je
napačna: −3 > −6 in garaža je 3 m pod kletjo (−3 − (−6) = 3).
trditev: MAT-OS-8/cela-stevila#zan-se-moti
besedilo: »Število $-3$ leži desno od $-6$, torej $-3 > -6$. Žan se moti: garaža je $3\,\text{m}$ pod kletjo.« -/
theorem zan_se_moti : ¬ ((-6 : ℤ) > -3) ∧ (-3 : ℤ) > -6 ∧ (-3 : ℤ) - (-6) = 3 := by
  refine ⟨by norm_num, by norm_num, by norm_num⟩

/-! ## Razlaga 1: cela števila -/

/-- Razlaga 1: ℤ sestavljajo naravna števila 1, 2, 3, …, število 0 in negativna števila −1, −2, −3, …:
vsako celo število je naravno (n > 0), 0 ali nasprotno naravnemu.
trditev: MAT-OS-8/cela-stevila#cela-stevila
besedilo: »Naravna števila $1, 2, 3, \dots$, število $0$ in negativna števila $-1, -2, -3, \dots$ skupaj sestavljajo **cela števila**:« -/
theorem cela_stevila (z : ℤ) :
    (∃ n : ℕ, 0 < n ∧ z = n) ∨ z = 0 ∨ (∃ n : ℕ, 0 < n ∧ z = -n) := by
  rcases lt_trichotomy z 0 with h | h | h
  · right; right
    refine ⟨z.natAbs, by omega, by omega⟩
  · right; left; exact h
  · left
    refine ⟨z.natAbs, by omega, by omega⟩

/-- Razlaga 1: ℤ = {…, −2, −1, 0, 1, 2, …}: množica celih števil je unija nasprotnih števil naravnih števil, števila 0 in
naravnih števil; med sosednjima n in n + 1 ni nobenega celega števila več.
trditev: MAT-OS-8/cela-stevila#mnozica-celih
besedilo: »$$\mathbb{Z} = \{\dots, -2, -1, 0, 1, 2, \dots\}$$« -/
theorem mnozica_celih :
    (Set.univ : Set ℤ) = {z : ℤ | ∃ n : ℕ, 0 < n ∧ z = -n} ∪ {0} ∪ {z : ℤ | ∃ n : ℕ, 0 < n ∧ z = n} ∧
      ∀ n z : ℤ, ¬ (n < z ∧ z < n + 1) := by
  refine ⟨?_, fun n z => by omega⟩
  ext z
  simp only [Set.mem_univ, true_iff, Set.mem_union, Set.mem_singleton_iff]
  rcases cela_stevila z with h | h | h
  · exact Or.inr h
  · exact Or.inl (Or.inr h)
  · exact Or.inl (Or.inl h)

/-- Razlaga 1: število 0 ni ne pozitivno ne negativno (tudi Pogoste napake 4 in Preveri se 1).
trditev: MAT-OS-8/cela-stevila#nic-ni-pozitivna-ne-negativna
besedilo: »Število $0$ ni ne pozitivno ne negativno.« -/
theorem nic_ni_pozitivna_ne_negativna : ¬ (0 : ℤ) > 0 ∧ ¬ (0 : ℤ) < 0 := by
  exact ⟨lt_irrefl 0, lt_irrefl 0⟩

/-- Razlaga 1 (preizkus): −3 je negativno celo število.
trditev: MAT-OS-8/cela-stevila#minus-tri-negativno
besedilo: »Da, negativno celo število.« -/
theorem minus_tri_negativno : (-3 : ℤ) < 0 := by norm_num

/-! ## Razlaga 2: številska premica in primerjanje -/

/-- Razlaga 2: korak med sosednjima številoma je povsod enak (1).
trditev: MAT-OS-8/cela-stevila#enak-korak
besedilo: »Korak med sosednjima številoma je povsod enak.« -/
theorem enak_korak (n : ℤ) : (n + 1) - n = 1 := by ring

/-- Številska premica: točka števila a, ko je v točki O število 0 in je enota dolga e. -/
noncomputable def lega (O e : ℝ) (a : ℤ) : ℝ := O + a * e

/-- Razlaga 2: na premici z enoto e > 0 je večje natanko tisto število, ki leži bolj desno; −2 leži desno od −5, zato je
−2 > −5.
trditev: MAT-OS-8/cela-stevila#vecje-bolj-desno
besedilo: »Od dveh števil je **večje tisto, ki leži bolj desno**. Zato je $-2 > -5$.« -/
theorem vecje_bolj_desno (O e : ℝ) (he : 0 < e) :
    (∀ a b : ℤ, a > b ↔ lega O e a > lega O e b) ∧ lega O e (-2) > lega O e (-5) ∧ (-2 : ℤ) > -5 := by
  have h : ∀ a b : ℤ, a > b ↔ lega O e a > lega O e b := fun a b => by
    unfold lega
    rw [gt_iff_lt, gt_iff_lt, add_lt_add_iff_left, mul_lt_mul_iff_left₀ he, Int.cast_lt]
  exact ⟨h, (h _ _).1 (by norm_num), by norm_num⟩
/-- Predpostavka trditve `vecje_bolj_desno` se da izpolniti (izhodišče 0, enota 1). -/
example := vecje_bolj_desno 0 1 (by norm_num)

/-- Razdalja točk števil a in b na premici z enoto 1 je |a − b|.
pomozno -/
theorem dist_lega (O : ℝ) (a b : ℤ) : dist (lega O 1 a) (lega O 1 b) = ((|a - b| : ℤ) : ℝ) := by
  rw [Real.dist_eq]; unfold lega; push_cast; congr 1; ring

/-- Razlaga 2: −2 > −5.
trditev: MAT-OS-8/cela-stevila#primer-premica
besedilo: »Zato je $-2 > -5$.« -/
theorem primer_premica : (-2 : ℤ) > -5 := by norm_num

/-- Razlaga 2 (preizkus): −1 je večje od −4.
trditev: MAT-OS-8/cela-stevila#preizkus-premica
besedilo: »$-1$, ker leži bolj desno.« -/
theorem preizkus_premica : (-1 : ℤ) > -4 := by norm_num

/-! ## Razlaga 3: nasprotna števila -/

/-- Razlaga 3: nasprotna števila od 7, −4 in 0 so −7, 4 (−(−4) = 4) in 0.
trditev: MAT-OS-8/cela-stevila#nasprotna-primeri
besedilo: »Nasprotno število od $7$ je $-7$. - Nasprotno število od $-4$ je $4$, saj je $-(-4) = 4$. - Nasprotno število od $0$ je $0$.« -/
theorem nasprotna_primeri : -(7 : ℤ) = -7 ∧ -(-4 : ℤ) = 4 ∧ -(0 : ℤ) = 0 := by
  refine ⟨rfl, by norm_num, by norm_num⟩

/-- Razlaga 3: nasprotno število od −4 je 4: edino število, ki s −4 da vsoto 0, je 4, in −(−4) = 4.
trditev: MAT-OS-8/cela-stevila#nasprotno-minus-stiri
besedilo: »Nasprotno število od $-4$ je $4$, saj je $-(-4) = 4$.« -/
theorem nasprotno_minus_stiri (x : ℤ) : ((-4) + x = 0 ↔ x = 4) ∧ -(-4 : ℤ) = 4 := ⟨by omega, by norm_num⟩

/-- Razlaga 3 in Povzetek: število in njegovo nasprotno število imata vsoto 0: a + (−a) = 0.
trditev: MAT-OS-8/cela-stevila#vsota-nasprotnih
besedilo: »Število in njegovo nasprotno število imata vsoto $0$: $a + (-a) = 0$.« -/
theorem vsota_nasprotnih (a : ℤ) : a + (-a) = 0 := by ring

/-- Povzetek (in Pogoste napake 3): −(−a) = a.
trditev: MAT-OS-8/cela-stevila#nasprotno-nasprotnega
besedilo: »$-(-a) = a$«
besedilo-kratko: Povzetek pravilo zapiše le kot formulo; daljši izsek bi dodal še a + (−a) = 0 -/
theorem nasprotno_nasprotnega (a : ℤ) : -(-a) = a := neg_neg a

/-- Razlaga 3 in Povzetek: nasprotni števili a ≠ 0 in −a sta enako daleč od 0 (|a| = |−a|) in na
nasprotnih straneh ničle (natanko eno je pozitivno, drugo negativno).
trditev: MAT-OS-8/cela-stevila#nasprotni-na-nasprotnih-straneh
besedilo: »Nasprotni števili $a$ in $-a$ sta enako daleč od $0$ na nasprotnih straneh« -/
theorem nasprotni_na_nasprotnih_straneh (a : ℤ) (ha : a ≠ 0) :
    |a - 0| = |(-a) - 0| ∧ ((0 < a ∧ -a < 0) ∨ (a < 0 ∧ 0 < -a)) := by
  refine ⟨by simp, ?_⟩
  rcases lt_or_gt_of_ne ha with h | h
  · right; exact ⟨h, by linarith⟩
  · left; exact ⟨h, by linarith⟩

/-- Predpostavka `nasprotni_na_nasprotnih_straneh` se da izpolniti (a = 3). -/
example := nasprotni_na_nasprotnih_straneh 3 (by norm_num)

/-- Razlaga 3 (preizkus): nasprotno število od −9 je 9.
trditev: MAT-OS-8/cela-stevila#preizkus-nasprotno
besedilo: »($9$.)«
besedilo-kratko: odgovor preizkusa v oklepaju je le število; vprašanje se ne citira -/
theorem preizkus_nasprotno : -(-9 : ℤ) = 9 := by norm_num

/-! ## Razlaga 4: absolutna vrednost -/

/-- Razlaga 4: absolutna vrednost je razdalja od 0 (|a| = |a − 0|) in ni nikoli negativna: |a| ≥ 0
(tudi Povzetek in Preveri se 1).
trditev: MAT-OS-8/cela-stevila#abs-razdalja-nenegativna
besedilo: »**Absolutna vrednost** števila $a$, zapisana $|a|$, je razdalja števila $a$ od $0$ na številski premici. Razdalja ni nikoli negativna, zato je $|a| \ge 0$.« -/
theorem abs_razdalja_nenegativna (a : ℤ) : |a| = |a - 0| ∧ 0 ≤ |a| :=
  ⟨by simp, abs_nonneg a⟩

/-- Razlaga 4: vedro iz kleti (−3) in iz prvega nadstropja (3) do pritličja: razdalja od ničle je obakrat 3.
trditev: MAT-OS-8/cela-stevila#vedro
besedilo: »Razdalja od ničle je obakrat $3$.« -/
theorem vedro : |(-3 : ℤ)| = 3 ∧ |(3 : ℤ)| = 3 := by norm_num

/-- Razlaga 4: |5| = 5, |−5| = 5, |0| = 0.
trditev: MAT-OS-8/cela-stevila#abs-primeri
besedilo: »Primeri: $|5| = 5$, $|-5| = 5$, $|0| = 0$.« -/
theorem abs_primeri : |(5 : ℤ)| = 5 ∧ |(-5 : ℤ)| = 5 ∧ |(0 : ℤ)| = 0 := by norm_num

/-- Razlaga 4 in Povzetek: nasprotni števili imata enako absolutno vrednost: |a| = |−a|.
trditev: MAT-OS-8/cela-stevila#abs-nasprotnega
besedilo: »Nasprotni števili imata enako absolutno vrednost: $|a| = |-a|$.« -/
theorem abs_nasprotnega (a : ℤ) : |a| = |-a| := (abs_neg a).symm

/-- Razlaga 4 (preizkus): |−6| = 6.
trditev: MAT-OS-8/cela-stevila#preizkus-abs
besedilo: »($6$.)«
besedilo-kratko: odgovor preizkusa v oklepaju je le število; vprašanje se ne citira -/
theorem preizkus_abs : |(-6 : ℤ)| = 6 := by norm_num

/-- Razlaga 4 (simulacija): ko se 4 premakne na −4, preskoči na drugo stran ničle, absolutna vrednost pa
ostane 4.
trditev: MAT-OS-8/cela-stevila#simulacija
besedilo: »Opazuj: točka preskoči na drugo stran ničle, absolutna vrednost pa ostane $4$.« -/
theorem simulacija : (0 : ℤ) < 4 ∧ (-4 : ℤ) < 0 ∧ |(4 : ℤ)| = 4 ∧ |(-4 : ℤ)| = 4 := by norm_num

/-! ## Razlaga 5: primerjanje -/

/-- Razlaga 5, tabela, vrstica 1: od števil različnih predznakov je večje pozitivno (primer 2 > −8).
trditev: MAT-OS-8/cela-stevila#razlicna-predznaka
besedilo: »| različnih predznakov | pozitivno | $2 > -8$ |« -/
theorem razlicna_predznaka (a b : ℤ) (ha : 0 < a) (hb : b < 0) : a > b := by linarith

/-- Predpostavki `razlicna_predznaka` se dasta izpolniti (a = 2, b = −8). -/
example := razlicna_predznaka 2 (-8) (by norm_num) (by norm_num)

/-- Razlaga 5, tabela, vrstica 2: od dveh pozitivnih števil je večje tisto z večjo absolutno vrednostjo.
trditev: MAT-OS-8/cela-stevila#obe-pozitivni
besedilo: »| obe pozitivni | tisto z večjo $\lvert a \rvert$ | $7 > 3$ |« -/
theorem obe_pozitivni (a b : ℤ) (ha : 0 < a) (hb : 0 < b) : a > b ↔ |a| > |b| := by
  rw [abs_of_pos ha, abs_of_pos hb]

/-- Predpostavki `obe_pozitivni` se dasta izpolniti (a = 7, b = 3). -/
example := obe_pozitivni 7 3 (by norm_num) (by norm_num)

/-- Razlaga 5, tabela, vrstica 3, premisli in Povzetek: od dveh negativnih števil je večje tisto z manjšo
absolutno vrednostjo (bliže ničli).
trditev: MAT-OS-8/cela-stevila#obe-negativni
besedilo: »Od dveh negativnih števil je večje tisto z manjšo absolutno vrednostjo.« -/
theorem obe_negativni (a b : ℤ) (ha : a < 0) (hb : b < 0) : a > b ↔ |a| < |b| := by
  rw [abs_of_neg ha, abs_of_neg hb]
  constructor <;> intro h <;> linarith

/-- Predpostavki `obe_negativni` se dasta izpolniti (a = −3, b = −7). -/
example := obe_negativni (-3) (-7) (by norm_num) (by norm_num)

/-- Razlaga 5, tabela, vrstica 3: od dveh negativnih števil je večje tisto z manjšo absolutno vrednostjo; −3 > −7, ker je
|−3| < |−7|.
trditev: MAT-OS-8/cela-stevila#obe-negativni-tabela
besedilo: »| obe negativni | tisto z **manjšo** $\lvert a \rvert$ | $-3 > -7$ |« -/
theorem obe_negativni_tabela (a b : ℤ) (ha : a < 0) (hb : b < 0) :
    (a > b ↔ |a| < |b|) ∧ (-3 : ℤ) > -7 ∧ |(-3 : ℤ)| < |(-7 : ℤ)| :=
  ⟨obe_negativni a b ha hb, by norm_num, by norm_num⟩
/-- Predpostavki trditve `obe_negativni_tabela` se dasta izpolniti (a = −3, b = −7). -/
example := obe_negativni_tabela (-3) (-7) (by norm_num) (by norm_num)

/-- Razlaga 5, primeri iz tabele: 2 > −8, 7 > 3, −3 > −7; premisli: klet (−3) je višje kot garaža (−6).
trditev: MAT-OS-8/cela-stevila#tabela-primeri
besedilo: »Klet na $-3\,\text{m}$ je zato višje kot garaža na $-6\,\text{m}$.« -/
theorem tabela_primeri : (2 : ℤ) > -8 ∧ (7 : ℤ) > 3 ∧ (-3 : ℤ) > -7 ∧ (-3 : ℤ) > -6 := by norm_num

/-- Razlaga 5 (preizkus): 0 > −100, ker je vsako negativno število manjše od 0.
trditev: MAT-OS-8/cela-stevila#preizkus-nic
besedilo: »Da, vsako negativno število je manjše od $0$.« -/
theorem preizkus_nic : (0 : ℤ) > -100 ∧ ∀ b : ℤ, b < 0 → 0 > b :=
  ⟨by norm_num, fun _ hb => hb⟩
/-- Predpostavke trditve `preizkus_nic` se dajo izpolniti. -/
example := preizkus_nic.2 (-100) (by norm_num)

/-! ## Primer 1: razvrščanje -/

/-- Primer 1, koraki 1–4: −6 in −1 sta manjši od 0 in od pozitivnih 3, 5; |−6| = 6 > |−1| = 1, zato
−6 < −1; 3 < 5; skupaj −6 < −1 < 0 < 3 < 5.
trditev: MAT-OS-8/cela-stevila#primer1-koraki
besedilo: »Združimo: $-6 < -1 < 0 < 3 < 5$.« -/
theorem primer1_koraki :
    ((-6 : ℤ) < 0 ∧ (-1 : ℤ) < 0 ∧ (-6 : ℤ) < 3 ∧ (-1 : ℤ) < 3) ∧
    (|(-6 : ℤ)| = 6 ∧ |(-1 : ℤ)| = 1 ∧ (6 : ℤ) > 1 ∧ (-6 : ℤ) < -1) ∧
    (3 : ℤ) < 5 ∧
    ((-6 : ℤ) < -1 ∧ (-1 : ℤ) < 0 ∧ (0 : ℤ) < 3 ∧ (3 : ℤ) < 5) := by
  norm_num

/-- Primer 1, korak 2: |−6| = 6 je več kot |−1| = 1, zato leži −6 na premici bolj levo: −6 < −1.
trditev: MAT-OS-8/cela-stevila#primer1-korak2
besedilo: »Ker je $|-6| = 6$ več kot $|-1| = 1$, leži $-6$ bolj levo: $-6 < -1$.« -/
theorem primer1_korak2 (O e : ℝ) (he : 0 < e) :
    |(-6 : ℤ)| = 6 ∧ |(-1 : ℤ)| = 1 ∧ |(-6 : ℤ)| > |(-1 : ℤ)| ∧ lega O e (-6) < lega O e (-1) ∧ (-6 : ℤ) < -1 :=
  ⟨by norm_num, by norm_num, by norm_num, ((vecje_bolj_desno O e he).1 _ _).1 (by norm_num), by norm_num⟩
/-- Predpostavka trditve `primer1_korak2` se da izpolniti (izhodišče 0, enota 1). -/
example := primer1_korak2 0 1 (by norm_num)

/-- Primer 1, korak 3: 3 in 5 sta pozitivni in 3 < 5 (ima manjšo absolutno vrednost).
trditev: MAT-OS-8/cela-stevila#primer1-korak3
besedilo: »Pozitivni števili: $3 < 5$.« -/
theorem primer1_korak3 : (0 : ℤ) < 3 ∧ (0 : ℤ) < 5 ∧ (3 : ℤ) < 5 ∧ |(3 : ℤ)| < |(5 : ℤ)| := by norm_num

/-- Primer 1, odgovor: seznam −6, −1, 0, 3, 5 je natanko preureditev danih števil 3, −6, 0, −1, 5 in je
strogo naraščajoč (vrstni red od najmanjšega do največjega).
trditev: MAT-OS-8/cela-stevila#primer1-odgovor
besedilo: »Odgovor: vrstni red je $-6$, $-1$, $0$, $3$, $5$.« -/
theorem primer1_odgovor :
    List.Perm [(3 : ℤ), -6, 0, -1, 5] [-6, -1, 0, 3, 5] ∧
    List.Pairwise (· < ·) [(-6 : ℤ), -1, 0, 3, 5] := by
  decide

/-! ## Primer 2: nasprotno število in absolutna vrednost -/

/-- Primer 2, koraki 1–2: za −9 je −(−9) = 9 in |−9| = 9; za 12 je nasprotno −12 in |12| = 12.
trditev: MAT-OS-8/cela-stevila#primer2-koraki
besedilo: »Odgovor: $-9$ ima nasprotno število $9$ in absolutno vrednost $9$; $12$ ima nasprotno število $-12$ in absolutno vrednost $12$.« -/
theorem primer2_koraki :
    -(-9 : ℤ) = 9 ∧ |(-9 : ℤ)| = 9 ∧ -(12 : ℤ) = -12 ∧ |(12 : ℤ)| = 12 := by norm_num

/-- Primer 2, korak 1: −9 < 0 in −(−9) = 9 > 0 (druga stran ničle); razdalja −9 od ničle je |−9 − 0| = |−9| = 9.
trditev: MAT-OS-8/cela-stevila#primer2-korak1
besedilo: »Za $-9$: nasprotno število je $-(-9) = 9$, ker se prestavimo na drugo stran ničle. Razdalja od ničle je $|-9| = 9$.« -/
theorem primer2_korak1 : -(-9 : ℤ) = 9 ∧ (-9 : ℤ) < 0 ∧ (0 : ℤ) < -(-9) ∧ |(-9 : ℤ) - 0| = |(-9 : ℤ)| ∧ |(-9 : ℤ)| = 9 := by
  norm_num

/-- Primer 2, korak 2: nasprotno število od 12 je −12 (12 + (−12) = 0), absolutna vrednost |12| = 12.
trditev: MAT-OS-8/cela-stevila#primer2-korak2
besedilo: »Za $12$: nasprotno število je $-12$, absolutna vrednost pa $|12| = 12$.« -/
theorem primer2_korak2 : (∀ x : ℤ, 12 + x = 0 ↔ x = -12) ∧ |(12 : ℤ)| = 12 := ⟨fun x => by omega, by norm_num⟩

/-- Primer 2, korak 3: |−9| = |9| in |12| = |−12|.
trditev: MAT-OS-8/cela-stevila#primer2-preverba
besedilo: »Preverimo: $|-9| = |9|$ in $|12| = |-12|$.« -/
theorem primer2_preverba : |(-9 : ℤ)| = |(9 : ℤ)| ∧ |(12 : ℤ)| = |(-12 : ℤ)| := by norm_num

/-! ## Primer 3: dvigalo na gradbišču -/

/-- Primer 3, formula: števili na nasprotnih straneh ničle (a < 0 < b) imata razdaljo |b − a| = |a| + |b|
(tudi Povzetek).
trditev: MAT-OS-8/cela-stevila#razdalja-cez-nic
besedilo: »Razdalja med številoma na nasprotnih straneh ničle je vsota njunih absolutnih vrednosti.« -/
theorem razdalja_cez_nic (a b : ℤ) (ha : a < 0) (hb : 0 < b) : |b - a| = |a| + |b| := by
  rw [abs_of_neg ha, abs_of_pos hb, abs_of_pos (by linarith)]
  ring

/-- Predpostavki `razdalja_cez_nic` se dasta izpolniti (a = −6, b = 9). -/
example := razdalja_cez_nic (-6) 9 (by norm_num) (by norm_num)

/-- Primer 3, formula: če sta a in b na nasprotnih straneh ničle (a · b < 0), je razdalja njunih točk na premici z enoto 1
enaka |a| + |b|.
trditev: MAT-OS-8/cela-stevila#razdalja-formula
besedilo: »Števili na nasprotnih straneh ničle: razdalja $= |a| + |b|$« -/
theorem razdalja_formula (O : ℝ) (a b : ℤ) (h : a * b < 0) :
    dist (lega O 1 a) (lega O 1 b) = ((|a| + |b| : ℤ) : ℝ) := by
  rw [dist_lega]; congr 1
  rcases mul_neg_iff.1 h with ⟨ha, hb⟩ | ⟨ha, hb⟩
  · rw [razdalja_cez_nic b a hb ha, add_comm]
  · rw [abs_sub_comm, razdalja_cez_nic a b ha hb]
/-- Predpostavka trditve `razdalja_formula` se da izpolniti (a = −6, b = 9). -/
example := razdalja_formula 0 (-6) 9 (by norm_num)

/-- Primer 3, korak 2: od garaže (−6) do pritličja (0) je razdalja |0 − (−6)| = |−6| = 6.
trditev: MAT-OS-8/cela-stevila#primer3-korak2
besedilo: »Od garaže do pritličja: $|-6| = 6$, torej $6\,\text{m}$.« -/
theorem primer3_korak2 : |(0 : ℤ) - (-6)| = |(-6 : ℤ)| ∧ |(-6 : ℤ)| = 6 := by norm_num

/-- Primer 3, korak 3: od pritličja (0) do strehe (9) je razdalja |9 − 0| = |9| = 9.
trditev: MAT-OS-8/cela-stevila#primer3-korak3
besedilo: »Od pritličja do strehe: $|9| = 9$, torej $9\,\text{m}$.« -/
theorem primer3_korak3 : |(9 : ℤ) - 0| = |(9 : ℤ)| ∧ |(9 : ℤ)| = 9 := by norm_num

/-- Primer 3, koraki 2–4 in premisli: od garaže (−6) do strehe (9) je |9 − (−6)| = |−6| + |9| = 6 + 9 = 15.
trditev: MAT-OS-8/cela-stevila#primer3
besedilo: »$6 + 9 = 15$, torej $15\,\text{m}$.« -/
theorem primer3 : |(9 : ℤ) - (-6)| = 15 := by
  calc |(9 : ℤ) - (-6)| = |(-6 : ℤ)| + |(9 : ℤ)| := razdalja_cez_nic (-6) 9 (by norm_num) (by norm_num)
    _ = 6 + 9 := by norm_num
    _ = 15 := by norm_num

/-- Primer 3 (premisli): od −6 do 9 je 15 korakov po 1 (celih števil v [−6, 9) je 15).
trditev: MAT-OS-8/cela-stevila#primer3-koraki
besedilo: »Preveriš lahko s štetjem korakov po $1\,\text{m}$ na premici: od $-6$ do $9$ jih je $15$.« -/
theorem primer3_koraki : (Finset.Ico (-6 : ℤ) 9).card = 15 := by
  rw [Int.card_Ico]; rfl

/-! ## Pogoste napake -/

/-- Pogoste napake 1: »−6 je več kot −3« ne velja; −3 > −6.
trditev: MAT-OS-8/cela-stevila#napaka1
besedilo: »Pomagaj si s premico: $-3$ leži desno od $-6$, torej $-3 > -6$.« -/
theorem napaka1 : ¬ ((-6 : ℤ) > -3) ∧ (-3 : ℤ) > -6 := by norm_num

/-- Pogoste napake 2: |5| ≠ −5, pravilno |5| = 5.
trditev: MAT-OS-8/cela-stevila#napaka2
besedilo: »Absolutna vrednost je razdalja, ta pa ni nikoli negativna: $|5| = 5$.« -/
theorem napaka2 : |(5 : ℤ)| ≠ -5 ∧ |(5 : ℤ)| = 5 := by norm_num

/-- Pogoste napake 3 in Preveri se 1: nasprotno od −3 ni −3, ampak pozitivno število 3 (nasprotno število
torej ni vedno negativno).
trditev: MAT-OS-8/cela-stevila#napaka3
besedilo: »Nasprotno od $-3$ je zato pozitivno: $-(-3) = 3$.« -/
theorem napaka3 : -(-3 : ℤ) ≠ -3 ∧ -(-3 : ℤ) = 3 ∧ (0 : ℤ) < -(-3) := by norm_num

/-- Pogoste napake 4: 0 je celo število in je nasprotna sama sebi (da ni pozitivna, je
`nic_ni_pozitivna_ne_negativna`).
trditev: MAT-OS-8/cela-stevila#napaka4
besedilo: »je nasprotna sama sebi« -/
theorem napaka4 : -(0 : ℤ) = 0 := neg_zero

/-- Pogoste napake 5: od −6 do 9 ni 9 − 6 = 3, ampak 6 + 9 = 15.
trditev: MAT-OS-8/cela-stevila#napaka5
besedilo: »Absolutni vrednosti seštejemo: $6 + 9 = 15$.« -/
theorem napaka5 : (9 : ℤ) - 6 = 3 ∧ |(9 : ℤ) - (-6)| ≠ 3 ∧ (6 : ℤ) + 9 = 15 := by norm_num

/-! ## Drugače: Na sliki -/

/-- Povzetek: |a| je razdalja točke števila a od točke števila 0 (enota 1), ni nikoli negativna in |a| = |−a|.
trditev: MAT-OS-8/cela-stevila#povzetek-abs
besedilo: »Absolutna vrednost $|a|$ je razdalja od $0$ in ni nikoli negativna; $|a| = |-a|$.« -/
theorem povzetek_abs (O : ℝ) (a : ℤ) :
    dist (lega O 1 a) (lega O 1 0) = ((|a| : ℤ) : ℝ) ∧ 0 ≤ |a| ∧ |a| = |-a| :=
  ⟨by rw [dist_lega, sub_zero], abs_nonneg a, (abs_neg a).symm⟩

/-- Na sliki: od višin −6, −3, 0, 3, 9 je −6 najmanjše; 3 in −3 sta nasprotni; |−3| = |3| = 3.
trditev: MAT-OS-8/cela-stevila#na-sliki
besedilo: »Do kleti in do prvega nadstropja je enako daleč: $|-3| = |3| = 3$.« -/
theorem na_sliki :
    (∀ h ∈ ({-6, -3, 0, 3, 9} : Finset ℤ), -6 ≤ h) ∧ -(3 : ℤ) = -3 ∧
      |(-3 : ℤ)| = |(3 : ℤ)| ∧ |(3 : ℤ)| = 3 := by
  refine ⟨by decide, rfl, by norm_num, by norm_num⟩
/-- Predpostavke trditve `na_sliki` se dajo izpolniti. -/
example := na_sliki.1 9 (by decide)

/-! ## Drugače: Bolj natančno -/

/-- Bolj natančno: |a| = a za a ≥ 0 in |a| = −a za a < 0 (definicija po primerih).
trditev: MAT-OS-8/cela-stevila#abs-po-primerih
besedilo: »Absolutno vrednost definiramo po primerih: $$|a| = \begin{cases} a, & a \ge 0 \\ -a, & a < 0 \end{cases}$$« -/
theorem abs_po_primerih (a : ℤ) : |a| = if 0 ≤ a then a else -a := by
  split_ifs with h
  · exact abs_of_nonneg h
  · exact abs_of_neg (not_le.mp h)

/-- Bolj natančno: predpis po primerih natanko določa absolutno vrednost: funkcija f, ki je a za a ≥ 0 in −a za a < 0, je
f(a) = |a| za vsak a.
trditev: MAT-OS-8/cela-stevila#abs-predpis
besedilo: »$$|a| = \begin{cases} a, & a \ge 0 \\ -a, & a < 0 \end{cases}$$« -/
theorem abs_predpis (f : ℤ → ℤ) : (∀ a, f a = if a ≥ 0 then a else -a) ↔ ∀ a, f a = |a| :=
  forall_congr' fun a => by rw [abs_po_primerih]

/-- Bolj natančno: če je a < 0, je −a > 0.
trditev: MAT-OS-8/cela-stevila#neg-pozitiven
besedilo: »Če je $a < 0$, je $-a > 0$« -/
theorem neg_pozitiven (a : ℤ) (ha : a < 0) : -a > 0 := by linarith

/-- Predpostavka `neg_pozitiven` se da izpolniti (a = −6). -/
example := neg_pozitiven (-6) (by norm_num)

/-- Bolj natančno: |−6| = −(−6) = 6.
trditev: MAT-OS-8/cela-stevila#abs-minus-sest
besedilo: »Na primer $a = -6$: $|-6| = -(-6) = 6$.« -/
theorem abs_minus_sest : |(-6 : ℤ)| = 6 := by
  calc |(-6 : ℤ)| = -(-6) := abs_of_neg (by norm_num)
    _ = 6 := by norm_num

/-- Bolj natančno: |a| = 0 natanko tedaj, ko je a = 0.
trditev: MAT-OS-8/cela-stevila#abs-nic
besedilo: »$|a| = 0$ natanko tedaj, ko je $a = 0$« -/
theorem abs_nic (a : ℤ) : |a| = 0 ↔ a = 0 := abs_eq_zero

/-- Bolj natančno: |x| = 5 ima natanko dve rešitvi, x = 5 ali x = −5.
trditev: MAT-OS-8/cela-stevila#abs-enacba
besedilo: »Če je $|x| = 5$, imamo dve rešitvi, $x = 5$ ali $x = -5$« -/
theorem abs_enacba (x : ℤ) : |x| = 5 ↔ x = 5 ∨ x = -5 := abs_eq (by norm_num)

/-- Bolj natančno: |x| = −2 nima rešitve.
trditev: MAT-OS-8/cela-stevila#abs-negativna
besedilo: »Enačba $|x| = -2$ nima rešitve, ker razdalja ne more biti negativna.« -/
theorem abs_negativna (x : ℤ) : |x| ≠ -2 := by
  have := abs_nonneg x
  omega

/-! ## Preveri se -/

/-- Preveri se 1: pravilno je, da absolutna vrednost ni nikoli negativna; |−3| = 3 ≠ −3.
trditev: MAT-OS-8/cela-stevila#preveri1
besedilo: »$|a|$ je razdalja od $0$, razdalja pa ne more biti negativna.« -/
theorem preveri1 : (∀ a : ℤ, 0 ≤ |a|) ∧ |(-3 : ℤ)| ≠ -3 ∧ |(-3 : ℤ)| = 3 :=
  ⟨abs_nonneg, by norm_num, by norm_num⟩

/-- Preveri se 1, razlaga napačnega odgovora |−3| = −3: razdalja −3 od ničle je |−3 − 0| = |−3| = 3, ne −3.
trditev: MAT-OS-8/cela-stevila#preveri1-abs3
besedilo: »Absolutna vrednost je razdalja od ničle, zato je $|-3| = 3$.« -/
theorem preveri1_abs3 : |(-3 : ℤ) - 0| = |(-3 : ℤ)| ∧ |(-3 : ℤ)| = 3 ∧ |(-3 : ℤ)| ≠ -3 := by norm_num

/-- Preveri se 2: |−11| + |4| = 11 + 4 = 15 (ne −11 + 4 = −7, ne 11 − 4 = 7 in ne −15: vsota
absolutnih vrednosti ni negativna).
trditev: MAT-OS-8/cela-stevila#preveri2
besedilo: »$|-11| = 11$ in $|4| = 4$, vsota je $11 + 4 = 15$.« -/
theorem preveri2 : |(-11 : ℤ)| + |(4 : ℤ)| = 15 ∧ (-11 : ℤ) + 4 = -7 ∧ (11 : ℤ) - 4 = 7 ∧
    (-7 : ℤ) ≠ 15 ∧ (7 : ℤ) ≠ 15 ∧ |(-11 : ℤ)| + |(4 : ℤ)| ≠ -15 ∧ 0 ≤ |(-11 : ℤ)| + |(4 : ℤ)| := by
  refine ⟨?_, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by positivity⟩
  calc |(-11 : ℤ)| + |(4 : ℤ)| = 11 + 4 := by norm_num
    _ = 15 := by norm_num

/-- Preveri se 3: Mihov vrstni red −2 < −8 je napačen; pravilno −8 < −2 < 0 < 5 (preureditev danih števil).
trditev: MAT-OS-8/cela-stevila#preveri3
besedilo: »$-8$ leži levo od $-2$. Pravilno: $-8 < -2 < 0 < 5$.« -/
theorem preveri3 :
    ¬ ((-2 : ℤ) < -8) ∧ List.Perm [(-2 : ℤ), 5, -8, 0] [-8, -2, 0, 5] ∧
      List.Pairwise (· < ·) [(-8 : ℤ), -2, 0, 5] := by
  decide

/-- Preveri se 4: −15 < −9 in |−15| > |−9| (ne −15 > −9 in ne |−15| < |−9|).
trditev: MAT-OS-8/cela-stevila#preveri4
besedilo: »$-15$ je dlje od ničle kot $-9$: ima večjo absolutno vrednost in leži bolj levo, zato je manjše.« -/
theorem preveri4 : (-15 : ℤ) < -9 ∧ |(-15 : ℤ)| > |(-9 : ℤ)| ∧
    ¬ ((-15 : ℤ) > -9) ∧ ¬ (|(-15 : ℤ)| < |(-9 : ℤ)|) := by norm_num

/-- Preveri se 4, razlaga tretjega odgovora: prvi del −15 < −9 drži, |−15| = 15 pa je več kot |−9| = 9, zato |−15| < |−9| ne
velja.
trditev: MAT-OS-8/cela-stevila#preveri4-drugi-del
besedilo: »Prvi del je pravilen, a $|-15| = 15$ je več kot $|-9| = 9$.« -/
theorem preveri4_drugi_del : (-15 : ℤ) < -9 ∧ |(-15 : ℤ)| = 15 ∧ |(-9 : ℤ)| = 9 ∧ |(-15 : ℤ)| > |(-9 : ℤ)| ∧
    ¬ |(-15 : ℤ)| < |(-9 : ℤ)| := by norm_num

/-- Preveri se 5: stopnišče od −4 do 7 premaga |7 − (−4)| = |−4| + |7| = 4 + 7 = 11 (ne 7 − 4 = 3 in
ne −11, ker razdalja ni negativna).
trditev: MAT-OS-8/cela-stevila#preveri5
besedilo: »Do pritličja je $|-4| = 4\,\text{m}$, naprej še $|7| = 7\,\text{m}$; skupaj $4 + 7 = 11\,\text{m}$.« -/
theorem preveri5 : |(7 : ℤ) - (-4)| = 11 ∧ (7 : ℤ) - 4 = 3 ∧ (3 : ℤ) ≠ 11 ∧
    |(7 : ℤ) - (-4)| ≠ -11 := by
  refine ⟨?_, by norm_num, by norm_num, by norm_num⟩
  calc |(7 : ℤ) - (-4)| = |(-4 : ℤ)| + |(7 : ℤ)| := razdalja_cez_nic (-4) 7 (by norm_num) (by norm_num)
    _ = 4 + 7 := by norm_num
    _ = 11 := by norm_num

end Evklid.Lekcije.MAT_OS_8.CelaStevila
