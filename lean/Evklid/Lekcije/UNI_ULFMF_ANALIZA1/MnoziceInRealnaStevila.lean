/-
vir: content/lessons/UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila.md
sha256: 86d9a909962193780ebe1d1ebc445be15a6f4f8742332efd9a07f76e3d54971a
Model: množice so `Set ℝ`, supremum je `IsLUB A M` (najmanjša zgornja meja), infimum `IsGLB`, maksimum/minimum `IsGreatest`/`IsLeast`, navzgor
omejena `BddAbove`. ℕ v lekciji se začne z 1: `Np` je množica realnih števil n z n ≥ 1, členi so indeksirani z n ≥ 1 (`An`, `Rn`, `S2`). V ℚ se
supremum meri z `IsLUB` v ℚ. »≈« je dokazan z mejo napake.
Ni v Leanu: zgodbe (vrstica napredka, algoritma), slika s steno, domine, recepti in navodila, seznam za izpit, aksiom o polnosti je v Mathlibu izrek
o ℝ (tu je naveden, ne utemeljen), enakovrednost indukcije in dobre urejenosti (dokazana je indukcija iz najmanjšega elementa in krepka indukcija).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFMF_ANALIZA1.MnoziceInRealnaStevila

open Set

/-- Naravna števila 1, 2, 3, … kot podmnožica ℝ. -/
def Np : Set ℝ := {x | ∃ n : ℕ, 1 ≤ n ∧ x = n}

/-- {1/n : n ∈ ℕ}. -/
def Rn : Set ℝ := {x | ∃ n : ℕ, 1 ≤ n ∧ x = 1 / n}

/-- {1 − 1/n : n ∈ ℕ}. -/
def An : Set ℝ := {x | ∃ n : ℕ, 1 ≤ n ∧ x = 1 - 1 / n}

/-- pomozno -/
theorem sup_eps {A : Set ℝ} {M : ℝ} : IsLUB A M ↔ (∀ a ∈ A, a ≤ M) ∧ ∀ ε > 0, ∃ a ∈ A, a > M - ε := by
  constructor
  · intro h
    refine ⟨fun a ha => h.1 ha, fun ε he => ?_⟩
    obtain ⟨a, ha, k, -⟩ := h.exists_between (sub_lt_self M he)
    exact ⟨a, ha, k⟩
  · rintro ⟨h, k⟩
    refine ⟨fun a ha => h a ha, fun b hb => ?_⟩
    by_contra c
    obtain ⟨a, ha, l⟩ := k (M - b) (sub_pos.2 (not_le.1 c))
    have := hb ha
    linarith

/-- pomozno -/
theorem inf_eps {A : Set ℝ} {m : ℝ} : IsGLB A m ↔ (∀ a ∈ A, a ≥ m) ∧ ∀ ε > 0, ∃ a ∈ A, a < m + ε := by
  constructor
  · intro h
    refine ⟨fun a ha => h.1 ha, fun ε he => ?_⟩
    obtain ⟨a, ha, -, k⟩ := h.exists_between (lt_add_of_pos_right m he)
    exact ⟨a, ha, k⟩
  · rintro ⟨h, k⟩
    refine ⟨fun a ha => h a ha, fun b hb => ?_⟩
    by_contra c
    obtain ⟨a, ha, l⟩ := k (b - m) (sub_pos.2 (not_le.1 c))
    have := hb ha
    linarith

/-- pomozno -/
theorem arh (x : ℝ) : ∃ n : ℕ, 1 ≤ n ∧ x < n := by
  obtain ⟨n, h⟩ := exists_nat_gt (max x 0)
  refine ⟨n, ?_, (le_max_left _ _).trans_lt h⟩
  have : (0 : ℝ) < n := (le_max_right _ _).trans_lt h
  exact_mod_cast this

/-- pomozno -/
theorem pn {n : ℕ} (h : 1 ≤ n) : (0 : ℝ) < n := by exact_mod_cast h

/-- pomozno -/
theorem p1 {n : ℕ} (h : 1 ≤ n) : (0 : ℝ) < 1 / n ∧ (1 : ℝ) / n ≤ 1 :=
  ⟨one_div_pos.2 (pn h), (div_le_one (pn h)).2 (by exact_mod_cast h)⟩

/-- pomozno -/
theorem np_brez : ¬ BddAbove Np := fun ⟨M, h⟩ => by
  obtain ⟨n, h1, h2⟩ := arh M
  exact absurd (h ⟨n, h1, rfl⟩) (not_le.2 h2)

/-- pomozno -/
theorem ena_eps {n : ℕ} (h : 1 ≤ n) {ε : ℝ} (he : 0 < ε) : (1 - 1 / (n : ℝ) > 1 - ε ↔ 1 / (n : ℝ) < ε) ∧ (1 / (n : ℝ) < ε ↔ (n : ℝ) > 1 / ε) := by
  refine ⟨by constructor <;> intro k <;> linarith, ?_⟩
  rw [gt_iff_lt, one_div_lt (pn h) he]

/-- pomozno -/
theorem rn_inf : IsGLB Rn 0 := inf_eps.2 ⟨by rintro _ ⟨n, h, rfl⟩; exact (p1 h).1.le, fun ε he => by
  obtain ⟨n, h1, h2⟩ := arh (1 / ε)
  exact ⟨_, ⟨n, h1, rfl⟩, by rw [zero_add]; exact (ena_eps h1 he).2.2 h2⟩⟩

/-- pomozno -/
theorem an_sup : IsLUB An 1 := sup_eps.2 ⟨by rintro _ ⟨n, h, rfl⟩; linarith [(p1 h).1], fun ε he => by
  obtain ⟨n, h1, h2⟩ := arh (1 / ε)
  exact ⟨_, ⟨n, h1, rfl⟩, (ena_eps h1 he).1.2 ((ena_eps h1 he).2.2 h2)⟩⟩

/-- pomozno -/
theorem an_ne : (1 : ℝ) ∉ An := by rintro ⟨n, h, e⟩; linarith [(p1 h).1]

/-- pomozno -/
theorem brez_max {A : Set ℝ} {M : ℝ} (h : IsLUB A M) (k : M ∉ A) : ¬ ∃ m, IsGreatest A m := fun ⟨_, hm⟩ => k (hm.isLUB.unique h ▸ hm.1)

/-- pomozno -/
theorem brez_min {A : Set ℝ} {M : ℝ} (h : IsGLB A M) (k : M ∉ A) : ¬ ∃ m, IsLeast A m := fun ⟨_, hm⟩ => k (hm.isGLB.unique h ▸ hm.1)

/-- pomozno -/
theorem ico : IsLUB (Ico (0 : ℝ) 1) 1 ∧ (1 : ℝ) ∉ Ico (0 : ℝ) 1 := ⟨isLUB_Ico one_pos, by simp⟩

/-- pomozno -/
theorem poln {A : Set ℝ} (h : A.Nonempty) (k : BddAbove A) : ∃ s, IsLUB A s := ⟨_, isLUB_csSup h k⟩

/-- pomozno -/
theorem q_brez : ¬ ∃ s : ℚ, IsLUB {x : ℚ | x ^ 2 < 2} s := by
  rintro ⟨q, h⟩
  have h1 : (1 : ℚ) ≤ q := h.1 (by norm_num)
  have ir : (q : ℝ) ≠ √2 := fun e => irrational_sqrt_two ⟨q, e⟩
  have q0 : (0 : ℝ) < q := by exact_mod_cast one_pos.trans_le h1
  rcases lt_or_gt_of_ne ir with k | k
  · obtain ⟨r, a, b⟩ := exists_rat_btwn k
    have : (r : ℝ) ^ 2 < 2 := (Real.lt_sqrt (q0.trans a).le).1 b
    have := h.1 (show r ^ 2 < 2 by exact_mod_cast this)
    exact absurd this (not_le.2 (by exact_mod_cast a))
  · obtain ⟨r, a, b⟩ := exists_rat_btwn k
    have r0 : (0 : ℝ) < r := (Real.sqrt_pos.2 two_pos).trans a
    have := h.2 (show r ∈ upperBounds {x : ℚ | x ^ 2 < 2} from fun x hx => by
      have hx : x ^ 2 < 2 := hx
      have : (x : ℝ) < √2 := Real.lt_sqrt_of_sq_lt (by exact_mod_cast hx)
      exact_mod_cast (this.trans a).le)
    exact absurd this (not_le.2 (by exact_mod_cast b))

/-- pomozno -/
theorem r_sup : IsLUB {x : ℝ | x ^ 2 < 2} √2 := by
  refine sup_eps.2 ⟨fun a ha => (Real.lt_sqrt_of_sq_lt ha).le, fun ε he => ?_⟩
  have p := Real.sqrt_pos.2 (two_pos : (0 : ℝ) < 2)
  obtain ⟨r, a, b⟩ := exists_between (show max 0 (√2 - ε) < √2 from max_lt p (by linarith))
  exact ⟨r, (Real.lt_sqrt ((le_max_left _ _).trans a.le)).1 b, (le_max_right _ _).trans_lt a⟩

/-- Racionalna množica {x ∈ ℚ : x² < 2} ima v ℝ supremum √2.
pomozno -/
theorem rq_sup : IsLUB {x : ℝ | ∃ q : ℚ, q ^ 2 < 2 ∧ x = q} √2 := by
  refine sup_eps.2 ⟨?_, fun ε he => ?_⟩
  · rintro _ ⟨q, h, rfl⟩; exact (Real.lt_sqrt_of_sq_lt (by exact_mod_cast h)).le
  · have p := Real.sqrt_pos.2 (two_pos : (0 : ℝ) < 2)
    obtain ⟨r, a, b⟩ := exists_rat_btwn (show max 0 (√2 - ε) < √2 from max_lt p (by linarith))
    exact ⟨r, ⟨r, by exact_mod_cast (Real.lt_sqrt ((le_max_left _ _).trans a.le)).1 b, rfl⟩, (le_max_right _ _).trans_lt a⟩

/-- Število √2, odrezano na n decimalk: 1; 1,4; 1,41; 1,414; … -/
noncomputable def dec (n : ℕ) : ℚ := (⌊√2 * 10 ^ n⌋ : ℚ) / 10 ^ n

/-- pomozno -/
theorem dec_le (n : ℕ) : (dec n : ℝ) ≤ √2 ∧ √2 < dec n + 1 / 10 ^ n := by
  have p : (0 : ℝ) < 10 ^ n := by positivity
  have a := Int.floor_le (√2 * 10 ^ n)
  have b := Int.lt_floor_add_one (√2 * 10 ^ n)
  unfold dec
  push_cast
  constructor
  · rwa [div_le_iff₀ p]
  · rwa [← add_div, lt_div_iff₀ p]

/-- Decimalni približki naraščajo proti √2; med ulomki nimajo najmanjše meje.
pomozno -/
theorem koren_dec : Monotone dec ∧ (∀ n, dec n ^ 2 < 2) ∧ IsLUB (Set.range fun n => (dec n : ℝ)) √2 ∧ ¬ ∃ s : ℚ, IsLUB (Set.range dec) s := by
  have lub : IsLUB (Set.range fun n => (dec n : ℝ)) √2 := by
    refine ⟨?_, fun u hu => ?_⟩
    · rintro _ ⟨n, rfl⟩; exact (dec_le n).1
    · by_contra h
      push Not at h
      obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (sub_pos.2 h) (by norm_num : (1 / 10 : ℝ) < 1)
      have := hu ⟨n, rfl⟩
      have k := (dec_le n).2
      simp only at this
      rw [one_div_pow] at hn
      linarith
  have ne : ∀ q : ℚ, (q : ℝ) ≠ √2 := fun q e => irrational_sqrt_two ⟨q, e⟩
  have pos : ∀ n, (0 : ℝ) ≤ dec n := fun n => by
    unfold dec; push_cast
    have : (0 : ℤ) ≤ ⌊√2 * 10 ^ n⌋ := Int.floor_nonneg.2 (by positivity)
    have : (0 : ℝ) ≤ ⌊√2 * 10 ^ n⌋ := by exact_mod_cast this
    positivity
  refine ⟨monotone_nat_of_le_succ fun n => ?_, fun n => ?_, lub, ?_⟩
  · unfold dec
    rw [div_le_div_iff₀ (by positivity) (by positivity), pow_succ]
    have : ⌊√2 * 10 ^ n⌋ * 10 ≤ ⌊√2 * (10 ^ n * 10)⌋ := Int.le_floor.2 (by
      push_cast; nlinarith [Int.floor_le (√2 * 10 ^ n)])
    have : (⌊√2 * 10 ^ n⌋ : ℚ) * 10 ≤ ⌊√2 * (10 ^ n * 10)⌋ := by exact_mod_cast this
    calc (⌊√2 * 10 ^ n⌋ : ℚ) * (10 ^ n * 10) = ⌊√2 * 10 ^ n⌋ * 10 * 10 ^ n := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_right this (by positivity)
  · have := (Real.lt_sqrt (pos n)).1 (lt_of_le_of_ne (dec_le n).1 (ne _))
    exact_mod_cast this
  · rintro ⟨s, h⟩
    refine (ne s) (le_antisymm ?_ (lub.2 ?_))
    · by_contra k
      push Not at k
      obtain ⟨r, a, b⟩ := exists_rat_btwn k
      have : s ≤ r := h.2 (by
        rintro _ ⟨n, rfl⟩
        have := (dec_le n).1.trans a.le
        exact_mod_cast this)
      have : (s : ℝ) ≤ r := by exact_mod_cast this
      linarith
    · rintro _ ⟨n, rfl⟩
      have : dec n ≤ s := h.1 ⟨n, rfl⟩
      show (dec n : ℝ) ≤ s
      exact_mod_cast this

