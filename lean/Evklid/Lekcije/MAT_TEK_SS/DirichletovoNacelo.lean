/-
vir: content/lessons/MAT-TEK-SS/dirichletovo-nacelo.md
sha256: 5f7acbad4f838abfe8993bfbd99878192e16dd558acfae549e714c64482681d7
Model: razporeditev N predmetov v n predalov je poljubna funkcija f : Fin N → Fin n, število predmetov v predalu y je moč
množice {i | f i = y}. `Zagotovo N n k` pomeni: pri vsaki razporeditvi ima neki predal vsaj k predmetov; »zagotovljeno
število« je največji tak k. Cene v Primeru 2 so naravna števila (evri), računi v Primeru 3 cela števila (centi), delna vsota
S a j = a₁ + … + a_j. Cene pri predalih-intervalih so v centih (od 1 do 1000). Enote so izpuščene.
Ni v Leanu: risbe, simulacija kot prikaz (dokazani so skoki pri 6, 11, 16); »N = 100 računov« (podatek naloge); nasveti (iznajdi
predale, zapiši najbolj neugodno razporeditev); zgodba o nagajivcu; »kontrolna koda ima omejeno mnogo vrednosti« (podatek);
»Načelo pove, kateri predal je poln« (napačno razumevanje; opis, česa načelo ne pove);
povratne informacije kvizov k napačnim odgovorom 6 (kovanci v 5 predalih) ter 28 in 8 (kupci in dnevi v tednu);
prvi kviz (kaj so predali in kaj predmeti) razen sklepa 13 > 12; vrstice razdelka o simbolih (poimenovanja).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_TEK_SS.DirichletovoNacelo

open Finset

/-- Število predmetov v predalu y pri razporeditvi f. -/
def vPredalu {N n : ℕ} (f : Fin N → Fin n) (y : Fin n) : ℕ := #(univ.filter fun i => f i = y)

/-- Pri vsaki razporeditvi N predmetov v n predalov ima neki predal vsaj k predmetov. -/
def Zagotovo (N n k : ℕ) : Prop := ∀ f : Fin N → Fin n, ∃ y, k ≤ vPredalu f y

/-- Pomožno: vsota števil predmetov po predalih je N.
pomozno -/
theorem vsota_predalov {N n : ℕ} (f : Fin N → Fin n) : ∑ y, vPredalu f y = N := by
  have := card_eq_sum_card_fiberwise (f := f) (s := univ) (t := univ) (fun _ _ => Finset.mem_coe.mpr (Finset.mem_univ _))
  simpa [vPredalu] using this.symm

/-- Pomožno: m + 1 predmetov v istem predalu je zagotovljenih natanko tedaj, ko je n · m < N.
pomozno -/
theorem zagotovo_iff (N n m : ℕ) : Zagotovo N n (m + 1) ↔ n * m < N := by
  constructor
  · intro h
    by_contra hN
    have hN' : N ≤ m * n := by rw [mul_comm]; omega
    obtain ⟨y, hy⟩ := h fun i => ⟨i.val / m, Nat.div_lt_of_lt_mul (lt_of_lt_of_le i.isLt hN')⟩
    have : vPredalu (fun i : Fin N => (⟨i.val / m, Nat.div_lt_of_lt_mul (lt_of_lt_of_le i.isLt hN')⟩ : Fin n)) y ≤
        #(Finset.Ico (y.val * m) (y.val * m + m)) := by
      refine card_le_card_of_injOn (fun i => i.val) ?_ (fun a _ b _ hab => Fin.ext hab)
      intro i hi
      have hi' : i.val / m = y.val := congrArg Fin.val (mem_filter.mp (Finset.mem_coe.mp hi)).2
      have hm : 0 < m := by
        rcases Nat.eq_zero_or_pos m with h0 | h0
        · have := i.isLt; subst h0; simp at hN'; omega
        · exact h0
      have h1 := Nat.div_add_mod i.val m
      have h2 := Nat.mod_lt i.val hm
      rw [hi', mul_comm] at h1
      simp only [Finset.coe_Ico, Set.mem_Ico]
      omega
    rw [Nat.card_Ico] at this
    omega
  · intro h f
    by_contra hf
    push Not at hf
    have h1 : ∑ y, vPredalu f y ≤ ∑ _y : Fin n, m := sum_le_sum fun y _ => Nat.lt_succ_iff.mp (hf y)
    rw [vsota_predalov] at h1
    simp at h1
    omega

/-- Pomožno: k predmetov v istem predalu je zagotovljenih natanko tedaj, ko je k ≤ ⌈N/n⌉ (n > 0).
pomozno -/
theorem zagotovo_iff_ceil {n : ℕ} (hn : 0 < n) (N k : ℕ) : Zagotovo N n k ↔ k ≤ ⌈(N : ℚ) / n⌉₊ := by
  rcases k with _ | m
  · exact ⟨fun _ => Nat.zero_le _, fun _ _ => ⟨⟨0, hn⟩, Nat.zero_le _⟩⟩
  · have hn' : (0 : ℚ) < n := by exact_mod_cast hn
    rw [zagotovo_iff, Nat.succ_le_iff, Nat.lt_ceil, lt_div_iff₀ hn', mul_comm]
    exact_mod_cast Iff.rfl

/-- Pomožno: najmanjše število predmetov, ki zagotovi m + 1 predmetov v istem predalu.
pomozno -/
theorem najmanj (n m : ℕ) : IsLeast {N | Zagotovo N n (m + 1)} (n * m + 1) :=
  ⟨(zagotovo_iff _ _ _).mpr (Nat.lt_succ_self _), fun _ h => (zagotovo_iff _ _ _).mp h⟩

/-- Pomožno: zagotovljeno število je k natanko tedaj, ko je n · (k − 1) < N ≤ n · k (tu k = m + 1).
pomozno -/
theorem zagotovljeno {N n m : ℕ} (h1 : n * m < N) (h2 : N ≤ n * (m + 1)) :
    IsGreatest {k | Zagotovo N n k} (m + 1) := by
  refine ⟨(zagotovo_iff _ _ _).mpr h1, fun k hk => ?_⟩
  by_contra h
  obtain ⟨j, rfl⟩ : ∃ j, k = (m + 1 + j) + 1 := ⟨k - m - 2, by omega⟩
  have := (zagotovo_iff _ _ _).mp hk
  nlinarith

/-! ## Uvod in razlaga -/

/-- Uvod, Povzetek (za luknje in golobe): če je N > n, je v neki luknji vsaj 2 goloba.
trditev: MAT-TEK-SS/dirichletovo-nacelo#golobnjak
besedilo: »če je golobov več kot lukenj v golobnjaku, sta v neki luknji vsaj dva goloba.« -/
theorem golobnjak {N n : ℕ} (h : n < N) (f : Fin N → Fin n) : ∃ i j, i ≠ j ∧ f i = f j := by
  obtain ⟨i, j, hij, hf⟩ := Fintype.exists_ne_map_eq_of_card_lt f (by simpa using h)
  exact ⟨i, j, hij, hf⟩

example := golobnjak (N := 5) (n := 4) (by norm_num) (fun i => ⟨i.val % 4, Nat.mod_lt _ (by norm_num)⟩)

/-- Razlaga: 5 kovancev v 4 žepih: pri vsaki razporeditvi ima neki žep vsaj 2 kovanca.
trditev: MAT-TEK-SS/dirichletovo-nacelo#pet-kovancev
besedilo: »Ne glede na to, kam ga damo, ima neki žep vsaj $2$ kovanca.« -/
theorem pet_kovancev : Zagotovo 5 4 2 := (zagotovo_iff 5 4 1).mpr (by norm_num)

/-- Razlaga (tabela): v 4 žepih je zagotovljeno število kovancev 1, 2, 2, 3, 4 pri 4, 5, 8, 9, 13 kovancih; navedene
razporeditve imajo pravo vsoto.
trditev: MAT-TEK-SS/dirichletovo-nacelo#tabela-zepov
besedilo: »| $13$ | $4, 3, 3, 3$ | $4$ |« -/
theorem tabela_zepov :
    IsGreatest {k | Zagotovo 4 4 k} 1 ∧ IsGreatest {k | Zagotovo 5 4 k} 2 ∧ IsGreatest {k | Zagotovo 8 4 k} 2 ∧
      IsGreatest {k | Zagotovo 9 4 k} 3 ∧ IsGreatest {k | Zagotovo 13 4 k} 4 ∧
      1 + 1 + 1 + 1 = 4 ∧ 2 + 1 + 1 + 1 = 5 ∧ 2 + 2 + 2 + 2 = 8 ∧ 3 + 2 + 2 + 2 = 9 ∧ 4 + 3 + 3 + 3 = 13 :=
  ⟨zagotovljeno (by norm_num) (by norm_num), zagotovljeno (by norm_num) (by norm_num),
    zagotovljeno (by norm_num) (by norm_num), zagotovljeno (by norm_num) (by norm_num),
    zagotovljeno (by norm_num) (by norm_num), rfl, rfl, rfl, rfl, rfl⟩

/-- Razlaga: pri 4 žepih je zagotovljeno število kovancev ⌈N/4⌉ (dokaz v izreku `posploseno`); z enim kovancem več zraste natanko
takrat, ko je dosedanje število kovancev N večkratnik 4 (torej pri 5, 9, 13, …).
trditev: MAT-TEK-SS/dirichletovo-nacelo#kdaj-zraste
besedilo: »Zagotovljeno število zraste takoj za vsakim večkratnikom števila žepov: pri $5$, $9$, $13$.« -/
theorem kdaj_zraste (N : ℕ) : ⌈(N : ℚ) / 4⌉₊ < ⌈((N + 1 : ℕ) : ℚ) / 4⌉₊ ↔ 4 ∣ N := by
  have key : ∀ M : ℕ, ⌈(M : ℚ) / 4⌉₊ = (M + 3) / 4 := by
    intro M
    refine eq_of_forall_ge_iff fun c => ?_
    rw [Nat.ceil_le, div_le_iff₀ (by norm_num)]
    have : (M : ℚ) ≤ c * 4 ↔ M ≤ c * 4 := by exact_mod_cast Iff.rfl
    rw [this]; omega
  rw [key, key]; omega

/-- Razlaga (premisli): za vsaj 5 kovancev v nekem od 4 žepov je najmanjše število 17; 16 = 4 + 4 + 4 + 4 ne zadošča.
trditev: MAT-TEK-SS/dirichletovo-nacelo#sedemnajst-kovancev
besedilo: »$17$. S $16$ kovanci gre še razporeditev $4, 4, 4, 4$. Sedemnajsti kovanec mora k nekemu žepu s štirimi.« -/
theorem sedemnajst_kovancev : IsLeast {N | Zagotovo N 4 5} 17 ∧ ¬ Zagotovo 16 4 5 ∧ 4 + 4 + 4 + 4 = 16 ∧
    ∃ f : Fin 16 → Fin 4, ∀ y, vPredalu f y = 4 := by
  refine ⟨najmanj 4 4, fun h => ?_, rfl, fun i => ⟨i.val % 4, Nat.mod_lt _ (by norm_num)⟩, by decide⟩
  have := (zagotovo_iff 16 4 4).mp h
  omega

/-- Razlaga (simulacija): pri 5 predalih in 1 do 16 predmetih se zagotovljeno število poveča natanko pri 6, 11 in 16.
trditev: MAT-TEK-SS/dirichletovo-nacelo#pet-predalov
besedilo: »Opazuj, pri katerih številih predmetov se zagotovljeno število poveča: pri $6$, $11$ in $16$.« -/
theorem pet_predalov (N : ℕ) (h1 : 1 < N) (h2 : N ≤ 16) :
    (∃ k, Zagotovo N 5 k ∧ ¬ Zagotovo (N - 1) 5 k) ↔ N = 6 ∨ N = 11 ∨ N = 16 := by
  constructor
  · rintro ⟨k, hk, hk'⟩
    rcases k with _ | m
    · exact absurd (fun _ => ⟨0, Nat.zero_le _⟩) hk'
    · rw [zagotovo_iff] at hk hk'
      omega
  · rintro (rfl | rfl | rfl)
    · exact ⟨2, (zagotovo_iff _ _ _).mpr (by norm_num), fun h => absurd ((zagotovo_iff _ _ _).mp h) (by norm_num)⟩
    · exact ⟨3, (zagotovo_iff _ _ _).mpr (by norm_num), fun h => absurd ((zagotovo_iff _ _ _).mp h) (by norm_num)⟩
    · exact ⟨4, (zagotovo_iff _ _ _).mpr (by norm_num), fun h => absurd ((zagotovo_iff _ _ _).mp h) (by norm_num)⟩

example := pet_predalov 6 (by norm_num) (by norm_num)

/-- Razlaga: med 6 celimi cenami imata dve isti ostanek pri deljenju s 5, zato je njuna razlika deljiva s 5.
trditev: MAT-TEK-SS/dirichletovo-nacelo#razlika-deljiva-s-5
besedilo: »Šest cen v pet predalov da dve ceni z istim ostankom, njuna razlika pa je deljiva s $5$.« -/
theorem razlika_deljiva_s_5 (c : Fin 6 → ℤ) : ∃ i j, i ≠ j ∧ c i % 5 = c j % 5 ∧ (5 : ℤ) ∣ c i - c j := by
  obtain ⟨i, -, j, -, hij, h⟩ := exists_ne_map_eq_of_card_lt_of_maps_to (s := (univ : Finset (Fin 6)))
    (t := Finset.Ico (0 : ℤ) 5) (f := fun i => c i % 5) (by simp)
    (fun i _ => by simp only [Finset.coe_Ico, Set.mem_Ico]; omega)
  exact ⟨i, j, hij, h, by omega⟩

/-- Razlaga (premisli): cene 1, 2, 3, 4, 5 imajo pet različnih ostankov, nobena razlika različnih cen ni deljiva s 5.
trditev: MAT-TEK-SS/dirichletovo-nacelo#pet-cen-ne-zadosca
besedilo: »Cene $1$ €, $2$ €, $3$ €, $4$ € in $5$ € imajo pet različnih ostankov, zato nobena razlika ni deljiva s $5$.« -/
theorem pet_cen_ne_zadosca :
    #((Finset.Icc 1 5).image fun c : ℕ => c % 5) = 5 ∧
      ∀ a ∈ Finset.Icc 1 5, ∀ b ∈ Finset.Icc 1 5, a ≠ b → ¬ (5 : ℤ) ∣ (a : ℤ) - b := by
  decide

example := pet_cen_ne_zadosca.2 1 (by decide) 2 (by decide) (by decide)

/-- Razlaga: med 11 cenami od 0,01 do 10,00 (v centih od 1 do 1000) sta dve v istem od 10 predalov (nad p − 1 do vključno p
evrov, p = 1, …, 10), zato se razlikujeta za manj kot 1 (100 centov).
trditev: MAT-TEK-SS/dirichletovo-nacelo#intervali
besedilo: »Dve od $11$ cen padeta v isti predal, zato je njuna razlika manjša od $1$ €.« -/
theorem intervali (c : Fin 11 → ℤ) (h : ∀ i, 1 ≤ c i ∧ c i ≤ 1000) :
    ∃ i j, i ≠ j ∧ (∃ p ∈ Finset.Icc (1 : ℤ) 10, (100 * (p - 1) < c i ∧ c i ≤ 100 * p) ∧ 100 * (p - 1) < c j ∧ c j ≤ 100 * p) ∧
      |c i - c j| < 100 := by
  obtain ⟨i, -, j, -, hij, hf⟩ := exists_ne_map_eq_of_card_lt_of_maps_to (s := (univ : Finset (Fin 11)))
    (t := Finset.Ico (0 : ℤ) 10) (f := fun i => (c i - 1) / 100) (by simp)
    (fun i _ => by have := h i; simp only [Finset.coe_Ico, Set.mem_Ico]; omega)
  have hi := h i
  refine ⟨i, j, hij, ⟨(c i - 1) / 100 + 1, Finset.mem_Icc.mpr (by omega), by omega⟩, by rw [abs_lt]; omega⟩

example := intervali (fun i => 90 * (i.val : ℤ) + 1) (fun i => by have := i.isLt; omega)

/-- Razlaga: ⌈x⌉ je najmanjše celo število, ki ni manjše od x; ⌈2,25⌉ = 3 in ⌈2⌉ = 2.
trditev: MAT-TEK-SS/dirichletovo-nacelo#zgornji-celi-del
besedilo: »Zgornji celi del $\lceil x \rceil$ je najmanjše celo število, ki ni manjše od $x$, na primer $\lceil 2{,}25 \rceil = 3$ in $\lceil 2 \rceil = 2$.« -/
theorem zgornji_celi_del :
    (∀ x : ℝ, IsLeast {k : ℤ | ¬ (k : ℝ) < x} ⌈x⌉) ∧ ⌈(2.25 : ℝ)⌉ = 3 ∧ ⌈(2 : ℝ)⌉ = 2 := by
  refine ⟨fun x => ⟨by simpa using Int.le_ceil x, fun k hk => Int.ceil_le.mpr (not_lt.mp hk)⟩, ?_, ?_⟩
  · rw [Int.ceil_eq_iff]; norm_num
  · rw [Int.ceil_eq_iff]; norm_num

/-- Posplošeno Dirichletovo načelo: pri vsaki razporeditvi N predmetov v n > 0 predalov ima neki predal vsaj ⌈N/n⌉
predmetov (in več ni zagotovljenih).
trditev: MAT-TEK-SS/dirichletovo-nacelo#posploseno
besedilo: »$$g = \left\lceil \frac{N}{n} \right\rceil$$« -/
theorem posploseno {n : ℕ} (hn : 0 < n) (N : ℕ) :
    (∀ f : Fin N → Fin n, ∃ y, ⌈(N : ℚ) / n⌉₊ ≤ vPredalu f y) ∧ IsGreatest {k | Zagotovo N n k} ⌈(N : ℚ) / n⌉₊ :=
  ⟨(zagotovo_iff_ceil hn N _).mpr le_rfl,
    (zagotovo_iff_ceil hn N _).mpr le_rfl, fun k hk => (zagotovo_iff_ceil hn N k).mp hk⟩

example := posploseno (n := 4) (by norm_num) 9

/-- Dokaz s protislovjem: za g = ⌈N/n⌉ je g − 1 < N/n; če bi imel vsak predal največ g − 1 predmetov, bi jih bilo skupaj
manj kot n · (N/n) = N.
trditev: MAT-TEK-SS/dirichletovo-nacelo#dokaz-posplosenega
besedilo: »Ker je $g$ najmanjše celo število, ki ni manjše od $\frac{N}{n}$, velja $g - 1 < \frac{N}{n}$. Če bi imel vsak predal največ $g - 1$ predmetov, bi jih bilo skupaj manj kot $n \cdot \frac{N}{n} = N$.« -/
theorem dokaz_posplosenega {n : ℕ} (hn : 0 < n) (N : ℕ) :
    ((⌈(N : ℚ) / n⌉ : ℚ) - 1 < N / n) ∧ (n : ℚ) * (N / n) = N ∧
      ∀ p : Fin n → ℕ, (∀ y, (p y : ℚ) ≤ ⌈(N : ℚ) / n⌉ - 1) → ((∑ y, p y : ℕ) : ℚ) < n * (N / n) := by
  have hn' : (0 : ℚ) < n := by exact_mod_cast hn
  have h1 : (⌈(N : ℚ) / n⌉ : ℚ) - 1 < N / n := by linarith [Int.ceil_lt_add_one ((N : ℚ) / n)]
  refine ⟨h1, by field_simp, fun p hp => ?_⟩
  push_cast
  calc ∑ y, (p y : ℚ) ≤ ∑ _y : Fin n, ((⌈(N : ℚ) / n⌉ : ℚ) - 1) := sum_le_sum fun y _ => hp y
    _ = n * ((⌈(N : ℚ) / n⌉ : ℚ) - 1) := by simp; ring
    _ < n * (N / n) := mul_lt_mul_of_pos_left h1 hn'

example := (dokaz_posplosenega (n := 4) (by norm_num) 9).2.2 (fun _ => 0) (fun _ => by
  have : (1 : ℤ) ≤ ⌈((9 : ℕ) : ℚ) / (4 : ℕ)⌉ := Int.one_le_ceil_iff.mpr (by norm_num)
  have h : (1 : ℚ) ≤ ⌈((9 : ℕ) : ℚ) / (4 : ℕ)⌉ := by exact_mod_cast this
  push_cast at h ⊢; linarith)

/-- Obrnjeno vprašanje: najmanjše število predmetov, ki v n predalih zagotovi m + 1 predmetov v istem predalu, je n · m + 1;
z n · m predmeti gre še po natanko m v vsak predal.
trditev: MAT-TEK-SS/dirichletovo-nacelo#najmanjse-stevilo
besedilo: »$$N = n \cdot m + 1$$« -/
theorem najmanjse_stevilo (n m : ℕ) :
    IsLeast {N | Zagotovo N n (m + 1)} (n * m + 1) ∧ ∃ f : Fin (n * m) → Fin n, ∀ y, vPredalu f y = m := by
  refine ⟨najmanj n m, ?_⟩
  obtain ⟨f, hf⟩ : ∃ f : Fin (n * m) → Fin n, ∀ y, vPredalu f y ≤ m := by
    by_contra h
    push Not at h
    exact absurd ((zagotovo_iff (n * m) n m).mp fun f => h f) (lt_irrefl _)
  refine ⟨f, fun y => ?_⟩
  have hs : ∑ y, vPredalu f y = ∑ _y : Fin n, m := by rw [vsota_predalov]; simp
  exact (sum_eq_sum_iff_of_le fun y _ => hf y).mp hs y (Finset.mem_univ y)

/-- Povprečje: med n > 0 števili je vsaj eno večje ali enako povprečju in vsaj eno manjše ali enako.
trditev: MAT-TEK-SS/dirichletovo-nacelo#povprecje
besedilo: »med števili $x_1, \dots, x_n$ je vsaj eno večje ali enako njihovemu povprečju in vsaj eno manjše ali enako.« -/
theorem povprecje {n : ℕ} (hn : 0 < n) (x : Fin n → ℝ) :
    (∃ i, (∑ j, x j) / n ≤ x i) ∧ ∃ i, x i ≤ (∑ j, x j) / n := by
  have hn' : (n : ℝ) ≠ 0 := by positivity
  have : NeZero n := ⟨hn.ne'⟩
  have hs : ∑ _i : Fin n, (∑ j, x j) / n = ∑ i, x i := by simp; field_simp
  obtain ⟨i, -, hi⟩ := exists_le_of_sum_le (univ_nonempty (α := Fin n)) hs.le
  obtain ⟨j, -, hj⟩ := exists_le_of_sum_le (univ_nonempty (α := Fin n)) hs.ge
  exact ⟨⟨i, hi⟩, ⟨j, hj⟩⟩

example := povprecje (n := 3) (by norm_num) ![2, 4, 9]

/-- Neskončna oblika: neskončno predmetov v končno mnogo predalih da predal z neskončno predmeti.
trditev: MAT-TEK-SS/dirichletovo-nacelo#neskoncna-oblika
besedilo: »če neskončno predmetov razporedimo v končno mnogo predalov, je v nekem predalu neskončno predmetov.« -/
theorem neskoncna_oblika {α β : Type*} [Infinite α] [Finite β] (f : α → β) : ∃ y, {x | f x = y}.Infinite := by
  obtain ⟨y, hy⟩ := Finite.exists_infinite_fiber f
  exact ⟨y, Set.infinite_coe_iff.mp hy⟩

/-- Zgled: v vsakem zaporedju naravnih števil se neka zadnja števka pojavi neskončnokrat.
trditev: MAT-TEK-SS/dirichletovo-nacelo#zadnja-stevka
besedilo: »v vsakem neskončnem zaporedju naravnih števil se neka zadnja števka pojavi neskončnokrat, ker je števk le $10$.« -/
theorem zadnja_stevka (a : ℕ → ℕ) : ∃ d < 10, {i | a i % 10 = d}.Infinite := by
  obtain ⟨y, hy⟩ := neskoncna_oblika fun i => (⟨a i % 10, Nat.mod_lt _ (by norm_num)⟩ : Fin 10)
  exact ⟨y, y.isLt, by simpa [Fin.ext_iff] using hy⟩

/-! ## Primer 1 -/

/-- Primer 1, obrazec: najmanjše število predmetov za m + 1 v enem od n predalov je n · m + 1.
trditev: MAT-TEK-SS/dirichletovo-nacelo#primer-1-obrazec
besedilo: »$N = n \cdot m + 1$, kjer je $n$ število predalov in $m + 1$ želeno število v enem predalu« -/
theorem primer_1_obrazec (n m N : ℕ) : IsLeast {N | Zagotovo N n (m + 1)} N ↔ N = n * m + 1 :=
  ⟨fun h => h.unique (najmanj n m), fun h => h ▸ najmanj n m⟩

/-- Primer 1, korak 1: vrst kovancev (1, 2, 5, 10, 20, 50 centov, 1 €, 2 €) je 8; 3 = m + 1 natanko za m = 2.
trditev: MAT-TEK-SS/dirichletovo-nacelo#primer-1-predali
besedilo: »Predali so vrste kovancev: $n = 8$. Želimo $3 = m + 1$, torej $m = 2$.« -/
theorem primer_1_predali : #({1, 2, 5, 10, 20, 50, 100, 200} : Finset ℕ) = 8 ∧ ∀ m : ℕ, 3 = m + 1 ↔ m = 2 :=
  ⟨by decide, fun m => by omega⟩

/-- Primer 1, korak 2: po 2 kovanca vsake od 8 vrst je 16 kovancev brez treh enakih, zato 16 ni dovolj.
trditev: MAT-TEK-SS/dirichletovo-nacelo#primer-1-neugodno
besedilo: »Najbolj neugodno: po $2$ kovanca vsake vrste, to je $16$ kovancev brez treh enakih. Zato $16$ ni dovolj.« -/
theorem primer_1_neugodno :
    (∃ f : Fin 16 → Fin 8, ∀ y, vPredalu f y = 2) ∧ ¬ Zagotovo 16 8 3 :=
  ⟨⟨fun i => ⟨i.val % 8, Nat.mod_lt _ (by norm_num)⟩, by decide⟩,
    fun h => absurd ((zagotovo_iff 16 8 2).mp h) (by norm_num)⟩

/-- Primer 1, korak 3: 8 · 2 + 1 = 17 je najmanjše število kovancev, ki zagotovi 3 iste vrste.
trditev: MAT-TEK-SS/dirichletovo-nacelo#primer-1-odgovor
besedilo: »$N = 8 \cdot 2 + 1 = 17$: sedemnajsti kovanec je tretji neke vrste.« -/
theorem primer_1_odgovor : 8 * 2 + 1 = 17 ∧ IsLeast {N | Zagotovo N 8 3} 17 := ⟨rfl, najmanj 8 2⟩

/-! ## Primer 2 -/

/-- Med N izbranimi različnimi cenami od 1 do M sta vedno dve z vsoto v. -/
def ZagotovoVsota (M v N : ℕ) : Prop :=
  ∀ s ⊆ Finset.Icc 1 M, #s = N → ∃ a ∈ s, ∃ b ∈ s, a ≠ b ∧ a + b = v

/-- Primer 2, obrazec: predali so pari {c, 21 − c}, n = 10 jih je; najmanjše število izdelkov je n + 1.
trditev: MAT-TEK-SS/dirichletovo-nacelo#primer-2-obrazec
besedilo: »Predali so pari cen $\{c, 21 - c\}$; $N = n + 1$« -/
theorem primer_2_obrazec :
    IsLeast {N | ZagotovoVsota 20 21 N} (#((Finset.Icc 1 20).image fun c : ℕ => ({c, 21 - c} : Finset ℕ)) + 1) := by
  have h10 : #((Finset.Icc 1 20).image fun c : ℕ => ({c, 21 - c} : Finset ℕ)) = 10 := by decide
  rw [h10]
  constructor
  · intro s hs hN
    obtain ⟨a, ha, b, hb, hab, h⟩ := exists_ne_map_eq_of_card_lt_of_maps_to (s := s)
      (t := Finset.Icc 1 10) (f := fun c => min c (21 - c)) (by rw [hN]; simp)
      (fun c hc => by have := Finset.mem_Icc.mp (hs hc); simp only [Finset.coe_Icc, Set.mem_Icc]; omega)
    have h1 := Finset.mem_Icc.mp (hs ha)
    have h2 := Finset.mem_Icc.mp (hs hb)
    exact ⟨a, ha, b, hb, hab, by omega⟩
  · intro N hN
    by_contra h
    obtain ⟨a, ha, b, hb, hab, h'⟩ := hN (Finset.Icc 1 N) (Finset.Icc_subset_Icc le_rfl (by omega)) (by simp)
    have h1 := Finset.mem_Icc.mp ha
    have h2 := Finset.mem_Icc.mp hb
    omega

/-- Primer 2, korak 1: pari {1, 20}, {2, 19}, …, {10, 11} imajo vsoto 21, pokrijejo vse cene od 1 do 20 in jih je 10.
trditev: MAT-TEK-SS/dirichletovo-nacelo#primer-2-pari
besedilo: »Cene združimo v pare z vsoto $21$: $\{1, 20\}$, $\{2, 19\}$, …, $\{10, 11\}$. Predalov je $n = 10$.« -/
theorem primer_2_pari :
    #((Finset.Icc 1 10).image fun c : ℕ => ({c, 21 - c} : Finset ℕ)) = 10 ∧
      ((Finset.Icc 1 10).biUnion fun c : ℕ => ({c, 21 - c} : Finset ℕ)) = Finset.Icc 1 20 ∧
      ∀ c ∈ Finset.Icc 1 10, c + (21 - c) = 21 := by
  decide

example := primer_2_pari.2.2 1 (by decide)

/-- Primer 2, korak 2: med 11 izdelki s cenami od 1 do 20 sta vedno dva z vsoto 21.
trditev: MAT-TEK-SS/dirichletovo-nacelo#primer-2-enajst
besedilo: »Če izbereš $11$ izdelkov, sta dva v istem paru, zato skupaj staneta $21$ €.« -/
theorem primer_2_enajst (s : Finset ℕ) (hs : s ⊆ Finset.Icc 1 20) (h : #s = 11) :
    ∃ a ∈ s, ∃ b ∈ s, a ≠ b ∧ a + b = 21 := by
  have := primer_2_obrazec.1
  have h10 : #((Finset.Icc 1 20).image fun c : ℕ => ({c, 21 - c} : Finset ℕ)) = 10 := by decide
  rw [h10] at this
  exact this s hs h

example := primer_2_enajst (Finset.Icc 1 11) (by decide) (by decide)

/-- Primer 2, korak 3: med cenami od 1 do 10 je največja vsota dveh različnih 10 + 9 = 19, zato 10 izdelkov ne zadošča.
trditev: MAT-TEK-SS/dirichletovo-nacelo#primer-2-deset
besedilo: »Deset ni dovolj: izdelki od $1$ € do $10$ € dajo največjo vsoto dveh $10 + 9 = 19$ €.« -/
theorem primer_2_deset :
    ¬ ZagotovoVsota 20 21 10 ∧ 10 + 9 = 19 ∧
      IsGreatest {v | ∃ a ∈ Finset.Icc 1 10, ∃ b ∈ Finset.Icc 1 10, a ≠ b ∧ a + b = v} 19 := by
  refine ⟨fun h => ?_, rfl, ⟨10, by decide, 9, by decide, by decide, rfl⟩, ?_⟩
  · obtain ⟨a, ha, b, hb, hab, h'⟩ := h (Finset.Icc 1 10) (by decide) (by decide)
    rw [Finset.mem_Icc] at ha hb
    omega
  · rintro v ⟨a, ha, b, hb, hab, rfl⟩
    rw [Finset.mem_Icc] at ha hb
    omega

/-! ## Primer 3 -/

/-- Delna vsota S_j = a₁ + … + a_j. -/
def S (a : ℕ → ℤ) (j : ℕ) : ℤ := ∑ k ∈ Finset.Icc 1 j, a k

/-- Primer 3, obrazec: za i < j je S_j − S_i = a_{i+1} + … + a_j.
trditev: MAT-TEK-SS/dirichletovo-nacelo#delne-vsote
besedilo: »Delne vsote $S_j = a_1 + \dots + a_j$ in $S_j - S_i = a_{i+1} + \dots + a_j$; predali so ostanki pri deljenju z $10$« -/
theorem delne_vsote (a : ℕ → ℤ) {i j : ℕ} (h : i < j) : S a j - S a i = ∑ k ∈ Finset.Icc (i + 1) j, a k := by
  have e : ∀ m, Finset.Icc 1 m = Finset.Ico 1 (m + 1) := fun m => by ext; simp [Finset.mem_Icc]
  have e' : Finset.Icc (i + 1) j = Finset.Ico (i + 1) (j + 1) := by ext; simp [Finset.mem_Icc]
  rw [S, S, e, e, e', sub_eq_iff_eq_add', Finset.sum_Ico_consecutive _ (by omega) (by omega)]

example := delne_vsote (fun k => (k : ℤ)) (i := 1) (j := 7) (by norm_num)

/-- Primer 3, korak 3: če nobena od 10 delnih vsot nima ostanka 0, so ostanki med 1 in 9 in imata dve vsoti S_i, S_j, i < j,
enak ostanek.
trditev: MAT-TEK-SS/dirichletovo-nacelo#primer-3-ostanki
besedilo: »Sicer ima vseh $10$ vsot ostanke med $1$ in $9$. To je $10$ predmetov v $9$ predalih, zato imata neki $S_i$ in $S_j$, $i < j$, enak ostanek.« -/
theorem primer_3_ostanki (a : ℕ → ℤ) (h : ∀ j ∈ Finset.Icc 1 10, S a j % 10 ≠ 0) :
    (∀ j ∈ Finset.Icc 1 10, 1 ≤ S a j % 10 ∧ S a j % 10 ≤ 9) ∧
      ∃ i ∈ Finset.Icc 1 10, ∃ j ∈ Finset.Icc 1 10, i < j ∧ S a i % 10 = S a j % 10 := by
  have h9 : ∀ j ∈ Finset.Icc 1 10, 1 ≤ S a j % 10 ∧ S a j % 10 ≤ 9 := fun j hj => by have := h j hj; omega
  refine ⟨h9, ?_⟩
  obtain ⟨i, hi, j, hj, hij, he⟩ := exists_ne_map_eq_of_card_lt_of_maps_to (s := Finset.Icc 1 10)
    (t := Finset.Icc (1 : ℤ) 9) (f := fun j => S a j % 10) (by simp) (fun j hj => by simpa using h9 j hj)
  rcases lt_or_gt_of_ne hij with hl | hl
  · exact ⟨i, hi, j, hj, hl, he⟩
  · exact ⟨j, hj, i, hi, hl, he.symm⟩

example := primer_3_ostanki (fun k => if k = 1 then 1 else 0) (by decide)

/-- Primer 3 in uvod: med 10 zaporednimi računi (cela števila centov) so eden ali več zaporednih a_{i+1}, …, a_j
z vsoto, deljivo z 10.
trditev: MAT-TEK-SS/dirichletovo-nacelo#primer-3
besedilo: »med njimi vedno najdeš enega ali več zaporednih računov, katerih skupni znesek ima na zadnjem mestu ničlo« -/
theorem primer_3 (a : ℕ → ℤ) : ∃ i j, i < j ∧ j ≤ 10 ∧ (10 : ℤ) ∣ ∑ k ∈ Finset.Icc (i + 1) j, a k := by
  by_cases h : ∀ j ∈ Finset.Icc 1 10, S a j % 10 ≠ 0
  · obtain ⟨-, i, hi, j, hj, hij, he⟩ := primer_3_ostanki a h
    refine ⟨i, j, hij, (Finset.mem_Icc.mp hj).2, ?_⟩
    rw [← delne_vsote a hij]; omega
  · push Not at h
    obtain ⟨j, hj, h0⟩ := h
    rw [Finset.mem_Icc] at hj
    exact ⟨0, j, by omega, hj.2, Int.dvd_of_emod_eq_zero h0⟩

/-- Primer 3, korak 4: vsoti z enakim ostankom imata razliko, deljivo z 10, in ta je a_{i+1} + … + a_j.
trditev: MAT-TEK-SS/dirichletovo-nacelo#primer-3-razlika
besedilo: »Razlika vsot z enakim ostankom je deljiva z $10$, ta razlika pa je ravno $a_{i+1} + \dots + a_j$.« -/
theorem primer_3_razlika (a : ℕ → ℤ) {i j : ℕ} (hij : i < j) (h : S a i % 10 = S a j % 10) :
    (10 : ℤ) ∣ S a j - S a i ∧ S a j - S a i = ∑ k ∈ Finset.Icc (i + 1) j, a k :=
  ⟨by omega, delne_vsote a hij⟩

example := primer_3_razlika (fun _ => 1) (i := 0) (j := 10) (by norm_num) (by decide)

/-- Računi iz številskega zgleda (v centih). -/
def racuni (j : ℕ) : ℤ := [0, 237, 148, 409, 512, 356, 91, 274, 184, 625, 718].getD j 0

/-- Primer 3, tabela: delne vsote in njihovi ostanki pri deljenju z 10.
trditev: MAT-TEK-SS/dirichletovo-nacelo#primer-3-tabela
besedilo: »| $10$ | $718$ | $3554$ | $4$ |« -/
theorem primer_3_tabela :
    (List.range' 1 10).map (S racuni) = [237, 385, 794, 1306, 1662, 1753, 2027, 2211, 2836, 3554] ∧
      ((List.range' 1 10).map fun j => S racuni j % 10) = [7, 5, 4, 6, 2, 3, 7, 1, 6, 4] := by
  decide

/-- Primer 3, korak 6: ostanek 7 se ponovi pri S₁ in S₇; S₇ − S₁ = 2027 − 237 = 1790 in to je vsota računov 2 do 7
(1790 centov = 17,90 €).
trditev: MAT-TEK-SS/dirichletovo-nacelo#primer-3-zgled
besedilo: »Ostanek $7$ se ponovi pri $S_1$ in $S_7$: $S_7 - S_1 = 2027 - 237 = 1790$. Računi od drugega do sedmega skupaj stanejo $17{,}90$ €.« -/
theorem primer_3_zgled :
    S racuni 1 % 10 = 7 ∧ S racuni 7 % 10 = 7 ∧ S racuni 7 - S racuni 1 = 2027 - 237 ∧ (2027 : ℤ) - 237 = 1790 ∧
      ∑ k ∈ Finset.Icc 2 7, racuni k = 1790 ∧ (1790 : ℚ) / 100 = 17.90 :=
  ⟨by decide, by decide, by decide, by norm_num, by decide, by norm_num⟩

/-! ## Primer 4 -/

/-- Primer 4, obrazec: zagotovljeno število računov z enakim zneskom je g = ⌈N/n⌉ (n > 0).
trditev: MAT-TEK-SS/dirichletovo-nacelo#primer-4-obrazec
besedilo: »$g = \left\lceil \dfrac{N}{n} \right\rceil$« -/
theorem primer_4_obrazec {n : ℕ} (hn : 0 < n) (N g : ℕ) :
    IsGreatest {k | Zagotovo N n k} g ↔ g = ⌈(N : ℚ) / n⌉₊ :=
  ⟨fun h => h.unique (posploseno hn N).2, fun h => h ▸ (posploseno hn N).2⟩

example := primer_4_obrazec (n := 20) (by norm_num) 100 5

/-- Primer 4, korak 1: možnih zneskov (cela števila od 1 do 20) je 20.
trditev: MAT-TEK-SS/dirichletovo-nacelo#primer-4-predali
besedilo: »Predali so možni zneski: $n = 20$.« -/
theorem primer_4_predali : #(Finset.Icc 1 20) = 20 := by decide

/-- Primer 4: ⌈100/20⌉ = 5; šest ni zagotovljenih, ker je po 5 računov z vsakim od 20 zneskov natanko 100 računov.
trditev: MAT-TEK-SS/dirichletovo-nacelo#primer-4-odgovor
besedilo: »$g = \left\lceil \frac{100}{20} \right\rceil = 5$. Šest ni zagotovljenih: po $5$ računov z vsakim od $20$ zneskov je natanko $100$ računov in noben znesek se ne pojavi šestkrat.« -/
theorem primer_4_odgovor :
    ⌈(100 : ℚ) / 20⌉₊ = 5 ∧ Zagotovo 100 20 5 ∧ ¬ Zagotovo 100 20 6 ∧ 20 * 5 = 100 ∧
      ∃ f : Fin 100 → Fin 20, ∀ y, vPredalu f y = 5 ∧ ¬ 6 ≤ vPredalu f y := by
  refine ⟨by norm_num, (zagotovo_iff 100 20 4).mpr (by norm_num),
    fun h => absurd ((zagotovo_iff 100 20 5).mp h) (by norm_num), rfl,
    fun i => ⟨i.val % 20, Nat.mod_lt _ (by norm_num)⟩, by decide +kernel⟩

/-! ## Pogoste napake, povzetek, drugače -/

/-- Pogoste napake: pri 12 kupcih in 12 mesecih so lahko vsi meseci različni; ponovitev je zagotovljena natanko za N > n.
trditev: MAT-TEK-SS/dirichletovo-nacelo#napaka-toliko-kot-predalov
besedilo: »Pri $12$ kupcih in $12$ mesecih imajo lahko vsi rojstni dan v različnih mesecih. Načelo zahteva $N > n$.« -/
theorem napaka_toliko_kot_predalov :
    (∃ f : Fin 12 → Fin 12, Function.Injective f) ∧ ∀ N n : ℕ, Zagotovo N n 2 ↔ N > n :=
  ⟨⟨id, Function.injective_id⟩, fun N n => by rw [zagotovo_iff N n 1, mul_one]⟩

/-- Pogoste napake: 9/4 = 2,25, zagotovljeno število je ⌈2,25⌉ = 3, ne 2.
trditev: MAT-TEK-SS/dirichletovo-nacelo#napaka-celi-del
besedilo: »Pri $9$ kovancih v $4$ žepih je $\frac{9}{4} = 2{,}25$. Zagotovljeno število je $\lceil 2{,}25 \rceil = 3$, ne $2$.« -/
theorem napaka_celi_del :
    (9 : ℚ) / 4 = 2.25 ∧ ⌈(2.25 : ℚ)⌉₊ = 3 ∧ IsGreatest {k | Zagotovo 9 4 k} 3 ∧ ¬ IsGreatest {k | Zagotovo 9 4 k} 2 := by
  have h : IsGreatest {k | Zagotovo 9 4 k} 3 := zagotovljeno (m := 2) (by norm_num) (by norm_num)
  refine ⟨by norm_num, ?_, h, fun h' => absurd (h'.unique h) (by norm_num)⟩
  rw [Nat.ceil_eq_iff (by norm_num)]; norm_num

/-- Pogoste napake: dve različni sodi ceni (npr. 2 in 4) nimata nujno vsote 21.
trditev: MAT-TEK-SS/dirichletovo-nacelo#napaka-soda-liha
besedilo: »dve sodi ceni nimata nujno vsote $21$.« -/
theorem napaka_soda_liha : ∃ a ∈ Finset.Icc 1 20, ∃ b ∈ Finset.Icc 1 20, a ≠ b ∧ Even a ∧ Even b ∧ a + b ≠ 21 :=
  ⟨2, by decide, 4, by decide, by decide, by decide, by decide, by decide⟩

/-- Povzetek: Dirichletovo načelo: če je N > n, ima neki predal vsaj 2 predmeta.
trditev: MAT-TEK-SS/dirichletovo-nacelo#povzetek-nacelo
besedilo: »Dirichletovo načelo: če je $N$ predmetov v $n$ predalih in $N > n$, ima neki predal vsaj $2$ predmeta.« -/
theorem povzetek_nacelo {N n : ℕ} (h : N > n) (f : Fin N → Fin n) : ∃ y, 2 ≤ vPredalu f y :=
  (zagotovo_iff N n 1).mpr (by omega) f

example := povzetek_nacelo (N := 5) (n := 4) (by norm_num) (fun i => ⟨i.val % 4, Nat.mod_lt _ (by norm_num)⟩)

/-- Povzetek: posplošeno načelo (n > 0).
trditev: MAT-TEK-SS/dirichletovo-nacelo#povzetek-posploseno
besedilo: »Posplošeno: neki predal ima vsaj $\left\lceil \frac{N}{n} \right\rceil$ predmetov.« -/
theorem povzetek_posploseno {n : ℕ} (hn : 0 < n) (N : ℕ) (f : Fin N → Fin n) :
    ∃ y, ⌈(N : ℚ) / n⌉₊ ≤ vPredalu f y := (posploseno hn N).1 f

example := povzetek_posploseno (n := 4) (by norm_num) 5 (fun i => ⟨i.val % 4, Nat.mod_lt _ (by norm_num)⟩)

/-- Povzetek: m + 1 predmetov v istem predalu je zagotovljenih natanko pri vsaj n · m + 1 predmetih.
trditev: MAT-TEK-SS/dirichletovo-nacelo#povzetek-najmanj
besedilo: »Za zagotovljenih $m + 1$ predmetov v istem predalu potrebuješ najmanj $n \cdot m + 1$ predmetov; manj ne zadošča zaradi enakomerne razporeditve.« -/
theorem povzetek_najmanj (N n m : ℕ) : Zagotovo N n (m + 1) ↔ n * m + 1 ≤ N := zagotovo_iff N n m

/-- Z analogijo: 13/4 = 3,25; če štirje žepi skupaj vsebujejo 13 kovancev, ima neki žep vsaj 3,25, torej vsaj 4 kovance.
trditev: MAT-TEK-SS/dirichletovo-nacelo#povprecje-zepov
besedilo: »Neki žep ima vsaj $3{,}25$ kovanca, in ker je število kovancev celo, vsaj $4$.« -/
theorem povprecje_zepov : (13 : ℚ) / 4 = 3.25 ∧
    ∀ f : Fin 13 → Fin 4, ∃ y, (3.25 : ℚ) ≤ vPredalu f y ∧ 4 ≤ vPredalu f y := by
  refine ⟨by norm_num, fun f => ?_⟩
  obtain ⟨y, hy⟩ := (zagotovo_iff 13 4 3).mpr (by norm_num) f
  have : (4 : ℚ) ≤ vPredalu f y := by exact_mod_cast hy
  exact ⟨y, by linarith, hy⟩

/-- Nogavice: tri nogavice dveh barv dajo par iste barve.
trditev: MAT-TEK-SS/dirichletovo-nacelo#nogavice
besedilo: »Tri vzete na slepo dajo zagotovo par iste barve: $2$ barvi sta predala.« -/
theorem nogavice (f : Fin 3 → Fin 2) : ∃ i j, i ≠ j ∧ f i = f j := golobnjak (by norm_num) f

/-- Kupci in rojstni dnevi: med 367 kupci imata dva isti dan (dni je 366).
trditev: MAT-TEK-SS/dirichletovo-nacelo#rojstni-dnevi
besedilo: »Med $367$ kupci imata vsaj dva rojstni dan na isti dan, saj ima leto največ $366$ dni.« -/
theorem rojstni_dnevi (f : Fin 367 → Fin 366) : ∃ i j, i ≠ j ∧ f i = f j := golobnjak (by norm_num) f

/-- Vračilo drobiža: 13 kovancev v 6 predalčkih da predalček z vsaj 3, ⌈13/6⌉ = 3.
trditev: MAT-TEK-SS/dirichletovo-nacelo#drobiz
besedilo: »Kdor vanje na slepo vrže $13$ kovancev, ima v nekem predalčku zagotovo vsaj $3$, ker je $\lceil \frac{13}{6} \rceil = 3$.« -/
theorem drobiz : (∀ f : Fin 13 → Fin 6, ∃ y, 3 ≤ vPredalu f y) ∧ ⌈(13 : ℚ) / 6⌉₊ = 3 := by
  refine ⟨(zagotovo_iff 13 6 2).mpr (by norm_num), ?_⟩
  rw [Nat.ceil_eq_iff (by norm_num)]; norm_num

/-! ## Preveri se -/

/-- Preveri se: 13 kupcev v 12 mesecih: 13 > 12, dva imata isti mesec.
trditev: MAT-TEK-SS/dirichletovo-nacelo#kviz-meseci
besedilo: »$13$ kupcev v $12$ mesecih: ker je $13 > 12$, imata dva kupca isti mesec.« -/
theorem kviz_meseci : 13 > 12 ∧ ∀ f : Fin 13 → Fin 12, ∃ i j, i ≠ j ∧ f i = f j :=
  ⟨by norm_num, fun f => golobnjak (by norm_num) f⟩

/-- Preveri se: zagotovljena števila ⌈5/4⌉ = 2, ⌈7/3⌉ = 3, ⌈20/6⌉ = 4, ⌈9/2⌉ = 5.
trditev: MAT-TEK-SS/dirichletovo-nacelo#kviz-razvrsti
besedilo: »Zagotovljena števila so $\lceil \frac{5}{4} \rceil = 2$, $\lceil \frac{7}{3} \rceil = 3$, $\lceil \frac{20}{6} \rceil = 4$ in $\lceil \frac{9}{2} \rceil = 5$.« -/
theorem kviz_razvrsti :
    (⌈(5 : ℚ) / 4⌉₊ = 2 ∧ ⌈(7 : ℚ) / 3⌉₊ = 3 ∧ ⌈(20 : ℚ) / 6⌉₊ = 4 ∧ ⌈(9 : ℚ) / 2⌉₊ = 5) ∧
      IsGreatest {k | Zagotovo 5 4 k} 2 ∧ IsGreatest {k | Zagotovo 7 3 k} 3 ∧ IsGreatest {k | Zagotovo 20 6 k} 4 ∧
      IsGreatest {k | Zagotovo 9 2 k} 5 := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, zagotovljeno (by norm_num) (by norm_num), zagotovljeno (by norm_num) (by norm_num),
    zagotovljeno (by norm_num) (by norm_num), zagotovljeno (by norm_num) (by norm_num)⟩ <;>
  · rw [Nat.ceil_eq_iff (by norm_num)]; norm_num

/-- Preveri se: pri cenah od 1 do 21 in vsoti 22 je predalov 11 (pari in {11}); 11 izdelkov (1 do 11) še ne zadošča,
najmanjše število je 12.
trditev: MAT-TEK-SS/dirichletovo-nacelo#kviz-vsota-22
besedilo: »Pari $\{1, 21\}$, …, $\{10, 12\}$ in sama cena $11$ € dajo $11$ predalov. Z $11$ izdelki gre še $1$ € do $11$ €, dvanajsti pa zapre par.« -/
theorem kviz_vsota_22 :
    #((Finset.Icc 1 21).image fun c : ℕ => ({c, 22 - c} : Finset ℕ)) = 11 ∧
      (¬ ∃ a ∈ Finset.Icc 1 11, ∃ b ∈ Finset.Icc 1 11, a ≠ b ∧ a + b = 22) ∧ IsLeast {N | ZagotovoVsota 21 22 N} 12 := by
  refine ⟨by decide, by decide, ?_, ?_⟩
  · intro s hs hN
    obtain ⟨a, ha, b, hb, hab, h⟩ := exists_ne_map_eq_of_card_lt_of_maps_to (s := s)
      (t := Finset.Icc 1 11) (f := fun c => min c (22 - c)) (by rw [hN]; simp)
      (fun c hc => by have := Finset.mem_Icc.mp (hs hc); simp only [Finset.coe_Icc, Set.mem_Icc]; omega)
    have h1 := Finset.mem_Icc.mp (hs ha)
    have h2 := Finset.mem_Icc.mp (hs hb)
    exact ⟨a, ha, b, hb, hab, by omega⟩
  · intro N hN
    by_contra h
    obtain ⟨a, ha, b, hb, hab, h'⟩ := hN (Finset.Icc 1 N) (Finset.Icc_subset_Icc le_rfl (by omega)) (by simp)
    have h1 := Finset.mem_Icc.mp ha
    have h2 := Finset.mem_Icc.mp hb
    omega

/-- Preveri se: za 3 kovance v nekem od 5 predalov jih je treba 5 · 2 + 1 = 11, že jih je 9 (2 + 2 + 2 + 2 + 1), torej še
11 − 9 = 2; pri tej začetni postavitvi natanko x ≥ 2 dodanih kovancev zagotovi trojico.
trditev: MAT-TEK-SS/dirichletovo-nacelo#kviz-se-dva
besedilo: »Za zagotovljene $3$ v $5$ predalih potrebuješ $5 \cdot 2 + 1 = 11$ kovancev, torej še $11 - 9 = 2$.« -/
theorem kviz_se_dva :
    5 * 2 + 1 = 11 ∧ IsLeast {N | Zagotovo N 5 3} 11 ∧ 11 - 9 = 2 ∧
      IsLeast {x : ℕ | ∀ d : Fin 5 → ℕ, ∑ y, d y = x → ∃ y, 3 ≤ (![2, 2, 2, 2, 1] : Fin 5 → ℕ) y + d y} 2 := by
  refine ⟨rfl, najmanj 5 2, rfl, ?_, ?_⟩
  · intro d hd
    by_contra h
    push Not at h
    have h0 := h 0; have h1 := h 1; have h2 := h 2; have h3 := h 3; have h4 := h 4
    simp [Fin.sum_univ_five] at hd h0 h1 h2 h3 h4
    omega
  · intro x hx
    by_contra h
    have hx' : x = 0 ∨ x = 1 := by omega
    rcases hx' with rfl | rfl
    · obtain ⟨y, hy⟩ := hx (fun _ => 0) (by simp)
      revert hy; revert y; decide
    · obtain ⟨y, hy⟩ := hx (![0, 0, 0, 0, 1]) (by decide)
      revert hy; revert y; decide

/-- Preveri se: za 4 kupce z rojstnim dnevom na isti dan v tednu je najmanj 7 · 3 + 1 = 22 kupcev.
trditev: MAT-TEK-SS/dirichletovo-nacelo#kviz-teden
besedilo: »$N = n \cdot m + 1 = 7 \cdot 3 + 1 = 22$.« -/
theorem kviz_teden : 7 * 3 + 1 = 22 ∧ IsLeast {N | Zagotovo N 7 4} 22 := ⟨rfl, najmanj 7 3⟩

/-- Preveri se (napačen odgovor 21): z 21 kupci gre še po 3 na vsak dan v tednu.
trditev: MAT-TEK-SS/dirichletovo-nacelo#kviz-teden-21
besedilo: »Z $21$ kupci gre še razporeditev po $3$ na vsak dan v tednu.« -/
theorem kviz_teden_21 : ∃ f : Fin 21 → Fin 7, ∀ y, vPredalu f y = 3 :=
  ⟨fun i => ⟨i.val % 7, Nat.mod_lt _ (by norm_num)⟩, by decide⟩

end Evklid.Lekcije.MAT_TEK_SS.DirichletovoNacelo