/-- pomozno -/
theorem koren_st : dec 0 = 1 ∧ dec 1 = 1.4 ∧ dec 2 = 1.41 ∧ dec 3 = 1.414 := by
  have k : ∀ (n : ℕ) (z : ℤ), 0 ≤ z → (z : ℝ) ^ 2 ≤ 2 * (10 ^ n) ^ 2 → 2 * (10 ^ n) ^ 2 < ((z : ℝ) + 1) ^ 2 → ⌊√2 * 10 ^ n⌋ = z := by
    intro n z h0 h1 h2
    have h0 : (0 : ℝ) ≤ z := by exact_mod_cast h0
    have e : √2 * 10 ^ n = √(2 * (10 ^ n) ^ 2) := by rw [Real.sqrt_mul (by norm_num), Real.sqrt_sq (by positivity)]
    rw [Int.floor_eq_iff, e]
    exact ⟨Real.le_sqrt_of_sq_le h1, (Real.sqrt_lt' (by linarith)).2 h2⟩
  unfold dec
  rw [k 0 1 (by norm_num) (by norm_num) (by norm_num), k 1 14 (by norm_num) (by norm_num) (by norm_num),
    k 2 141 (by norm_num) (by norm_num) (by norm_num), k 3 1414 (by norm_num) (by norm_num) (by norm_num)]
  norm_num

/-! ## Uvod in razlaga -/

/-- Vrstica napredka: večji delež vedno pride, vsi so pod 1, 1 je najmanjša meja, največjega ni.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#uvod
besedilo: »Največjega deleža ni: za vsakim pride večji. Vsi pa ostanejo pod $1$, in $1$ je med vsemi takimi mejami najmanjša« -/
theorem uvod : (∀ n : ℕ, 2 ≤ n → 1 - 1 / (n : ℝ) < 1 - 1 / ((n + 1 : ℕ) : ℝ)) ∧ (¬ ∃ m, IsGreatest {x : ℝ | ∃ n : ℕ, 2 ≤ n ∧ x = 1 - 1 / n} m) ∧
    (∀ n : ℕ, 2 ≤ n → 1 - 1 / (n : ℝ) < 1) ∧ IsLUB {x : ℝ | ∃ n : ℕ, 2 ≤ n ∧ x = 1 - 1 / n} 1 := by
  have a : ∀ n : ℕ, 2 ≤ n → 1 - 1 / (n : ℝ) < 1 := fun n h => by linarith [(p1 (show 1 ≤ n by omega)).1]
  have s : IsLUB {x : ℝ | ∃ n : ℕ, 2 ≤ n ∧ x = 1 - 1 / n} 1 := sup_eps.2 ⟨by rintro _ ⟨n, h, rfl⟩; exact (a n h).le, fun ε he => by
    obtain ⟨n, h1, h2⟩ := arh (max (1 / ε) 1)
    have h3 : 1 < n := by exact_mod_cast (le_max_right _ _).trans_lt h2
    exact ⟨_, ⟨n, h3, rfl⟩, (ena_eps h1 he).1.2 ((ena_eps h1 he).2.2 ((le_max_left _ _).trans_lt h2))⟩⟩
  refine ⟨fun n h => ?_, brez_max s ?_, a, s⟩
  · have := one_div_lt_one_div_of_lt (pn (show 1 ≤ n by omega)) (show (n : ℝ) < ((n + 1 : ℕ) : ℝ) by push_cast; linarith)
    linarith
  · rintro ⟨n, h, e⟩; linarith [a n h]

example := uvod.1 2 le_rfl
example := uvod.2.2.1 2 le_rfl

/-- Vsa odrezana decimalna števila √2 (`dec n`, n decimalk): rastejo, kvadrati so pod 2, v ℝ imajo supremum √2, med ulomki pa najmanjše meje ni.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#uvod-koren
besedilo: »Števila $1$; $1{,}4$; $1{,}41$; $1{,}414$; ... rastejo in imajo kvadrate pod $2$, a med ulomki ni najmanjše meje nad njimi, ker $\sqrt2$ ni ulomek« -/
theorem uvod_koren : (dec 0 = 1 ∧ dec 1 = 1.4 ∧ dec 2 = 1.41 ∧ dec 3 = 1.414) ∧ ((1 : ℚ) < 1.4 ∧ (1.4 : ℚ) < 1.41 ∧ (1.41 : ℚ) < 1.414) ∧
    Monotone dec ∧ (∀ n, dec n ^ 2 < 2) ∧ IsLUB (Set.range fun n => (dec n : ℝ)) √2 ∧ (¬ ∃ s : ℚ, IsLUB (Set.range dec) s) ∧
    (¬ ∃ s : ℚ, IsLUB {x : ℚ | x ^ 2 < 2} s) ∧ ¬ ∃ q : ℚ, (q : ℝ) = √2 :=
  ⟨koren_st, by norm_num, koren_dec.1, koren_dec.2.1, koren_dec.2.2.1, koren_dec.2.2.2, q_brez, fun ⟨q, h⟩ => irrational_sqrt_two ⟨q, h⟩⟩

/-- Podmnožica, naštevanje in pogoj.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#podmnozica
besedilo: »$A$ je **podmnožica** $B$, $A \subseteq B$, če je vsak element $A$ tudi v $B$« -/
theorem podmnozica (A B : Set ℝ) : A ⊆ B ↔ ∀ a, a ∈ A → a ∈ B := Iff.rfl

example := (podmnozica {1} {1}).1 subset_rfl 1 rfl

/-- Unija.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#unija
besedilo: »unija $A \cup B$: elementi, ki so v $A$ ali v $B$,« -/
theorem unija (A B : Set ℝ) (x : ℝ) : x ∈ A ∪ B ↔ x ∈ A ∨ x ∈ B := Iff.rfl

/-- Presek.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#presek
besedilo: »presek $A \cap B$: elementi, ki so v obeh,« -/
theorem presek (A B : Set ℝ) (x : ℝ) : x ∈ A ∩ B ↔ x ∈ A ∧ x ∈ B := Iff.rfl

/-- Razlika.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#razlika
besedilo: »razlika $A \setminus B$: elementi $A$, ki niso v $B$.« -/
theorem razlika (A B : Set ℝ) (x : ℝ) : x ∈ A \ B ↔ x ∈ A ∧ x ∉ B := Iff.rfl

/-- ℕ ⊆ ℤ ⊆ ℚ ⊆ ℝ (kot podmnožice ℝ) in intervali.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#intervali
besedilo: »Velja $\mathbb{N} \subseteq \mathbb{Z} \subseteq \mathbb{Q} \subseteq \mathbb{R}$. Intervali: $[a, b] = \{x : a \le x \le b\}$, $(a, b) = \{x : a < x < b\}$, podobno $[a, b)$ in $(a, b]$.« -/
theorem intervali : Np ⊆ range ((↑) : ℤ → ℝ) ∧ range ((↑) : ℤ → ℝ) ⊆ range ((↑) : ℚ → ℝ) ∧ range ((↑) : ℚ → ℝ) ⊆ univ ∧
    ∀ a b : ℝ, Icc a b = {x | a ≤ x ∧ x ≤ b} ∧ Ioo a b = {x | a < x ∧ x < b} ∧ Ico a b = {x | a ≤ x ∧ x < b} ∧ Ioc a b = {x | a < x ∧ x ≤ b} := by
  refine ⟨?_, ?_, subset_univ _, fun a b => ⟨rfl, rfl, rfl, rfl⟩⟩
  · rintro _ ⟨n, -, rfl⟩; exact ⟨n, by simp⟩
  · rintro _ ⟨n, rfl⟩; exact ⟨n, by simp⟩

/-- Definicije mej.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#meje
besedilo: »Naj bo $A \subseteq \mathbb{R}$. Število $M$ je **zgornja meja** množice $A$, če je $a \le M$ za vsak $a \in A$. Če zgornja meja obstaja, je $A$ **navzgor omejena**. Enako definiramo **spodnjo mejo** ($m \le a$ za vse $a$) in **navzdol omejeno** množico. Omejena množica je omejena v obe smeri.« -/
theorem meje (A : Set ℝ) : (∀ M, M ∈ upperBounds A ↔ ∀ a ∈ A, a ≤ M) ∧ (BddAbove A ↔ ∃ M, ∀ a ∈ A, a ≤ M) ∧
    (∀ m, m ∈ lowerBounds A ↔ ∀ a ∈ A, m ≤ a) ∧ (BddBelow A ↔ ∃ m, ∀ a ∈ A, m ≤ a) ∧ (Bornology.IsBounded A ↔ BddAbove A ∧ BddBelow A) :=
  ⟨fun _ => Iff.rfl, Iff.rfl, fun _ => Iff.rfl, Iff.rfl, by rw [isBounded_iff_bddBelow_bddAbove, and_comm]⟩

example := ((meje (Icc 0 1)).1 1).2 (fun _ h => h.2)

/-- Zgornje meje [0, 1).
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#meje-primer
besedilo: »Za $A = [0, 1)$ so zgornje meje $1$, $2$, $\pi$, $100$ in vsako število $\ge 1$. Najmanjša med njimi je $1$.« -/
theorem meje_primer : upperBounds (Ico (0 : ℝ) 1) = {M | 1 ≤ M} ∧ 1 ∈ upperBounds (Ico (0 : ℝ) 1) ∧ 2 ∈ upperBounds (Ico (0 : ℝ) 1) ∧
    Real.pi ∈ upperBounds (Ico (0 : ℝ) 1) ∧ 100 ∈ upperBounds (Ico (0 : ℝ) 1) ∧ IsLeast (upperBounds (Ico (0 : ℝ) 1)) 1 := by
  have e : upperBounds (Ico (0 : ℝ) 1) = {M | 1 ≤ M} := by rw [upperBounds_Ico one_pos]; rfl
  refine ⟨e, ico.1.1, ?_, ?_, ?_, ico.1⟩
  · rw [e]; show (1 : ℝ) ≤ 2; norm_num
  · rw [e]; show (1 : ℝ) ≤ Real.pi; linarith [Real.pi_gt_three]
  · rw [e]; show (1 : ℝ) ≤ 100; norm_num

/-- Tri množice.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#tri-mnozice
besedilo: »Pri $[0, 1)$ je najmanjša zgornja meja $1$, v množici pa je ni. Pri $[0, 1]$ je najmanjša zgornja meja spet $1$, tokrat leži v množici. Pri $\{\tfrac1n : n \in \mathbb{N}\}$ je največja spodnja meja $0$, a noben $\tfrac1n$ ni enak $0$. Vzorec: najmanjša zgornja (ali največja spodnja) meja je v množici le včasih« -/
theorem tri_mnozice : (IsLeast (upperBounds (Ico (0 : ℝ) 1)) 1 ∧ (1 : ℝ) ∉ Ico (0 : ℝ) 1) ∧ (IsLeast (upperBounds (Icc (0 : ℝ) 1)) 1 ∧ (1 : ℝ) ∈ Icc (0 : ℝ) 1) ∧
    IsGreatest (lowerBounds Rn) 0 ∧ ∀ n : ℕ, 1 ≤ n → (1 : ℝ) / n ≠ 0 :=
  ⟨ico, ⟨isLUB_Icc zero_le_one, by simp⟩, rn_inf, fun _ h => (p1 h).1.ne'⟩

example := tri_mnozice.2.2.2 1 le_rfl

/-- Supremum, infimum, maksimum, minimum.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#definicije
besedilo: »**Supremum** $\sup A$ je **najmanjša zgornja meja** množice $A$. **Infimum** $\inf A$ je **največja spodnja meja**. Če $\sup A$ leži v $A$, mu rečemo **maksimum**, $\max A$; podobno je **minimum** infimum, ki leži v $A$.« -/
theorem definicije (A : Set ℝ) : (∀ s, IsLUB A s ↔ (∀ a ∈ A, a ≤ s) ∧ ∀ M, (∀ a ∈ A, a ≤ M) → s ≤ M) ∧
    (∀ s, IsGLB A s ↔ (∀ a ∈ A, s ≤ a) ∧ ∀ m, (∀ a ∈ A, m ≤ a) → m ≤ s) ∧ (∀ s, IsGreatest A s ↔ IsLUB A s ∧ s ∈ A) ∧
    ∀ s, IsLeast A s ↔ IsGLB A s ∧ s ∈ A :=
  ⟨fun _ => Iff.rfl, fun _ => Iff.rfl, fun _ => ⟨fun h => ⟨h.isLUB, h.1⟩, fun h => ⟨h.2, h.1.1⟩⟩,
    fun _ => ⟨fun h => ⟨h.isGLB, h.1⟩, fun h => ⟨h.2, h.1.1⟩⟩⟩

example := ((definicije (Icc 0 1)).1 1).1 (isLUB_Icc zero_le_one)

/-- Vrstica [0, 1].
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#tabela-zaprt
besedilo: »| $[0, 1]$ | $1$ | $1$ | $0$ (je min) |« -/
theorem tabela_zaprt : IsLUB (Icc (0 : ℝ) 1) 1 ∧ IsGreatest (Icc (0 : ℝ) 1) 1 ∧ IsGLB (Icc (0 : ℝ) 1) 0 ∧ IsLeast (Icc (0 : ℝ) 1) 0 :=
  ⟨isLUB_Icc zero_le_one, isGreatest_Icc zero_le_one, isGLB_Icc zero_le_one, isLeast_Icc zero_le_one⟩

/-- Vrstica [0, 1).
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#tabela-polodprt
besedilo: »| $[0, 1)$ | $1$ | ne obstaja | $0$ (je min) |« -/
theorem tabela_polodprt : IsLUB (Ico (0 : ℝ) 1) 1 ∧ (¬ ∃ m, IsGreatest (Ico (0 : ℝ) 1) m) ∧ IsGLB (Ico (0 : ℝ) 1) 0 ∧ IsLeast (Ico (0 : ℝ) 1) 0 :=
  ⟨ico.1, brez_max ico.1 ico.2, isGLB_Ico one_pos, isLeast_Ico one_pos⟩

/-- Vrstica {1/n}.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#tabela-ulomki
besedilo: »| $\{\tfrac1n : n \in \mathbb{N}\}$ | $1$ | $1$ | $0$ (ni min) |« -/
theorem tabela_ulomki : IsLUB Rn 1 ∧ IsGreatest Rn 1 ∧ IsGLB Rn 0 ∧ ¬ ∃ m, IsLeast Rn m := by
  have g : IsGreatest Rn 1 := ⟨⟨1, le_rfl, by norm_num⟩, by rintro _ ⟨n, h, rfl⟩; exact (p1 h).2⟩
  refine ⟨g.isLUB, g, rn_inf, brez_min rn_inf ?_⟩
  rintro ⟨n, h, e⟩; exact (p1 h).1.ne e

/-- Vrstica ℕ.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#tabela-naravna
besedilo: »| $\mathbb{N}$ | ne obstaja | ne obstaja | $1$ (je min) |« -/
theorem tabela_naravna : (¬ ∃ s, IsLUB Np s) ∧ (¬ ∃ s, IsGreatest Np s) ∧ IsGLB Np 1 ∧ IsLeast Np 1 := by
  have l : IsLeast Np 1 := ⟨⟨1, le_rfl, by norm_num⟩, by rintro _ ⟨n, h, rfl⟩; exact_mod_cast h⟩
  exact ⟨fun ⟨s, h⟩ => np_brez ⟨s, h.1⟩, fun ⟨s, h⟩ => np_brez ⟨s, h.2⟩, l.isGLB, l⟩

/-- Desni konec [0, 1) je supremum zunaj množice; 0 je v množici, 1 ne.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#premica
besedilo: »Na številski premici je $[0, 1)$ daljica s polnim krožcem pri $0$ in praznim pri $1$. Supremum je desni konec, čeprav ga množica ne vsebuje.« -/
theorem premica : (0 : ℝ) ∈ Ico (0 : ℝ) 1 ∧ (1 : ℝ) ∉ Ico (0 : ℝ) 1 ∧ IsLUB (Ico (0 : ℝ) 1) 1 := ⟨by simp, ico.2, ico.1⟩

/-- Enoličnost supremuma.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#enolicnost
besedilo: »Ne. Če sta $M_1$ in $M_2$ oba supremuma, je vsak zgornja meja, drugi pa najmanjša zgornja meja. Zato $M_1 \le M_2$ in $M_2 \le M_1$, torej $M_1 = M_2$.« -/
theorem enolicnost {A : Set ℝ} {M₁ M₂ : ℝ} (h₁ : IsLUB A M₁) (h₂ : IsLUB A M₂) : M₁ ≤ M₂ ∧ M₂ ≤ M₁ ∧ M₁ = M₂ :=
  ⟨h₁.2 h₂.1, h₂.2 h₁.1, h₁.unique h₂⟩

example := enolicnost ico.1 ico.1

/-- Karakterizacija supremuma: oba pogoja.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#pogoja
besedilo: »Število $M$ je $\sup A$ natanko tedaj, ko veljata dva pogoja:« -/
theorem pogoja {A : Set ℝ} {M : ℝ} : IsLUB A M ↔ (∀ a ∈ A, a ≤ M) ∧ ∀ ε > 0, ∃ a ∈ A, a > M - ε := sup_eps

example := pogoja.1 ico.1

/-- Prvi pogoj pomeni zgornjo mejo.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#pogoj-1
besedilo: »$a \le M$ za vsak $a \in A$ ($M$ je zgornja meja),« -/
theorem pogoj_1 {A : Set ℝ} {M : ℝ} : (∀ a ∈ A, a ≤ M) ↔ M ∈ upperBounds A := Iff.rfl

example := pogoj_1.2 ico.1.1

/-- Drugi pogoj: nič manjšega od M ni zgornja meja.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#pogoj-2
besedilo: »za vsak $\varepsilon > 0$ obstaja $a \in A$, da je $a > M - \varepsilon$ (nič manjšega od $M$ ni zgornja meja).« -/
theorem pogoj_2 {A : Set ℝ} {M : ℝ} : (∀ ε > 0, ∃ a ∈ A, a > M - ε) ↔ ∀ b < M, b ∉ upperBounds A := by
  constructor
  · intro h b hb k
    obtain ⟨a, ha, l⟩ := h (M - b) (by linarith)
    linarith [k ha]
  · intro h ε he
    by_contra c; push Not at c
    exact h (M - ε) (by linarith) fun a ha => c a ha

example := pogoj_2.1 (sup_eps.1 ico.1).2

/-- Zrcalni pogoj za infimum.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#infimum-pogoj
besedilo: »Za infimum je pogoj zrcalen: $a \ge m$ za vse $a$ in za vsak $\varepsilon > 0$ obstaja $a < m + \varepsilon$.« -/
theorem infimum_pogoj {A : Set ℝ} {m : ℝ} : IsGLB A m ↔ (∀ a ∈ A, a ≥ m) ∧ ∀ ε > 0, ∃ a ∈ A, a < m + ε := inf_eps

example := infimum_pogoj.1 rn_inf

/-- Aksiom o polnosti (v Mathlibu lastnost ℝ).
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#polnost
besedilo: »*Vsaka neprazna navzgor omejena podmnožica $\mathbb{R}$ ima supremum v $\mathbb{R}$.*« -/
theorem polnost {A : Set ℝ} (h : A.Nonempty) (k : BddAbove A) : ∃ s : ℝ, IsLUB A s := poln h k

example := polnost (A := Icc 0 1) ⟨0, by simp⟩ bddAbove_Icc

open Pointwise in
/-- V ℚ polnost ne velja; v ℝ je supremum iste racionalne množice √2; inf A = −sup(−A).
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#polnost-q
besedilo: »Množica $\{x \in \mathbb{Q} : x^2 < 2\}$ je navzgor omejena (z $2$), v $\mathbb{Q}$ pa nima supremuma. V $\mathbb{R}$ ga ima, in to je $\sqrt2$. Iz aksioma sledi tudi, da ima vsaka neprazna navzdol omejena množica infimum: $\inf A = -\sup(-A)$, kjer je $-A = \{-a : a \in A\}$.« -/
theorem polnost_q : 2 ∈ upperBounds {x : ℚ | x ^ 2 < 2} ∧ (¬ ∃ s : ℚ, IsLUB {x : ℚ | x ^ 2 < 2} s) ∧ IsLUB {x : ℝ | ∃ q : ℚ, q ^ 2 < 2 ∧ x = q} √2 ∧
    ∀ A : Set ℝ, A.Nonempty → BddBelow A → (∃ i, IsGLB A i) ∧ sInf A = -sSup {x | ∃ a ∈ A, x = -a} ∧ IsGLB A (-sSup {x | ∃ a ∈ A, x = -a}) := by
  refine ⟨fun x hx => ?_, q_brez, rq_sup, fun A h k => ?_⟩
  · have hx : x ^ 2 < 2 := hx
    show x ≤ 2
    nlinarith
  · have e : {x | ∃ a ∈ A, x = -a} = -A := by
      ext x; constructor
      · rintro ⟨a, h, rfl⟩; simpa using h
      · intro h; exact ⟨-x, h, by ring⟩
    have i : sInf A = -sSup (-A) := Real.sInf_def A
    rw [e, ← i]
    exact ⟨⟨_, isGLB_csInf h k⟩, rfl, isGLB_csInf h k⟩

example := polnost_q.2.2.2 (Icc 0 1) ⟨0, by simp⟩ bddBelow_Icc

/-- Arhimedska lastnost.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#arhimed
besedilo: »množica $\mathbb{N}$ ni navzgor omejena. Za vsako realno število $x$ torej obstaja naravno število $n > x$« -/
theorem arhimed : ¬ BddAbove Np ∧ ∀ x : ℝ, ∃ n : ℕ, 1 ≤ n ∧ (n : ℝ) > x := ⟨np_brez, arh⟩

/-- inf {1/n} = 0.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#infimum-nic
besedilo: »$0$ je spodnja meja, ker je $\tfrac1n > 0$. Za dani $\varepsilon > 0$ po arhimedski lastnosti obstaja $n > \tfrac1\varepsilon$, torej $\tfrac1n < \varepsilon = 0 + \varepsilon$. Nobeno število nad $0$ zato ni spodnja meja.« -/
theorem infimum_nic : (∀ n : ℕ, 1 ≤ n → (1 : ℝ) / n > 0) ∧ 0 ∈ lowerBounds Rn ∧
    (∀ ε : ℝ, ε > 0 → ∃ n : ℕ, 1 ≤ n ∧ (n : ℝ) > 1 / ε ∧ 1 / (n : ℝ) < ε ∧ ε = 0 + ε) ∧ ∀ b > 0, b ∉ lowerBounds Rn := by
  refine ⟨fun _ h => (p1 h).1, rn_inf.1, fun ε he => ?_, fun b hb h => not_le.2 hb (rn_inf.2 h)⟩
  obtain ⟨n, h1, h2⟩ := arh (1 / ε)
  exact ⟨n, h1, h2, (ena_eps h1 he).2.2 h2, by ring⟩

example := infimum_nic.1 1 le_rfl
example := infimum_nic.2.2.1 1 one_pos
example := infimum_nic.2.2.2 1 one_pos

/-- Vsota prvih n naravnih števil.
pomozno -/
theorem gauss (n : ℕ) : ∑ k ∈ Finset.range n, ((k : ℝ) + 1) = n * (n + 1) / 2 := by
  induction n with
  | zero => simp
  | succ n ih => rw [Finset.sum_range_succ, ih]; push_cast; ring

/-- Prvi štirje primeri.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#vsote
besedilo: »$1 = 1$, $1 + 2 = 3$, $1 + 2 + 3 = 6$, $1 + 2 + 3 + 4 = 10$. Vsakič dobiš $\tfrac{n(n+1)}{2}$: $\tfrac{1 \cdot 2}{2} = 1$, $\tfrac{2 \cdot 3}{2} = 3$, $\tfrac{3 \cdot 4}{2} = 6$, $\tfrac{4 \cdot 5}{2} = 10$« -/
theorem vsote : (1 : ℚ) = 1 ∧ (1 : ℚ) + 2 = 3 ∧ (1 : ℚ) + 2 + 3 = 6 ∧ (1 : ℚ) + 2 + 3 + 4 = 10 ∧ (1 * 2 : ℚ) / 2 = 1 ∧ (2 * 3 : ℚ) / 2 = 3 ∧
    (3 * 4 : ℚ) / 2 = 6 ∧ (4 * 5 : ℚ) / 2 = 10 := by norm_num

/-- pomozno -/
theorem ind (T : ℕ → Prop) (n₀ : ℕ) (h : T n₀) (k : ∀ n ≥ n₀, T n → T (n + 1)) : ∀ n ≥ n₀, T n := fun n hn => Nat.le_induction h k n hn

/-- Indukcija od n₀.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#indukcija-n0
besedilo: »Če začnemo pri $n_0$ namesto pri $1$, dobimo trditev za vse $n \ge n_0$.« -/
theorem indukcija_n0 (T : ℕ → Prop) (n₀ : ℕ) (h : T n₀) (k : ∀ n ≥ n₀, T n → T (n + 1)) : ∀ n ≥ n₀, T n := ind T n₀ h k

example := indukcija_n0 (fun n => 1 ≤ n) 1 le_rfl (fun _ _ h => by omega) 2 (by norm_num)

/-- Formula in baza.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#gauss-baza
besedilo: »$1 + 2 + \dots + n = \dfrac{n(n+1)}{2}$. Baza: $1 = \dfrac{1 \cdot 2}{2}$« -/
theorem gauss_baza : (∀ n : ℕ, 1 ≤ n → ∑ k ∈ Finset.range n, ((k : ℝ) + 1) = n * (n + 1) / 2) ∧ (1 : ℝ) = 1 * 2 / 2 :=
  ⟨fun n _ => gauss n, by norm_num⟩

example := gauss_baza.1 1 le_rfl

/-- Indukcijski korak.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#gauss-korak
besedilo: »$$1 + \dots + n + (n+1) = \frac{n(n+1)}{2} + (n + 1) = \frac{(n+1)(n+2)}{2},$$« -/
theorem gauss_korak (n : ℕ) : ∑ k ∈ Finset.range (n + 1), ((k : ℝ) + 1) = n * (n + 1) / 2 + (n + 1) ∧
    (n : ℝ) * (n + 1) / 2 + (n + 1) = (n + 1) * (n + 2) / 2 := by
  rw [Finset.sum_range_succ, gauss]; exact ⟨rfl, by ring⟩

/-! ## Primer 1 -/

/-- sup v množici je maksimum, zrcalno inf in minimum.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#p1-formula
besedilo: »$\sup A$ je najmanjša zgornja meja; če $\sup A \in A$, je $\sup A = \max A$. Zrcalno za $\inf$ in $\min$.« -/
theorem p1_formula (A : Set ℝ) (s : ℝ) : (IsLUB A s ↔ IsLeast (upperBounds A) s) ∧ (IsLUB A s → s ∈ A → IsGreatest A s) ∧
    (IsGLB A s ↔ IsGreatest (lowerBounds A) s) ∧ (IsGLB A s → s ∈ A → IsLeast A s) :=
  ⟨Iff.rfl, fun h k => ⟨k, h.1⟩, Iff.rfl, fun h k => ⟨k, h.1⟩⟩

example := (p1_formula (Icc 0 1) 1).2.1 (isLUB_Icc zero_le_one) (by simp)
example := (p1_formula (Icc 0 1) 0).2.2.2 (isGLB_Icc zero_le_one) (by simp)

/-- Zgornje meje so števila ≥ 3.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#p1-sup
besedilo: »Zgornje meje so vsa števila $\ge 3$, najmanjša je $3$. Torej $\sup A = 3$.« -/
theorem p1_sup : upperBounds (Ioc (-2 : ℝ) 3) = {M | M ≥ 3} ∧ IsLUB (Ioc (-2 : ℝ) 3) 3 :=
  ⟨by rw [upperBounds_Ioc (by norm_num)]; rfl, isLUB_Ioc (by norm_num)⟩

/-- 3 je maksimum.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#p1-max
besedilo: »$3 \in A$, zato je $\max A = 3$.« -/
theorem p1_max : (3 : ℝ) ∈ Ioc (-2 : ℝ) 3 ∧ IsGreatest (Ioc (-2 : ℝ) 3) 3 := ⟨by norm_num, isGreatest_Ioc (by norm_num)⟩

/-- Spodnje meje so števila ≤ −2.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#p1-inf
besedilo: »Spodnje meje so vsa števila $\le -2$, največja je $-2$. Torej $\inf A = -2$.« -/
theorem p1_inf : lowerBounds (Ioc (-2 : ℝ) 3) = {m | m ≤ -2} ∧ IsGLB (Ioc (-2 : ℝ) 3) (-2) :=
  ⟨by rw [lowerBounds_Ioc (by norm_num)]; rfl, isGLB_Ioc (by norm_num)⟩

/-- Minimuma ni.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#p1-min
besedilo: »$-2 \notin A$, zato minimum ne obstaja: za vsak $a \in A$ je $\tfrac{a - 2}{2}$ še manjši element $A$.« -/
theorem p1_min : (-2 : ℝ) ∉ Ioc (-2 : ℝ) 3 ∧ (¬ ∃ m, IsLeast (Ioc (-2 : ℝ) 3) m) ∧
    ∀ a ∈ Ioc (-2 : ℝ) 3, (a - 2) / 2 < a ∧ (a - 2) / 2 ∈ Ioc (-2 : ℝ) 3 := by
  refine ⟨by simp, brez_min p1_inf.2 (by simp), fun a h => ?_⟩
  obtain ⟨h1, h2⟩ := h
  exact ⟨by linarith, by linarith, by linarith⟩

example := p1_min.2.2 0 (by norm_num)

/-- Odgovor.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#p1-odgovor
besedilo: »Odgovor: $\sup A = \max A = 3$, $\inf A = -2$, minimuma ni.« -/
theorem p1_odgovor : IsLUB (Ioc (-2 : ℝ) 3) 3 ∧ IsGreatest (Ioc (-2 : ℝ) 3) 3 ∧ IsGLB (Ioc (-2 : ℝ) 3) (-2) ∧ ¬ ∃ m, IsLeast (Ioc (-2 : ℝ) 3) m :=
  ⟨p1_sup.2, p1_max.2, p1_inf.2, p1_min.2.1⟩

/-! ## Primer 2 -/

/-- Karakterizacija.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#p2-formula
besedilo: »$M = \sup A \iff$ (1) $a \le M$ za vse $a \in A$ in (2) za vsak $\varepsilon > 0$ obstaja $a \in A$ z $a > M - \varepsilon$.« -/
theorem p2_formula {A : Set ℝ} {M : ℝ} : IsLUB A M ↔ (∀ a ∈ A, a ≤ M) ∧ ∀ ε > 0, ∃ a ∈ A, a > M - ε := sup_eps

example := p2_formula.1 an_sup

/-- Pogoj 1.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#p2-pogoj1
besedilo: »Pogoj 1: $\tfrac1n > 0$, zato $1 - \tfrac1n < 1$. Število $1$ je zgornja meja.« -/
theorem p2_pogoj1 : (∀ n : ℕ, 1 ≤ n → (1 : ℝ) / n > 0 ∧ 1 - 1 / (n : ℝ) < 1) ∧ 1 ∈ upperBounds An :=
  ⟨fun _ h => ⟨(p1 h).1, by linarith [(p1 h).1]⟩, an_sup.1⟩

example := p2_pogoj1.1 1 le_rfl

/-- Pogoj 2.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#p2-pogoj2
besedilo: »Pogoj 2: želimo $1 - \tfrac1n > 1 - \varepsilon$, kar je enako $\tfrac1n < \varepsilon$ oziroma $n > \tfrac1\varepsilon$.« -/
theorem p2_pogoj2 {n : ℕ} (h : 1 ≤ n) {ε : ℝ} (he : 0 < ε) : (1 - 1 / (n : ℝ) > 1 - ε ↔ 1 / (n : ℝ) < ε) ∧ (1 / (n : ℝ) < ε ↔ (n : ℝ) > 1 / ε) :=
  ena_eps h he

example := p2_pogoj2 (n := 1) le_rfl one_pos

/-- n obstaja, sup A = 1.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#p2-sup
besedilo: »Tak $n$ obstaja po arhimedski lastnosti. Zato je $\sup A = 1$.« -/
theorem p2_sup : (∀ ε : ℝ, ε > 0 → ∃ n : ℕ, 1 ≤ n ∧ (n : ℝ) > 1 / ε) ∧ IsLUB An 1 := ⟨fun ε _ => arh (1 / ε), an_sup⟩

example := p2_sup.1 1 one_pos

/-- n = 101.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#p2-stevilsko
besedilo: »Za $\varepsilon = 0{,}01$ je $\tfrac1\varepsilon = 100$, vzamemo $n = 101$: $1 - \tfrac{1}{101} = \tfrac{100}{101} \approx 0{,}9901 > 0{,}99$.« -/
theorem p2_stevilsko : (1 : ℝ) / 0.01 = 100 ∧ (1 : ℝ) - 1 / 101 = 100 / 101 ∧ |(100 : ℝ) / 101 - 0.9901| < 0.00005 ∧ (100 : ℝ) / 101 > 0.99 ∧
    (1 : ℝ) - 1 / 101 ∈ An := ⟨by norm_num, by norm_num, by norm_num [abs_lt], by norm_num, 101, by norm_num, by norm_num⟩

/-- Maksimuma ni.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#p2-max
besedilo: »Ker je $1 - \tfrac1n < 1$ za vsak $n$, $1 \notin A$, in maksimum ne obstaja.« -/
theorem p2_max : (∀ n : ℕ, 1 ≤ n → 1 - 1 / (n : ℝ) < 1) ∧ (1 : ℝ) ∉ An ∧ ¬ ∃ m, IsGreatest An m :=
  ⟨fun n h => (p2_pogoj1.1 n h).2, an_ne, brez_max an_sup an_ne⟩

example := p2_max.1 1 le_rfl

/-- Odgovor.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#p2-odgovor
besedilo: »Odgovor: $\sup A = 1$ (ni maksimum); za $\varepsilon = 0{,}01$ ustreza na primer $1 - \tfrac{1}{101}$.« -/
theorem p2_odgovor : IsLUB An 1 ∧ ¬ IsGreatest An 1 ∧ (1 : ℝ) - 1 / 101 ∈ An ∧ (1 : ℝ) - 1 / 101 > 1 - 0.01 :=
  ⟨an_sup, fun h => an_ne h.1, p2_stevilsko.2.2.2.2, by norm_num⟩

/-! ## Primer 3 -/

/-- pomozno -/
theorem dva {n : ℕ} (h : n ≥ 5) : n ^ 2 < 2 ^ n := by
  induction n, h using Nat.le_induction with
  | base => norm_num
  | succ n h ih => rw [pow_succ 2]; nlinarith

/-- Indukcija z začetkom n₀.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#p3-formula
besedilo: »Indukcija z začetkom $n_0$: baza $T(n_0)$ in korak $T(n) \Rightarrow T(n+1)$ za $n \ge n_0$.« -/
theorem p3_formula (T : ℕ → Prop) (n₀ : ℕ) (h : T n₀) (k : ∀ n ≥ n₀, T n → T (n + 1)) : ∀ n ≥ n₀, T n := ind T n₀ h k

example := p3_formula (fun n => 1 ≤ n) 1 le_rfl (fun _ _ h => by omega) 2 (by norm_num)

/-- Vrednosti.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#p3-vrednosti
besedilo: »Poskusimo nekaj vrednosti: $n = 1$: $2 > 1$; $n = 2$: $4 = 4$; $n = 3$: $8 < 9$; $n = 4$: $16 = 16$; $n = 5$: $32 > 25$; $n = 6$: $64 > 36$.« -/
theorem p3_vrednosti : (2 ^ 1 = 2 ∧ 1 ^ 2 = 1 ∧ 2 > 1) ∧ (2 ^ 2 = 4 ∧ 2 * 2 = 4) ∧ (2 ^ 3 = 8 ∧ 3 ^ 2 = 9 ∧ 8 < 9) ∧ (2 ^ 4 = 16 ∧ 4 ^ 2 = 16) ∧
    (2 ^ 5 = 32 ∧ 5 ^ 2 = 25 ∧ 32 > 25) ∧ (2 ^ 6 = 64 ∧ 6 ^ 2 = 36 ∧ 64 > 36) := by norm_num

/-- Pri n = 2, 3, 4 ne velja; najmanjši začetek je 5.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#p3-domneva
besedilo: »Domneva: $n_0 = 5$ (pri $n = 2, 3, 4$ neenakost ne velja).« -/
theorem p3_domneva : (∀ n ∈ ({2, 3, 4} : Finset ℕ), ¬ 2 ^ n > n ^ 2) ∧ IsLeast {n₀ : ℕ | 2 ≤ n₀ ∧ ∀ n ≥ n₀, 2 ^ n > n ^ 2} 5 := by
  refine ⟨by decide, ⟨by norm_num, fun n h => dva h⟩, fun m ⟨a, h⟩ => ?_⟩
  by_contra c
  have := h 4 (by omega)
  norm_num at this

example := p3_domneva.1 2 (by decide)

/-- Baza.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#p3-baza
besedilo: »Baza: $2^5 = 32 > 25 = 5^2$.« -/
theorem p3_baza : 2 ^ 5 = 32 ∧ 32 > 25 ∧ 25 = 5 ^ 2 := by norm_num

/-- Korak.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#p3-korak
besedilo: »Korak: naj bo $n \ge 5$ in $2^n > n^2$. Potem $2^{n+1} = 2 \cdot 2^n > 2n^2$.« -/
theorem p3_korak {n : ℕ} (_h : n ≥ 5) (k : 2 ^ n > n ^ 2) : 2 ^ (n + 1) = 2 * 2 ^ n ∧ 2 * 2 ^ n > 2 * n ^ 2 := ⟨by ring, by omega⟩

example := p3_korak (n := 5) le_rfl (by norm_num)

/-- 2n² ≥ (n+1)².
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#p3-ocena
besedilo: »Pokazati moramo še $2n^2 \ge (n+1)^2$, kar je enako $n^2 - 2n - 1 \ge 0$ oziroma $(n-1)^2 \ge 2$. Za $n \ge 5$ je $(n-1)^2 \ge 16$, zato drži.« -/
theorem p3_ocena (n : ℝ) : (2 * n ^ 2 ≥ (n + 1) ^ 2 ↔ n ^ 2 - 2 * n - 1 ≥ 0) ∧ (n ^ 2 - 2 * n - 1 ≥ 0 ↔ (n - 1) ^ 2 ≥ 2) ∧
    (n ≥ 5 → (n - 1) ^ 2 ≥ 16 ∧ 2 * n ^ 2 ≥ (n + 1) ^ 2) := by
  refine ⟨by constructor <;> intro h <;> linarith, by constructor <;> intro h <;> linarith, fun h => ⟨by nlinarith, by nlinarith⟩⟩

example := (p3_ocena 5).2.2 le_rfl

/-- Sklep koraka.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#p3-sklep
besedilo: »Torej $2^{n+1} > 2n^2 \ge (n+1)^2$.« -/
theorem p3_sklep {n : ℕ} (h : n ≥ 5) (k : 2 ^ n > n ^ 2) : 2 ^ (n + 1) > 2 * n ^ 2 ∧ 2 * n ^ 2 ≥ (n + 1) ^ 2 :=
  ⟨by rw [pow_succ]; omega, by nlinarith⟩

example := p3_sklep (n := 5) le_rfl (by norm_num)

/-- Odgovor: med naravnimi n ≥ 1 velja natanko za n = 1 in n ≥ 5.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#p3-odgovor
besedilo: »Odgovor: $2^n > n^2$ velja za vse $n \ge 5$ (in še za $n = 1$).« -/
theorem p3_odgovor {n : ℕ} (h : 1 ≤ n) : 2 ^ n > n ^ 2 ↔ n ≥ 5 ∨ n = 1 := by
  constructor
  · intro k
    by_contra c; push Not at c
    obtain ⟨c1, c2⟩ := c
    interval_cases n <;> omega
  · rintro (k | rfl)
    · exact dva k
    · norm_num

example := p3_odgovor (n := 1) le_rfl

/-! ## Primer 4 -/

/-- pomozno -/
theorem lihi (n : ℕ) : ∑ k ∈ Finset.range n, (2 * ((k : ℝ) + 1) - 1) = n ^ 2 := by
  induction n with
  | zero => simp
  | succ n ih => rw [Finset.sum_range_succ, ih]; push_cast; ring

/-- Baza.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#p4-baza
besedilo: »Baza: za $n = 1$ je leva stran $1$, desna $1^2 = 1$.« -/
theorem p4_baza : ∑ k ∈ Finset.range 1, (2 * ((k : ℝ) + 1) - 1) = 1 ∧ (1 : ℝ) ^ 2 = 1 := by norm_num

/-- Naslednje liho število.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#p4-naslednje
besedilo: »Naslednje liho število je $2(n+1) - 1 = 2n + 1$.« -/
theorem p4_naslednje (n : ℝ) : 2 * (n + 1) - 1 = 2 * n + 1 := by ring

/-- Korak in sklep.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#p4-korak
besedilo: »Prištej $2n + 1$ obema stranema predpostavke: $1 + 3 + \dots + (2n-1) + (2n+1) = n^2 + 2n + 1 = (n+1)^2$. To je $T(n+1)$. Po načelu indukcije trditev velja za vse $n$.« -/
theorem p4_korak (n : ℕ) : ∑ k ∈ Finset.range (n + 1), (2 * ((k : ℝ) + 1) - 1) = n ^ 2 + 2 * n + 1 ∧ (n : ℝ) ^ 2 + 2 * n + 1 = (n + 1) ^ 2 ∧
    ∀ m : ℕ, ∑ k ∈ Finset.range m, (2 * ((k : ℝ) + 1) - 1) = m ^ 2 :=
  ⟨by rw [lihi]; push_cast; ring, by ring, lihi⟩

/-! ## Pogoste napake -/

/-- sup zunaj množice, maksimum v njej.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#napaka-element
besedilo: »Supremum je najmanjša zgornja meja in je lahko zunaj množice. V množici mora ležati le *maksimum*« -/
theorem napaka_element : (∀ (A : Set ℝ) (s : ℝ), IsLUB A s ↔ IsLeast (upperBounds A) s) ∧ (IsLUB (Ico (0 : ℝ) 1) 1 ∧ (1 : ℝ) ∉ Ico (0 : ℝ) 1) ∧
    ∀ (A : Set ℝ) (s : ℝ), IsGreatest A s → s ∈ A := ⟨fun _ _ => Iff.rfl, ico, fun _ _ h => h.1⟩

example := napaka_element.2.2 (Icc 0 1) 1 (isGreatest_Icc zero_le_one)

/-- 2 je meja, ni najmanjša.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#napaka-meja
besedilo: »Res je meja, ni pa najmanjša: tudi $1{,}5$ je meja.« -/
theorem napaka_meja : 2 ∈ upperBounds (Ico (0 : ℝ) 1) ∧ ¬ IsLUB (Ico (0 : ℝ) 1) 2 ∧ 1.5 ∈ upperBounds (Ico (0 : ℝ) 1) ∧ (1.5 : ℝ) < 2 := by
  refine ⟨meje_primer.2.2.1, fun h => ?_, fun x hx => ?_, by norm_num⟩
  · have := h.unique ico.1; norm_num at this
  · have := hx.2; show x ≤ 1.5; linarith

/-- Element nad 0,99 ne zadošča: {0,995} ima tak element, 1 je njena meja, a ni supremum.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#napaka-epsilon
besedilo: »Kdor pokaže, da obstaja element nad $0{,}99$, še ni dokazal, da je $1$ supremum. Pogoj mora veljati za **vsak** $\varepsilon > 0$« -/
theorem napaka_epsilon : (∃ A : Set ℝ, 1 ∈ upperBounds A ∧ (∃ a ∈ A, a > 0.99) ∧ ¬ IsLUB A 1) ∧
    ∀ (A : Set ℝ) (M : ℝ), IsLUB A M ↔ (∀ a ∈ A, a ≤ M) ∧ ∀ ε > 0, ∃ a ∈ A, a > M - ε := by
  refine ⟨⟨{0.995}, ?_, ⟨0.995, rfl, by norm_num⟩, fun h => ?_⟩, fun _ _ => sup_eps⟩
  · rintro _ rfl; norm_num
  · have := h.unique isLUB_singleton; norm_num at this

example := (napaka_epsilon.2 _ _).1 ico.1

/-- Pravilen korak, napačna trditev.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#napaka-baza
besedilo: »»Če $n > n + 1$, potem $n + 1 > n + 2$« je pravilen korak, trditev pa je za vsak $n$ napačna. Korak sam ničesar ne dokaže« -/
theorem napaka_baza : (∀ n : ℕ, n > n + 1 → n + 1 > n + 2) ∧ ∀ n : ℕ, ¬ n > n + 1 := ⟨fun n h => by omega, fun n => by omega⟩

example := napaka_baza.2 1

/-! ## Povzetek -/

/-- Meja, supremum, infimum.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#povz-meja
besedilo: »$M$ je zgornja meja $A$, če je $a \le M$ za vse $a \in A$. $\sup A$ je najmanjša zgornja meja, $\inf A$ največja spodnja.« -/
theorem povz_meja (A : Set ℝ) : (∀ M, M ∈ upperBounds A ↔ ∀ a ∈ A, a ≤ M) ∧ (∀ s, IsLUB A s ↔ IsLeast (upperBounds A) s) ∧
    ∀ s, IsGLB A s ↔ IsGreatest (lowerBounds A) s := ⟨fun _ => Iff.rfl, fun _ => Iff.rfl, fun _ => Iff.rfl⟩

example := ((povz_meja (Icc 0 1)).1 1).2 (fun _ h => h.2)

/-- Maksimum obstaja natanko tedaj, ko je sup v množici.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#povz-max
besedilo: »$\max A$ obstaja le, če $\sup A \in A$; supremum je lahko zunaj množice.« -/
theorem povz_max : (∀ (A : Set ℝ) (s : ℝ), IsLUB A s → ((∃ m, IsGreatest A m) ↔ s ∈ A)) ∧ ∃ (A : Set ℝ) (s : ℝ), IsLUB A s ∧ s ∉ A :=
  ⟨fun _ _ h => ⟨fun k => by by_contra c; exact brez_max h c k, fun k => ⟨_, k, h.1⟩⟩, _, _, ico⟩

example := povz_max.1 _ _ ico.1

/-- Karakterizacija.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#povz-eps
besedilo: »$M = \sup A \iff$ $M$ je zgornja meja in za vsak $\varepsilon > 0$ obstaja $a \in A$ z $a > M - \varepsilon$.« -/
theorem povz_eps {A : Set ℝ} {M : ℝ} : IsLUB A M ↔ M ∈ upperBounds A ∧ ∀ ε > 0, ∃ a ∈ A, a > M - ε := sup_eps

example := povz_eps.1 ico.1

/-- Polnost in arhimedska lastnost.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#povz-polnost
besedilo: »Aksiom o polnosti: vsaka neprazna navzgor omejena $A \subseteq \mathbb{R}$ ima supremum. V $\mathbb{Q}$ to ne velja. Posledica: arhimedska lastnost.« -/
theorem povz_polnost : (∀ A : Set ℝ, A.Nonempty → BddAbove A → ∃ s, IsLUB A s) ∧
    (¬ ∀ A : Set ℚ, A.Nonempty → BddAbove A → ∃ s, IsLUB A s) ∧ ¬ BddAbove Np :=
  ⟨fun _ => poln, fun h => q_brez (h _ ⟨1, by norm_num⟩ ⟨2, polnost_q.1⟩), np_brez⟩

example := povz_polnost.1 (Icc 0 1) ⟨0, by simp⟩ bddAbove_Icc

/-- Indukcija.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#povz-indukcija
besedilo: »Indukcija: baza $T(n_0)$ in korak $T(n) \Rightarrow T(n+1)$ dasta $T(n)$ za vse $n \ge n_0$.« -/
theorem povz_indukcija (T : ℕ → Prop) (n₀ : ℕ) (h : T n₀) (k : ∀ n ≥ n₀, T n → T (n + 1)) : ∀ n ≥ n₀, T n := ind T n₀ h k

example := povz_indukcija (fun n => 1 ≤ n) 1 le_rfl (fun _ _ h => by omega) 2 (by norm_num)

/-! ## Naloga 1 -/

/-- A = {m/(m+n) : m, n ∈ ℕ}. -/
def Amn : Set ℝ := {x | ∃ m n : ℕ, 1 ≤ m ∧ 1 ≤ n ∧ x = m / (m + n)}

/-- pomozno -/
theorem amn {m n : ℕ} (hm : 1 ≤ m) (hn : 1 ≤ n) : (0 < (m : ℝ) ∧ (m : ℝ) < m + n) ∧ 0 < (m : ℝ) / (m + n) ∧ (m : ℝ) / (m + n) < 1 := by
  have a := pn hm
  have b := pn hn
  exact ⟨⟨a, by linarith⟩, by positivity, (div_lt_one (by linarith)).2 (by linarith)⟩

/-- pomozno -/
theorem en1 {m : ℕ} {ε : ℝ} (he : 0 < ε) : (1 / ((m : ℝ) + 1) < ε ↔ (m : ℝ) > 1 / ε - 1) := by
  rw [one_div_lt (by positivity) he]; constructor <;> intro h <;> linarith

/-- pomozno -/
theorem en2 {m : ℕ} {ε : ℝ} : ((m : ℝ) / (m + 1) > 1 - ε ↔ 1 / ((m : ℝ) + 1) < ε) := by
  have : (m : ℝ) / (m + 1) = 1 - 1 / (m + 1) := by field_simp; ring
  rw [this]; constructor <;> intro h <;> linarith

/-- pomozno -/
theorem amn_sup : IsLUB Amn 1 := sup_eps.2 ⟨by rintro _ ⟨m, n, h, k, rfl⟩; exact (amn h k).2.2.le, fun ε he => by
  obtain ⟨m, h, k⟩ := arh (1 / ε - 1)
  exact ⟨_, ⟨m, 1, h, le_rfl, by rw [Nat.cast_one]⟩, en2.2 ((en1 he).2 k)⟩⟩

/-- pomozno -/
theorem amn_inf : IsGLB Amn 0 := inf_eps.2 ⟨by rintro _ ⟨m, n, h, k, rfl⟩; exact (amn h k).2.1.le, fun ε he => by
  obtain ⟨n, h, k⟩ := arh (1 / ε - 1)
  exact ⟨_, ⟨1, n, le_rfl, h, by rw [Nat.cast_one]⟩, by rw [zero_add, add_comm]; exact (en1 he).2 k⟩⟩

/-- Meji.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#n1-meji
besedilo: »Za vse $m, n \in \mathbb{N}$ je $0 < m < m + n$, zato $0 < \dfrac{m}{m+n} < 1$. Število $1$ je zgornja meja, število $0$ spodnja meja.« -/
theorem n1_meji : (∀ m n : ℕ, 1 ≤ m → 1 ≤ n → (0 < (m : ℝ) ∧ (m : ℝ) < m + n) ∧ 0 < (m : ℝ) / (m + n) ∧ (m : ℝ) / (m + n) < 1) ∧
    1 ∈ upperBounds Amn ∧ 0 ∈ lowerBounds Amn := ⟨fun _ _ => amn, amn_sup.1, amn_inf.1⟩

example := n1_meji.1 1 1 le_rfl le_rfl

/-- Supremum.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#n1-sup
besedilo: »Supremum: izberemo $n = 1$. Pogoj $\dfrac{m}{m+1} > 1 - \varepsilon$ je enak $\dfrac{1}{m+1} < \varepsilon$ oziroma $m > \dfrac1\varepsilon - 1$. Tak $m \in \mathbb{N}$ obstaja po arhimedski lastnosti. Oba pogoja veljata, zato $\sup A = 1$.« -/
theorem n1_sup : (∀ (m : ℕ) (ε : ℝ), 0 < ε → ((m : ℝ) / (m + 1) > 1 - ε ↔ 1 / ((m : ℝ) + 1) < ε) ∧ (1 / ((m : ℝ) + 1) < ε ↔ (m : ℝ) > 1 / ε - 1)) ∧
    (∀ ε : ℝ, 0 < ε → ∃ m : ℕ, 1 ≤ m ∧ (m : ℝ) > 1 / ε - 1) ∧ IsLUB Amn 1 := ⟨fun _ _ h => ⟨en2, en1 h⟩, fun _ _ => arh _, amn_sup⟩

example := n1_sup.1 1 1 one_pos
example := n1_sup.2.1 1 one_pos

/-- Infimum.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#n1-inf
besedilo: »Infimum: izberemo $m = 1$. Pogoj $\dfrac{1}{1+n} < 0 + \varepsilon$ je enak $n > \dfrac1\varepsilon - 1$. Tak $n \in \mathbb{N}$ spet obstaja po arhimedski lastnosti, zato $\inf A = 0$.« -/
theorem n1_inf : (∀ (n : ℕ) (ε : ℝ), 0 < ε → (1 / (1 + (n : ℝ)) < 0 + ε ↔ (n : ℝ) > 1 / ε - 1)) ∧
    (∀ ε : ℝ, 0 < ε → ∃ n : ℕ, 1 ≤ n ∧ (n : ℝ) > 1 / ε - 1) ∧ IsGLB Amn 0 :=
  ⟨fun n ε h => by rw [zero_add, add_comm]; exact en1 h, fun _ _ => arh _, amn_inf⟩

example := n1_inf.1 1 1 one_pos
example := n1_inf.2.1 1 one_pos

/-- pomozno -/
theorem amn_ne : (1 : ℝ) ∉ Amn ∧ (0 : ℝ) ∉ Amn :=
  ⟨by rintro ⟨m, n, h, k, e⟩; exact (amn h k).2.2.ne e.symm, by rintro ⟨m, n, h, k, e⟩; exact (amn h k).2.1.ne e⟩

/-- Maksimuma in minimuma ni.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#n1-max
besedilo: »Po koraku 1 so vse neenakosti stroge, torej $1 \notin A$ in $0 \notin A$. Maksimum in minimum ne obstajata.« -/
theorem n1_max : (1 : ℝ) ∉ Amn ∧ (0 : ℝ) ∉ Amn ∧ (¬ ∃ m, IsGreatest Amn m) ∧ ¬ ∃ m, IsLeast Amn m :=
  ⟨amn_ne.1, amn_ne.2, brez_max amn_sup amn_ne.1, brez_min amn_inf amn_ne.2⟩

/-- pomozno -/
theorem amn_st : (1000 : ℝ) / 1001 ∈ Amn ∧ (1 : ℝ) / 1001 ∈ Amn :=
  ⟨⟨1000, 1, by norm_num, le_rfl, by norm_num⟩, ⟨1, 1000, le_rfl, by norm_num, by norm_num⟩⟩

/-- ε = 0,001.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#n1-stevilsko
besedilo: »Za $\varepsilon = 0{,}001$ je $\dfrac1\varepsilon - 1 = 999$. Vzamemo $m = 1000$, $n = 1$: $\dfrac{1000}{1001} \approx 0{,}999001 > 0{,}999$. Vzamemo $m = 1$, $n = 1000$: $\dfrac{1}{1001} \approx 0{,}000999 < 0{,}001$.« -/
theorem n1_stevilsko : (1 : ℝ) / 0.001 - 1 = 999 ∧ (1000 : ℝ) / (1000 + 1) = 1000 / 1001 ∧ |(1000 : ℝ) / 1001 - 0.999001| < 0.0000005 ∧
    (1000 : ℝ) / 1001 > 0.999 ∧ (1 : ℝ) / (1 + 1000) = 1 / 1001 ∧ |(1 : ℝ) / 1001 - 0.000999| < 0.0000005 ∧ (1 : ℝ) / 1001 < 0.001 ∧
    (1000 : ℝ) / 1001 ∈ Amn ∧ (1 : ℝ) / 1001 ∈ Amn := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, amn_st⟩ <;> norm_num [abs_lt]

/-- Odgovor.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#n1-odgovor
besedilo: »Odgovor: $\sup A = 1$, $\inf A = 0$, maksimuma in minimuma ni; ustrezata na primer elementa $\dfrac{1000}{1001}$ in $\dfrac{1}{1001}$.« -/
theorem n1_odgovor : IsLUB Amn 1 ∧ IsGLB Amn 0 ∧ (¬ ∃ m, IsGreatest Amn m) ∧ (¬ ∃ m, IsLeast Amn m) ∧
    ((1000 : ℝ) / 1001 ∈ Amn ∧ (1000 : ℝ) / 1001 > 1 - 0.001) ∧ (1 : ℝ) / 1001 ∈ Amn ∧ (1 : ℝ) / 1001 < 0 + 0.001 :=
  ⟨amn_sup, amn_inf, n1_max.2.2.1, n1_max.2.2.2, ⟨amn_st.1, by norm_num⟩, amn_st.2, by norm_num⟩

/-! ## Naloga 2 -/

/-- sₙ = 1 + 1/2² + … + 1/n². -/
noncomputable def s (n : ℕ) : ℝ := ∑ k ∈ Finset.range n, 1 / ((k : ℝ) + 1) ^ 2

/-- S = {sₙ : n ∈ ℕ}. -/
def S2 : Set ℝ := {x | ∃ n : ℕ, 1 ≤ n ∧ x = s n}

/-- pomozno -/
theorem s_kor (n : ℕ) : s (n + 1) = s n + 1 / ((n : ℝ) + 1) ^ 2 := by unfold s; rw [Finset.sum_range_succ]

/-- pomozno -/
theorem s_st : s 1 = 1 ∧ s 3 = 1 + 1 / 4 + 1 / 9 ∧ s 4 = s 3 + 1 / 16 := by
  refine ⟨by norm_num [s], by norm_num [s, Finset.sum_range_succ], by rw [s_kor 3]; norm_num⟩

/-- pomozno -/
theorem s_oc {n : ℕ} (h : 1 ≤ n) : (2 - 1 / (n : ℝ) + 1 / ((n : ℝ) + 1) ^ 2 ≤ 2 - 1 / ((n : ℝ) + 1) ↔
      1 / ((n : ℝ) + 1) ^ 2 ≤ 1 / (n : ℝ) - 1 / ((n : ℝ) + 1)) ∧ 1 / (n : ℝ) - 1 / ((n : ℝ) + 1) = 1 / (n * ((n : ℝ) + 1)) ∧
    (1 / ((n : ℝ) + 1) ^ 2 ≤ 1 / (n * ((n : ℝ) + 1)) ↔ (n : ℝ) ≤ n + 1) := by
  have p := pn h
  refine ⟨by constructor <;> intro h <;> linarith, by field_simp; ring, ?_⟩
  rw [one_div_le_one_div (by positivity) (by positivity)]
  constructor
  · intro _; linarith
  · intro _; nlinarith

/-- pomozno -/
theorem s_le {n : ℕ} (h : 1 ≤ n) : s n ≤ 2 - 1 / n := by
  induction n, h using Nat.le_induction with
  | base => rw [s_st.1]; norm_num
  | succ n h ih =>
    obtain ⟨a, b, c⟩ := s_oc h
    have := a.2 (by rw [b]; exact c.2 (by linarith))
    rw [s_kor]; push_cast; linarith

/-- pomozno -/
theorem s_meja : 2 ∈ upperBounds S2 := by rintro _ ⟨n, h, rfl⟩; linarith [s_le h, (p1 h).1]

/-- pomozno -/
theorem s_sup {t : ℝ} (h : IsLUB S2 t) : 49 / 36 < t ∧ t ≤ 2 := by
  refine ⟨?_, h.2 s_meja⟩
  have := h.1 (⟨4, by norm_num, rfl⟩ : s 4 ∈ S2)
  rw [s_st.2.2, s_st.2.1] at this
  linarith

/-- Baza.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#n2-baza
besedilo: »Baza: $s_1 = 1$ in $2 - \dfrac11 = 1$, torej $s_1 \le 2 - \dfrac11$.« -/
theorem n2_baza : s 1 = 1 ∧ (2 : ℝ) - 1 / 1 = 1 ∧ s 1 ≤ 2 - 1 / 1 := by rw [s_st.1]; norm_num

/-- Indukcijska predpostavka.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#n2-predpostavka
besedilo: »Indukcijska predpostavka: $s_n \le 2 - \dfrac1n$. Potem je $s_{n+1} = s_n + \dfrac{1}{(n+1)^2} \le 2 - \dfrac1n + \dfrac{1}{(n+1)^2}$.« -/
theorem n2_predpostavka {n : ℕ} (h : s n ≤ 2 - 1 / n) : s (n + 1) = s n + 1 / ((n : ℝ) + 1) ^ 2 ∧
    s n + 1 / ((n : ℝ) + 1) ^ 2 ≤ 2 - 1 / n + 1 / ((n : ℝ) + 1) ^ 2 := ⟨s_kor n, by linarith⟩

example := n2_predpostavka (n := 1) (s_le le_rfl)

/-- Ekvivalentna neenakost.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#n2-neenakost
besedilo: »Pokazati moramo $2 - \dfrac1n + \dfrac{1}{(n+1)^2} \le 2 - \dfrac{1}{n+1}$, kar je enako $\dfrac{1}{(n+1)^2} \le \dfrac1n - \dfrac{1}{n+1} = \dfrac{1}{n(n+1)}$.« -/
theorem n2_neenakost {n : ℕ} (h : 1 ≤ n) : (2 - 1 / (n : ℝ) + 1 / ((n : ℝ) + 1) ^ 2 ≤ 2 - 1 / ((n : ℝ) + 1) ↔
      1 / ((n : ℝ) + 1) ^ 2 ≤ 1 / (n : ℝ) - 1 / ((n : ℝ) + 1)) ∧ 1 / (n : ℝ) - 1 / ((n : ℝ) + 1) = 1 / (n * ((n : ℝ) + 1)) :=
  ⟨(s_oc h).1, (s_oc h).2.1⟩

example := n2_neenakost (n := 1) le_rfl

/-- Sklep indukcije.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#n2-sklep
besedilo: »Zadnja neenakost je enaka $n \le n + 1$ (obe strani pomnožimo z $n(n+1)^2 > 0$) in zato drži. Torej $s_{n+1} \le 2 - \dfrac{1}{n+1}$; po načelu indukcije trditev velja za vse $n$.« -/
theorem n2_sklep : (∀ n : ℕ, 1 ≤ n → (0 < (n : ℝ) * (n + 1) ^ 2) ∧ (1 / ((n : ℝ) + 1) ^ 2 ≤ 1 / (n * ((n : ℝ) + 1)) ↔ (n : ℝ) ≤ n + 1) ∧
      s (n + 1) ≤ 2 - 1 / ((n : ℝ) + 1)) ∧ ∀ n : ℕ, 1 ≤ n → s n ≤ 2 - 1 / n :=
  ⟨fun n h => ⟨by have := pn h; positivity, (s_oc h).2.2, by have := s_le (n := n + 1) (by omega); push_cast at this; exact this⟩, fun _ => s_le⟩

example := n2_sklep.1 1 le_rfl
example := n2_sklep.2 1 le_rfl

/-- Supremum obstaja in je ≤ 2.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#n2-sup
besedilo: »Množica $S$ je neprazna ($s_1 = 1 \in S$) in navzgor omejena: $s_n \le 2 - \dfrac1n < 2$. Po aksiomu o polnosti obstaja $\sup S$. Ker je $2$ zgornja meja, supremum pa najmanjša zgornja meja, je $\sup S \le 2$.« -/
theorem n2_sup : (s 1 = 1 ∧ 1 ∈ S2) ∧ (∀ n : ℕ, 1 ≤ n → s n ≤ 2 - 1 / n ∧ 2 - 1 / (n : ℝ) < 2) ∧ (∃ t, IsLUB S2 t) ∧ 2 ∈ upperBounds S2 ∧
    ∀ t, IsLUB S2 t → t ≤ 2 :=
  ⟨⟨s_st.1, 1, le_rfl, s_st.1.symm⟩, fun _ h => ⟨s_le h, by linarith [(p1 h).1]⟩, poln ⟨_, 1, le_rfl, rfl⟩ ⟨2, s_meja⟩, s_meja, fun _ h => (s_sup h).2⟩

example := n2_sup.2.1 1 le_rfl
example := n2_sup.2.2.2.2 _ n2_sup.2.2.1.choose_spec

/-- Spodnja ocena.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#n2-spodnja
besedilo: »Spodnja ocena: $s_3 = 1 + \dfrac14 + \dfrac19 = \dfrac{49}{36}$ in $s_4 = s_3 + \dfrac1{16} > s_3$. Ker je $\sup S \ge s_4$, je $\sup S > \dfrac{49}{36} \approx 1{,}361$.« -/
theorem n2_spodnja : s 3 = 1 + 1 / 4 + 1 / 9 ∧ (1 : ℝ) + 1 / 4 + 1 / 9 = 49 / 36 ∧ s 4 = s 3 + 1 / 16 ∧ s 3 + 1 / 16 > s 3 ∧
    (∀ t, IsLUB S2 t → t ≥ s 4 ∧ t > 49 / 36) ∧ |(49 : ℝ) / 36 - 1.361| < 0.0005 :=
  ⟨s_st.2.1, by norm_num, s_st.2.2, by linarith, fun _ h => ⟨h.1 ⟨4, by norm_num, rfl⟩, (s_sup h).1⟩, by norm_num [abs_lt]⟩

example := n2_spodnja.2.2.2.2.1 _ n2_sup.2.2.1.choose_spec

/-- pomozno -/
theorem s_max : (∀ n : ℕ, s (n + 1) = s n + 1 / ((n : ℝ) + 1) ^ 2 ∧ s n + 1 / ((n : ℝ) + 1) ^ 2 > s n) ∧ ¬ ∃ m, IsGreatest S2 m := by
  have a : ∀ n : ℕ, s n + 1 / ((n : ℝ) + 1) ^ 2 > s n := fun n => by
    have : 0 < 1 / ((n : ℝ) + 1) ^ 2 := by positivity
    linarith
  refine ⟨fun n => ⟨s_kor n, a n⟩, ?_⟩
  rintro ⟨_, ⟨n, h, rfl⟩, k⟩
  have := k ⟨n + 1, by omega, rfl⟩
  rw [s_kor] at this; linarith [a n]

/-- Maksimuma ni.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#n2-max
besedilo: »Maksimuma ni: za vsak $n$ je $s_{n+1} = s_n + \dfrac{1}{(n+1)^2} > s_n$, zato noben element $S$ ni največji.« -/
theorem n2_max : (∀ n : ℕ, s (n + 1) = s n + 1 / ((n : ℝ) + 1) ^ 2 ∧ s n + 1 / ((n : ℝ) + 1) ^ 2 > s n) ∧ ¬ ∃ m, IsGreatest S2 m := s_max

/-- Odgovor.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#n2-odgovor
besedilo: »Odgovor: $s_n \le 2 - \dfrac1n$ za vse $n$; $\sup S$ obstaja, velja $\dfrac{49}{36} < \sup S \le 2$, maksimuma ni.« -/
theorem n2_odgovor : (∀ n : ℕ, 1 ≤ n → s n ≤ 2 - 1 / n) ∧ (∃ t, IsLUB S2 t ∧ 49 / 36 < t ∧ t ≤ 2) ∧ ¬ ∃ m, IsGreatest S2 m := by
  obtain ⟨t, h⟩ := n2_sup.2.2.1
  exact ⟨fun _ => s_le, ⟨t, h, s_sup h⟩, s_max.2⟩

example := n2_odgovor.1 1 le_rfl

/-! ## Naloga 3 -/

/-- Aksiom o polnosti.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#n3-aksiom
besedilo: »Aksiom o polnosti: vsaka neprazna navzgor omejena podmnožica $\mathbb{R}$ ima supremum v $\mathbb{R}$.« -/
theorem n3_aksiom {A : Set ℝ} (h : A.Nonempty) (k : BddAbove A) : ∃ s : ℝ, IsLUB A s := poln h k

example := n3_aksiom (A := Icc 0 1) ⟨0, by simp⟩ bddAbove_Icc

/-- Arhimedska lastnost.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#n3-arhimed
besedilo: »Arhimedska lastnost: množica $\mathbb{N}$ ni navzgor omejena; za vsak $x \in \mathbb{R}$ obstaja $n \in \mathbb{N}$ z $n > x$.« -/
theorem n3_arhimed : ¬ BddAbove Np ∧ ∀ x : ℝ, ∃ n : ℕ, 1 ≤ n ∧ (n : ℝ) > x := ⟨np_brez, arh⟩

/-- Neprazna; če bi bila omejena, bi supremum obstajal.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#n3-dokaz1
besedilo: »Dokaz s protislovjem: denimo, da je $\mathbb{N}$ navzgor omejena. Ker je neprazna, po aksiomu obstaja $s = \sup \mathbb{N}$.« -/
theorem n3_dokaz1 : Np.Nonempty ∧ ∀ A : Set ℝ, A.Nonempty → BddAbove A → ∃ s, IsLUB A s := ⟨⟨1, 1, le_rfl, by norm_num⟩, fun _ => poln⟩

example := n3_dokaz1.2 (Icc 0 1) ⟨0, by simp⟩ bddAbove_Icc

/-- Za supremum s vsake množice obstaja element a > s − 1, zato a + 1 > s; ℕ je zaprta za + 1, zato bi bil n + 1 > s v ℕ: ni omejena.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#n3-dokaz2
besedilo: »Število $s - 1$ je manjše od $s$, zato ni zgornja meja: obstaja $n \in \mathbb{N}$ z $n > s - 1$. Potem je $n + 1 \in \mathbb{N}$ in $n + 1 > s$, kar nasprotuje temu, da je $s$ zgornja meja. Torej $\mathbb{N}$ ni navzgor omejena.« -/
theorem n3_dokaz2 : (∀ (A : Set ℝ) (s : ℝ), IsLUB A s → s - 1 < s ∧ s - 1 ∉ upperBounds A ∧ ∃ n ∈ A, n > s - 1 ∧ n + 1 > s) ∧
    (∀ n ∈ Np, n + 1 ∈ Np) ∧ ¬ BddAbove Np := by
  have a : ∀ (A : Set ℝ) (s : ℝ), IsLUB A s → s - 1 < s ∧ s - 1 ∉ upperBounds A ∧ ∃ n ∈ A, n > s - 1 ∧ n + 1 > s := fun A s h => by
    obtain ⟨n, h1, h2⟩ := (sup_eps.1 h).2 1 one_pos
    exact ⟨by linarith, fun k => by linarith [h.2 k], n, h1, h2, by linarith⟩
  have b : ∀ n ∈ Np, n + 1 ∈ Np := by rintro _ ⟨n, -, rfl⟩; exact ⟨n + 1, by omega, by push_cast; ring⟩
  refine ⟨a, b, fun k => ?_⟩
  obtain ⟨s, h⟩ := n3_dokaz1.2 Np n3_dokaz1.1 k
  obtain ⟨-, -, n, h1, -, h2⟩ := a Np s h
  exact absurd (h.1 (b n h1)) (not_le.2 h2)

example := n3_dokaz2.1 _ _ ico.1
example := n3_dokaz2.2.1 _ n3_dokaz1.1.some_mem

/-- Prazna množica.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#n3-prazna
besedilo: »»Neprazna«: za prazno množico je vsako realno število zgornja meja (pogoj $a \le M$ za vse $a \in \emptyset$ je izpolnjen na prazno). Najmanjše zgornje meje ni, ker najmanjšega realnega števila ni.« -/
theorem n3_prazna : upperBounds (∅ : Set ℝ) = univ ∧ (¬ ∃ s : ℝ, IsLUB (∅ : Set ℝ) s) ∧ ¬ ∃ m : ℝ, ∀ x : ℝ, m ≤ x := by
  have k : ¬ ∃ m : ℝ, ∀ x : ℝ, m ≤ x := fun ⟨m, h⟩ => by linarith [h (m - 1)]
  exact ⟨upperBounds_empty, fun ⟨s, h⟩ => k ⟨s, fun x => h.2 (by simp)⟩, k⟩

/-- Neomejena množica.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#n3-neomejena
besedilo: »»Navzgor omejena«: množica brez zgornje meje, na primer $\mathbb{N}$, nima niti ene zgornje meje, torej tudi najmanjše ne.« -/
theorem n3_neomejena : (∀ A : Set ℝ, ¬ BddAbove A → upperBounds A = ∅ ∧ ¬ ∃ s, IsLUB A s) ∧ upperBounds Np = ∅ ∧ ¬ ∃ s, IsLUB Np s := by
  have a : ∀ A : Set ℝ, ¬ BddAbove A → upperBounds A = ∅ ∧ ¬ ∃ s, IsLUB A s := fun A h =>
    ⟨not_nonempty_iff_eq_empty.1 h, fun ⟨s, k⟩ => h ⟨s, k.1⟩⟩
  exact ⟨a, a _ np_brez⟩

example := n3_neomejena.1 Np np_brez

/-- V ℚ: {x : x² < 2} je neprazna, omejena z 2, brez supremuma v ℚ; v ℝ je supremum √2; oba primera iz dokaza.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#n3-racionalna
besedilo: »V $\mathbb{Q}$: množica $B = \{x \in \mathbb{Q} : x^2 < 2\}$ je neprazna ($1 \in B$) in navzgor omejena z $2$. V $\mathbb{R}$ je $\sup B = \sqrt2$. Če bi imela $B$ najmanjšo zgornjo mejo $q \in \mathbb{Q}$, je $q \ge 1$ (ker $1 \in B$) in $q \ne \sqrt2$, ker $\sqrt2$ ni racionalno. Če je $q < \sqrt2$, zaradi gostosti $\mathbb{Q}$ obstaja ulomek $r$ s $q < r < \sqrt2$; ta je v $B$ (ker $0 < r < \sqrt2$, je $r^2 < 2$), zato $q$ ni zgornja meja. Če je $q > \sqrt2$, obstaja ulomek $r$ s $\sqrt2 < r < q$; ta je manjša zgornja meja. V obeh primerih dobimo protislovje.« -/
theorem n3_racionalna : (1 : ℚ) ∈ {x : ℚ | x ^ 2 < 2} ∧ 2 ∈ upperBounds {x : ℚ | x ^ 2 < 2} ∧ IsLUB {x : ℝ | ∃ q : ℚ, q ^ 2 < 2 ∧ x = q} √2 ∧
    Irrational √2 ∧ (∀ q ∈ upperBounds {x : ℚ | x ^ 2 < 2}, 1 ≤ q ∧ (q : ℝ) ≠ √2) ∧
    (∀ q : ℚ, 1 ≤ q → (q : ℝ) < √2 → ∃ r : ℚ, q < r ∧ (r : ℝ) < √2 ∧ 0 < r ∧ r ^ 2 < 2 ∧ q ∉ upperBounds {x : ℚ | x ^ 2 < 2}) ∧
    (∀ q : ℚ, √2 < (q : ℝ) → ∃ r : ℚ, √2 < (r : ℝ) ∧ r < q ∧ r ∈ upperBounds {x : ℚ | x ^ 2 < 2}) ∧ ¬ ∃ s : ℚ, IsLUB {x : ℚ | x ^ 2 < 2} s := by
  refine ⟨by norm_num, polnost_q.1, rq_sup, irrational_sqrt_two,
    fun q h => ⟨h (by norm_num), fun e => irrational_sqrt_two ⟨q, e⟩⟩, fun q h1 k => ?_, fun q k => ?_, q_brez⟩
  · obtain ⟨r, a, b⟩ := exists_rat_btwn k
    have a : q < r := by exact_mod_cast a
    have r0 : 0 < r := by linarith
    have r2 : r ^ 2 < 2 := by exact_mod_cast (Real.lt_sqrt (by exact_mod_cast r0.le)).1 b
    exact ⟨r, a, b, r0, r2, fun h => absurd (h r2) (not_le.2 a)⟩
  · obtain ⟨r, a, b⟩ := exists_rat_btwn k
    refine ⟨r, a, by exact_mod_cast b, fun x hx => ?_⟩
    have hx : x ^ 2 < 2 := hx
    have : (x : ℝ) < √2 := Real.lt_sqrt_of_sq_lt (by exact_mod_cast hx)
    exact_mod_cast (this.trans a).le

example := n3_racionalna.2.2.2.2.1 2 polnost_q.1
example := n3_racionalna.2.2.2.2.2.1 1 le_rfl (Real.lt_sqrt_of_sq_lt (by norm_num))
example := n3_racionalna.2.2.2.2.2.2.1 2 ((Real.sqrt_lt' (by norm_num)).2 (by norm_num))

/-! ## Drugače -/

/-- Prvih pet točk množice.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#slika
besedilo: »točke $0$; $0{,}5$; $0{,}67$; $0{,}75$; $0{,}8$« -/
theorem slika : (1 : ℝ) - 1 / 1 = 0 ∧ (1 : ℝ) - 1 / 2 = 0.5 ∧ |(1 : ℝ) - 1 / 3 - 0.67| < 0.005 ∧ (1 : ℝ) - 1 / 4 = 0.75 ∧ (1 : ℝ) - 1 / 5 = 0.8 := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> norm_num [abs_lt]

/-- Meje A: 2 in 1 sta zgornji meji (nobena točka ju ne doseže), 1 − ε ni, najmanjša je 1.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#stena
besedilo: »Pri $2$ stena še ničesar ne doseže. Pri $1$ se točke stene skoraj dotikajo. Če jo potisneš le malo naprej, na $1 - \varepsilon$, so desno od nje že neke točke. Supremum je zadnje mesto, kjer stena še stoji.« -/
theorem stena : 2 ∈ upperBounds An ∧ (∀ a ∈ An, a < 1 ∧ a < 2) ∧ 1 ∈ upperBounds An ∧ (∀ ε > 0, (∃ a ∈ An, a > 1 - ε) ∧ 1 - ε ∉ upperBounds An) ∧
    IsLeast (upperBounds An) 1 := by
  have l : ∀ a ∈ An, a < 1 := fun a h => lt_of_le_of_ne (an_sup.1 h) fun e => an_ne (e ▸ h)
  refine ⟨fun a h => by linarith [l a h], fun a h => ⟨l a h, by linarith [l a h]⟩, an_sup.1, fun ε he => ?_, an_sup⟩
  obtain ⟨a, h, k⟩ := (sup_eps.1 an_sup).2 ε he
  exact ⟨⟨a, h, k⟩, fun u => absurd (u h) (not_le.2 k)⟩

example := stena.2.2.2.1 (1 / 10) (by norm_num)

/-- Zgornja meja.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#recept-meja
besedilo: »Preveri, da je $M$ zgornja meja: $1 - \tfrac1n \le 1$.« -/
theorem recept_meja : ∀ n : ℕ, 1 ≤ n → 1 - 1 / (n : ℝ) ≤ 1 := fun _ h => by linarith [(p1 h).1]

example := recept_meja 1 le_rfl

/-- n > 1/ε; ε = 0,1 da n = 11, ε = 0,01 da n = 101 (najmanjša).
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#recept-eps
besedilo: »Za splošen $\varepsilon > 0$ poišči element nad $M - \varepsilon$: $n > \tfrac1\varepsilon$. Številsko: $\varepsilon = 0{,}1$ da $n = 11$, $\varepsilon = 0{,}01$ da $n = 101$.« -/
theorem recept_eps : (∀ (n : ℕ) (ε : ℝ), 1 ≤ n → 0 < ε → (1 - 1 / (n : ℝ) > 1 - ε ↔ (n : ℝ) > 1 / ε)) ∧
    IsLeast {n : ℕ | (n : ℝ) > 1 / 0.1} 11 ∧ IsLeast {n : ℕ | (n : ℝ) > 1 / 0.01} 101 := by
  refine ⟨fun n ε h he => (ena_eps h he).1.trans (ena_eps h he).2, ⟨by norm_num, fun n h => ?_⟩, ⟨by norm_num, fun n h => ?_⟩⟩
  · have h : (n : ℝ) > 1 / 0.1 := h
    norm_num at h
    have : 10 < n := by exact_mod_cast h
    omega
  · have h : (n : ℝ) > 1 / 0.01 := h
    norm_num at h
    have : 100 < n := by exact_mod_cast h
    omega

example := recept_eps.1 1 1 le_rfl one_pos

/-- 1 ∉ A, maksimuma ni.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#recept-max
besedilo: »tu ni, zato maksimuma ni.« -/
theorem recept_max : (1 : ℝ) ∉ An ∧ ¬ ∃ m, IsGreatest An m := ⟨an_ne, brez_max an_sup an_ne⟩

/-- Arhimedska lastnost z dokazom (korak s − 1 za poljubno množico s supremumom s, ℕ zaprta za + 1).
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#bolj-arhimed
besedilo: »Število $s - 1$ ni zgornja meja, zato obstaja $n \in \mathbb{N}$ z $n > s - 1$. Potem je $n + 1 > s$ in $n + 1 \in \mathbb{N}$, kar nasprotuje temu, da je $s$ zgornja meja.« -/
theorem bolj_arhimed : (∀ (A : Set ℝ) (s : ℝ), IsLUB A s → s - 1 ∉ upperBounds A ∧ ∃ n ∈ A, n > s - 1 ∧ n + 1 > s) ∧
    (∀ n ∈ Np, n + 1 ∈ Np) ∧ ¬ BddAbove Np := ⟨fun A s h => (n3_dokaz2.1 A s h).2, n3_dokaz2.2⟩

example := bolj_arhimed.1 _ _ ico.1
example := bolj_arhimed.2.1 _ n3_dokaz1.1.some_mem

/-- Obstoj √2: s = sup {x ≥ 0 : x² < 2} ima s² = 2; obe protislovji.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#bolj-koren
besedilo: »Naj bo $A = \{x \ge 0 : x^2 < 2\}$ in $s = \sup A$ (obstaja, ker je $1 \in A$ in je $2$ zgornja meja). Če bi bilo $s^2 < 2$, bi za dovolj majhen $h \in (0, 1)$ veljalo $(s + h)^2 \le s^2 + h(2s + 1) < 2$, torej $s + h \in A$, protislovje. Če bi bilo $s^2 > 2$, bi bil $s - h$ za majhen $h > 0$ še vedno zgornja meja, protislovje. Torej $s^2 = 2$.« -/
theorem bolj_koren : (1 : ℝ) ∈ {x : ℝ | 0 ≤ x ∧ x ^ 2 < 2} ∧ 2 ∈ upperBounds {x : ℝ | 0 ≤ x ∧ x ^ 2 < 2} ∧ (∃ s, IsLUB {x : ℝ | 0 ≤ x ∧ x ^ 2 < 2} s) ∧
    (∀ s : ℝ, 0 ≤ s → s ^ 2 < 2 → ∃ h₀ > 0, ∀ h ∈ Ioo 0 (min h₀ 1), (s + h) ^ 2 ≤ s ^ 2 + h * (2 * s + 1) ∧ s ^ 2 + h * (2 * s + 1) < 2 ∧
      s + h ∈ {x : ℝ | 0 ≤ x ∧ x ^ 2 < 2}) ∧
    (∀ s : ℝ, 0 < s → s ^ 2 > 2 → ∃ h₀ > 0, ∀ h ∈ Ioo 0 h₀, s - h ∈ upperBounds {x : ℝ | 0 ≤ x ∧ x ^ 2 < 2}) ∧
    ∀ s, IsLUB {x : ℝ | 0 ≤ x ∧ x ^ 2 < 2} s → s ^ 2 = 2 := by
  have m1 : (1 : ℝ) ∈ {x : ℝ | 0 ≤ x ∧ x ^ 2 < 2} := by norm_num
  have m2 : 2 ∈ upperBounds {x : ℝ | 0 ≤ x ∧ x ^ 2 < 2} := fun x hx => by
    have := hx.2; show x ≤ 2; nlinarith
  have a : ∀ s : ℝ, 0 ≤ s → s ^ 2 < 2 → ∃ h₀ > 0, ∀ h ∈ Ioo 0 (min h₀ 1), (s + h) ^ 2 ≤ s ^ 2 + h * (2 * s + 1) ∧ s ^ 2 + h * (2 * s + 1) < 2 ∧
      s + h ∈ {x : ℝ | 0 ≤ x ∧ x ^ 2 < 2} := fun s h0 h2 => by
    have p : 0 < 2 * s + 1 := by linarith
    refine ⟨(2 - s ^ 2) / (2 * s + 1), div_pos (by linarith) p, fun h hh => ?_⟩
    have h3 : h * (2 * s + 1) < 2 - s ^ 2 := (lt_div_iff₀ p).1 (hh.2.trans_le (min_le_left _ _))
    have h4 : h < 1 := hh.2.trans_le (min_le_right _ _)
    have h5 := hh.1
    have h6 : (s + h) ^ 2 ≤ s ^ 2 + h * (2 * s + 1) := by nlinarith
    exact ⟨h6, by linarith, by linarith, by linarith⟩
  have b : ∀ s : ℝ, 0 < s → s ^ 2 > 2 → ∃ h₀ > 0, ∀ h ∈ Ioo 0 h₀, s - h ∈ upperBounds {x : ℝ | 0 ≤ x ∧ x ^ 2 < 2} := fun s h0 h2 => by
    refine ⟨(s ^ 2 - 2) / (2 * s), div_pos (by linarith) (by linarith), fun h hh x hx => ?_⟩
    have h3 : h * (2 * s) < s ^ 2 - 2 := (lt_div_iff₀ (by linarith)).1 hh.2
    have h4 := hh.1
    have h5 : h < s := by nlinarith
    have h6 := hx.2
    show x ≤ s - h
    by_contra c
    have c := not_le.1 c
    nlinarith [hx.1]
  refine ⟨m1, m2, poln ⟨1, m1⟩ ⟨2, m2⟩, a, b, fun s h => ?_⟩
  have s1 : 1 ≤ s := h.1 m1
  rcases lt_trichotomy (s ^ 2) 2 with k | k | k
  · obtain ⟨t, t0, ht⟩ := a s (by linarith) k
    have q : 0 < min t 1 := lt_min t0 one_pos
    have := h.1 (ht (min t 1 / 2) ⟨by linarith, by linarith⟩).2.2
    linarith
  · exact k
  · obtain ⟨t, t0, ht⟩ := b s (by linarith) k
    have := h.2 (ht (t / 2) ⟨by linarith, by linarith⟩)
    linarith

example := bolj_koren.2.2.2.1 1 (by norm_num) (by norm_num)
example := bolj_koren.2.2.2.2.1 2 (by norm_num) (by norm_num)
example := bolj_koren.2.2.2.2.2 _ bolj_koren.2.2.1.choose_spec

/-- √2 ni racionalno; oba sta soda.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#bolj-iracionalno
besedilo: »**$\sqrt2$ ni racionalno.** Če $\sqrt2 = \tfrac{p}{q}$ s tujima $p, q$, je $p^2 = 2q^2$, zato je $p$ sod, $p = 2k$, in $q^2 = 2k^2$, torej je tudi $q$ sod. Protislovje.« -/
theorem bolj_iracionalno : Irrational √2 ∧ (∀ p q : ℤ, q ≠ 0 → √2 = p / q → p ^ 2 = 2 * q ^ 2) ∧
    ∀ p q : ℤ, p ^ 2 = 2 * q ^ 2 → Even p ∧ (∀ k, p = 2 * k → q ^ 2 = 2 * k ^ 2) ∧ Even q ∧ ¬ IsCoprime p q := by
  have ev : ∀ p q : ℤ, p ^ 2 = 2 * q ^ 2 → Even p := fun p q h => by
    have : Even (p ^ 2) := ⟨q ^ 2, by linarith⟩
    exact (Int.even_pow.1 this).1
  refine ⟨irrational_sqrt_two, fun p q hq h => ?_, fun p q h => ?_⟩
  · have hq : (q : ℝ) ≠ 0 := by exact_mod_cast hq
    have := Real.sq_sqrt (show (0 : ℝ) ≤ 2 by norm_num)
    rw [h, div_pow, div_eq_iff (by positivity)] at this
    exact_mod_cast this
  · obtain ⟨k, hk⟩ := ev p q h
    have e : ∀ k, p = 2 * k → q ^ 2 = 2 * k ^ 2 := fun k hk => by rw [hk] at h; linarith
    have e2 := ev q k (e k (by linarith))
    refine ⟨⟨k, hk⟩, e, e2, fun c => ?_⟩
    have := c.isUnit_of_dvd' (Even.two_dvd ⟨k, hk⟩) e2.two_dvd
    rw [Int.isUnit_iff] at this; omega

example := bolj_iracionalno.2.2 0 0 (by norm_num)

/-- Gostost ℚ.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#bolj-gostost
besedilo: »**Gostost $\mathbb{Q}$.** Med poljubnima $a < b$ leži ulomek: izberi $n > \tfrac{1}{b - a}$ in najmanjše celo $m > na$; potem $a < \tfrac{m}{n} < b$.« -/
theorem bolj_gostost {a b : ℝ} (h : a < b) : (∃ q : ℚ, a < q ∧ (q : ℝ) < b) ∧
    ∀ (n : ℕ) (m : ℤ), (n : ℝ) > 1 / (b - a) → IsLeast {m : ℤ | (m : ℝ) > n * a} m → a < m / n ∧ (m : ℝ) / n < b := by
  refine ⟨exists_rat_btwn h, fun n m hn hm => ?_⟩
  have p : 0 < b - a := sub_pos.2 h
  have n0 : (0 : ℝ) < n := (one_div_pos.2 p).trans hn
  have h1 : (m : ℝ) > n * a := hm.1
  have h2 : ((m - 1 : ℤ) : ℝ) ≤ n * a := by
    by_contra c
    have := hm.2 (show ((m - 1 : ℤ) : ℝ) > n * a from not_le.1 c)
    omega
  have h3 : 1 < n * (b - a) := by rwa [gt_iff_lt, div_lt_iff₀ p] at hn
  push_cast at h2
  exact ⟨by rw [lt_div_iff₀ n0]; linarith, by rw [div_lt_iff₀ n0]; linarith⟩

example := bolj_gostost (zero_lt_one' ℝ)
example := (bolj_gostost (zero_lt_one' ℝ)).2 2 1 (by norm_num) ⟨by norm_num, fun m hm => by
  have : (m : ℝ) > (2 : ℕ) * 0 := hm
  norm_num at this; omega⟩

/-- Dobra urejenost, indukcija iz najmanjšega protiprimera in krepka indukcija (od 1).
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#bolj-indukcija
besedilo: »Če $T(n)$ ne bi veljala za vse $n$, vzemi najmanjši $n$, za katerega ne velja. Ni $1$ (baza), torej velja $T(n-1)$, po koraku pa $T(n)$. Protislovje. **Krepka indukcija**: v koraku smemo privzeti $T(1), \dots, T(n)$ hkrati.« -/
theorem bolj_indukcija : (∀ B : Set ℕ, B.Nonempty → ∃ m, IsLeast B m) ∧
    (∀ T : ℕ → Prop, T 1 → (∀ n ≥ 1, T n → T (n + 1)) → ¬ ∃ n, IsLeast {n : ℕ | 1 ≤ n ∧ ¬ T n} n) ∧
    ∀ T : ℕ → Prop, (∀ n ≥ 1, (∀ m, 1 ≤ m → m < n → T m) → T n) → ∀ n ≥ 1, T n := by
  refine ⟨fun B h => ⟨sInf B, Nat.sInf_mem h, fun _ => Nat.sInf_le⟩, fun T h k => ?_, fun T h n => ?_⟩
  · rintro ⟨n, ⟨a, b⟩, c⟩
    have n1 : n ≠ 1 := fun e => b (e ▸ h)
    by_cases t : T (n - 1)
    · have := k (n - 1) (by omega) t
      rw [Nat.sub_add_cancel a] at this; exact b this
    · have := c ⟨by omega, t⟩; omega
  · induction n using Nat.strong_induction_on with
    | _ n ih => intro hn; exact h n hn fun m h1 h2 => ih m h2 h1

example := bolj_indukcija.1 {1} ⟨1, rfl⟩
example := bolj_indukcija.2.1 (fun n => 1 ≤ n) le_rfl (fun _ _ _ => by omega)
example := bolj_indukcija.2.2 (fun n => 1 ≤ n) (fun _ h _ => h) 1 le_rfl

/-! ## Preveri se -/

/-- [0, 1) je omejena brez maksimuma, supremum obstaja.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#kviz-aksiom-max
besedilo: »Maksimum ni zagotovljen: $[0, 1)$ je omejena, a nima največjega elementa. Zagotovljen je supremum.« -/
theorem kviz_aksiom_max : BddAbove (Ico (0 : ℝ) 1) ∧ (¬ ∃ m, IsGreatest (Ico (0 : ℝ) 1) m) ∧ ∀ A : Set ℝ, A.Nonempty → BddAbove A → ∃ s, IsLUB A s :=
  ⟨⟨1, ico.1.1⟩, brez_max ico.1 ico.2, fun _ => poln⟩

example := kviz_aksiom_max.2.2 (Icc 0 1) ⟨0, by simp⟩ bddAbove_Icc

/-- ℕ ni omejena.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#kviz-aksiom-n
besedilo: »Brez omejenosti ne gre: $\mathbb{N}$ ni navzgor omejena in nima realnega supremuma.« -/
theorem kviz_aksiom_n : ¬ BddAbove Np ∧ ¬ ∃ s, IsLUB Np s := ⟨np_brez, tabela_naravna.1⟩

/-- Polnost v ℝ in ne v ℚ.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#kviz-aksiom
besedilo: »Polnost zagotavlja najmanjšo zgornjo mejo za vsako neprazno navzgor omejeno množico; v $\mathbb{Q}$ to ne velja.« -/
theorem kviz_aksiom : (∀ A : Set ℝ, A.Nonempty → BddAbove A → ∃ s, IsLeast (upperBounds A) s) ∧
    ¬ ∀ A : Set ℚ, A.Nonempty → BddAbove A → ∃ s, IsLeast (upperBounds A) s := ⟨fun _ => poln, povz_polnost.2.1⟩

example := kviz_aksiom.1 (Icc 0 1) ⟨0, by simp⟩ bddAbove_Icc

/-- pomozno -/
theorem ioo : IsLUB (Ioo (0 : ℝ) 1) 1 ∧ (1 : ℝ) ∉ Ioo (0 : ℝ) 1 := ⟨isLUB_Ioo one_pos, by simp⟩

/-- 1 ∉ (0, 1).
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#kviz-odprt-max
besedilo: »$1 \notin A$, zato $1$ ni maksimum. Supremum ni nujno element množice.« -/
theorem kviz_odprt_max : (1 : ℝ) ∉ Ioo (0 : ℝ) 1 ∧ ¬ IsGreatest (Ioo (0 : ℝ) 1) 1 ∧ ¬ ∀ (A : Set ℝ) (s : ℝ), IsLUB A s → s ∈ A :=
  ⟨ioo.2, fun h => ioo.2 h.1, fun h => ioo.2 (h _ _ ioo.1)⟩

/-- 1 je najmanjša zgornja meja.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#kviz-odprt-ne
besedilo: »Supremum je lahko zunaj množice; tu je $1$ najmanjša zgornja meja.« -/
theorem kviz_odprt_ne : IsLeast (upperBounds (Ioo (0 : ℝ) 1)) 1 ∧ (1 : ℝ) ∉ Ioo (0 : ℝ) 1 := ioo

/-- Karakterizacija za (0, 1).
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#kviz-odprt
besedilo: »$1$ je zgornja meja in za vsak $\varepsilon > 0$ je kak element nad $1 - \varepsilon$; ker $1 \notin A$, maksimuma ni.« -/
theorem kviz_odprt : 1 ∈ upperBounds (Ioo (0 : ℝ) 1) ∧ (∀ ε > 0, ∃ a ∈ Ioo (0 : ℝ) 1, a > 1 - ε) ∧ (1 : ℝ) ∉ Ioo (0 : ℝ) 1 ∧
    ¬ ∃ m, IsGreatest (Ioo (0 : ℝ) 1) m := ⟨ioo.1.1, (sup_eps.1 ioo.1).2, ioo.2, brez_max ioo.1 ioo.2⟩

example := kviz_odprt.2.1 1 one_pos

/-- Korak je pravilen.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#kviz-korak
besedilo: »Korak je pravilen: neenakosti prišteješ $1$« -/
theorem kviz_korak (n : ℝ) : n > n + 1 ↔ n + 1 > n + 1 + 1 := by constructor <;> intro h <;> linarith

/-- Korak velja, trditev ne velja za noben n.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#kviz-baza
besedilo: »Korak je veljaven, a brez resnične baze iz njega ne sledi nič.« -/
theorem kviz_baza : ¬ ∀ T : ℕ → Prop, (∀ n, T n → T (n + 1)) → ∃ n, T n := fun h => by
  obtain ⟨n, k⟩ := h (fun _ => False) fun _ k => k
  exact k

/-- n = 20.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#kviz-eps-20
besedilo: »$1 - \tfrac{1}{20} = 0{,}95$ je enako $1 - \varepsilon$, ne večje. Potrebna je stroga neenakost $n > \tfrac1\varepsilon$.« -/
theorem kviz_eps_20 : (1 : ℝ) - 1 / 20 = 0.95 ∧ (0.95 : ℝ) = 1 - 0.05 ∧ ¬ (1 : ℝ) - 1 / 20 > 1 - 0.05 ∧
    ∀ n : ℕ, 1 ≤ n → ∀ ε : ℝ, 0 < ε → (1 - 1 / (n : ℝ) > 1 - ε ↔ (n : ℝ) > 1 / ε) :=
  ⟨by norm_num, by norm_num, by norm_num, fun n h ε he => recept_eps.1 n ε h he⟩

example := kviz_eps_20.2.2.2 1 le_rfl 1 one_pos

/-- n = 5.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#kviz-eps-5
besedilo: »Tu je $\tfrac1n = 0{,}2 > 0{,}05$, element $0{,}8$ je pod $0{,}95$. Pogoj je $n > \tfrac1\varepsilon = 20$.« -/
theorem kviz_eps_5 : (1 : ℝ) / 5 = 0.2 ∧ (0.2 : ℝ) > 0.05 ∧ (1 : ℝ) - 1 / 5 = 0.8 ∧ (0.8 : ℝ) < 0.95 ∧ (1 : ℝ) / 0.05 = 20 ∧
    ∀ n : ℕ, 1 ≤ n → (1 - 1 / (n : ℝ) > 1 - 0.05 ↔ (n : ℝ) > 1 / 0.05) :=
  ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, fun n h => recept_eps.1 n _ h (by norm_num)⟩

example := kviz_eps_5.2.2.2.2.2 1 le_rfl

/-- n = 21.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#kviz-eps
besedilo: »$1 - \tfrac1n > 1 - \varepsilon \iff n > \tfrac1\varepsilon = 20$, torej $n = 21$: $1 - \tfrac{1}{21} \approx 0{,}952 > 0{,}95$.« -/
theorem kviz_eps : (∀ n : ℕ, 1 ≤ n → ∀ ε : ℝ, 0 < ε → (1 - 1 / (n : ℝ) > 1 - ε ↔ (n : ℝ) > 1 / ε)) ∧ (1 : ℝ) / 0.05 = 20 ∧ (21 : ℝ) > 20 ∧
    |(1 : ℝ) - 1 / 21 - 0.952| < 0.0005 ∧ (1 : ℝ) - 1 / 21 > 0.95 :=
  ⟨fun n h ε he => recept_eps.1 n ε h he, by norm_num, by norm_num, by norm_num [abs_lt], by norm_num⟩

example := kviz_eps.1 1 le_rfl 1 one_pos

/-- B = {(−1)ⁿ + 1/n}. -/
def Bn : Set ℝ := {x | ∃ n : ℕ, 1 ≤ n ∧ x = (-1) ^ n + 1 / n}

/-- pomozno -/
theorem bn_sod {n : ℕ} (h : 1 ≤ n) (e : Even n) : (-1 : ℝ) ^ n + 1 / n = 1 + 1 / n ∧ (1 : ℝ) + 1 / n ≤ 1 + 1 / 2 := by
  refine ⟨by rw [e.neg_one_pow], ?_⟩
  obtain ⟨k, rfl⟩ := e
  have : (2 : ℝ) ≤ ((k + k : ℕ) : ℝ) := by exact_mod_cast (show 2 ≤ k + k by omega)
  linarith [one_div_le_one_div_of_le two_pos this]

/-- pomozno -/
theorem bn_lih {n : ℕ} (h : 1 ≤ n) (e : Odd n) : (-1 : ℝ) ^ n + 1 / n = -1 + 1 / n ∧ (-1 : ℝ) + 1 / n > -1 ∧ (-1 : ℝ) + 1 / n ≤ 0 :=
  ⟨by rw [e.neg_one_pow], by linarith [(p1 h).1], by linarith [(p1 h).2]⟩

/-- pomozno -/
theorem bn_max : IsGreatest Bn (3 / 2) := by
  refine ⟨⟨2, by norm_num, by norm_num⟩, ?_⟩
  rintro _ ⟨n, h, rfl⟩
  rcases Nat.even_or_odd n with e | e
  · rw [(bn_sod h e).1]; linarith [(bn_sod h e).2]
  · rw [(bn_lih h e).1]; linarith [(bn_lih h e).2.2]

/-- pomozno -/
theorem bn_gt : ∀ x ∈ Bn, -1 < x := by
  rintro _ ⟨n, h, rfl⟩
  rcases Nat.even_or_odd n with e | e
  · rw [(bn_sod h e).1]; linarith [(p1 h).1]
  · rw [(bn_lih h e).1]; exact (bn_lih h e).2.1

/-- pomozno -/
theorem bn_inf : IsGLB Bn (-1) := inf_eps.2 ⟨fun x h => (bn_gt x h).le, fun ε he => by
  obtain ⟨n, h, k⟩ := arh (1 / ε)
  have h2 : 1 ≤ 2 * n + 1 := by omega
  have k2 : ((2 * n + 1 : ℕ) : ℝ) > 1 / ε := by push_cast; linarith [pn h]
  exact ⟨_, ⟨2 * n + 1, h2, rfl⟩, by rw [(bn_lih h2 ⟨n, rfl⟩).1]; linarith [(ena_eps h2 he).2.2 k2]⟩⟩

/-- Pri n = 1 je (−1)¹ = −1; največji sodi člen je 1 + 1/2.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#kviz-b-2
besedilo: »$2$ bi dobil pri $1 + 1$, a pri $n = 1$ je $(-1)^1 = -1$. Pri sodih $n$ je največji element $1 + \tfrac12$.« -/
theorem kviz_b_2 : (1 : ℝ) + 1 = 2 ∧ (-1 : ℝ) ^ 1 = -1 ∧ IsGreatest {x : ℝ | ∃ n : ℕ, 1 ≤ n ∧ Even n ∧ x = (-1) ^ n + 1 / n} (1 + 1 / 2) := by
  refine ⟨by norm_num, by norm_num, ⟨2, by norm_num, by decide, by norm_num⟩, ?_⟩
  rintro _ ⟨n, h, e, rfl⟩; rw [(bn_sod h e).1]; exact (bn_sod h e).2

/-- Prvi element 0, nato −2/3, −4/5.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#kviz-b-0
besedilo: »$0$ je le prvi element ($n = 1$). Lihi $n \ge 3$ dajo $-\tfrac23$, $-\tfrac45$, ..., ki so manjši od $0$.« -/
theorem kviz_b_0 : (-1 : ℝ) ^ 1 + 1 / 1 = 0 ∧ (-1 : ℝ) ^ 3 + 1 / 3 = -(2 / 3) ∧ (-1 : ℝ) ^ 5 + 1 / 5 = -(4 / 5) ∧
    ∀ n : ℕ, 3 ≤ n → Odd n → (-1 : ℝ) ^ n + 1 / n < 0 := by
  refine ⟨by norm_num, by norm_num, by norm_num, fun n h e => ?_⟩
  have : (3 : ℝ) ≤ n := by exact_mod_cast h
  rw [(bn_lih (by omega) e).1]
  linarith [one_div_le_one_div_of_le (by norm_num) this]

example := kviz_b_0.2.2.2 3 le_rfl (by decide)

/-- Sup, max in inf B.
trditev: UNI-ULFMF-ANALIZA1/mnozice-in-realna-stevila#kviz-b
besedilo: »Sodi $n$: $1 + \tfrac1n$, največji pri $n = 2$, torej $\sup B = \max B = \tfrac32$. Lihi $n$: $-1 + \tfrac1n > -1$ in se poljubno približajo $-1$, zato $\inf B = -1$, minimuma ni.« -/
theorem kviz_b : (∀ n : ℕ, 1 ≤ n → Even n → (-1 : ℝ) ^ n + 1 / n = 1 + 1 / n ∧ (1 : ℝ) + 1 / n ≤ 1 + 1 / 2) ∧ IsLUB Bn (3 / 2) ∧ IsGreatest Bn (3 / 2) ∧
    (∀ n : ℕ, 1 ≤ n → Odd n → (-1 : ℝ) ^ n + 1 / n = -1 + 1 / n ∧ (-1 : ℝ) + 1 / n > -1) ∧ IsGLB Bn (-1) ∧ ¬ ∃ m, IsLeast Bn m :=
  ⟨fun _ h e => bn_sod h e, bn_max.isLUB, bn_max, fun _ h e => ⟨(bn_lih h e).1, (bn_lih h e).2.1⟩, bn_inf, brez_min bn_inf fun h => lt_irrefl _ (bn_gt _ h)⟩

example := kviz_b.1 2 (by norm_num) (by decide)
example := kviz_b.2.2.2.1 1 le_rfl (by decide)

end Evklid.Lekcije.UNI_ULFMF_ANALIZA1.MnoziceInRealnaStevila
