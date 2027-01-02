/-
vir: content/lessons/UNI-ULFKKT-KI2/toplotni-prenosniki.md
sha256: 61e46269efc89f2526aa3c1ecd414af36a9bb10b8757b20c2a67454e04cc54e8
Model: količine so realna števila v osnovnih enotah SI, enote so izpuščene; temperature so v °C, kjer nastopajo le razlike.
Prenosnik je opisan z bilancama in enačbo prenosa na košček površine (`Prenosnik`): dφ = U(T_t − T_h)dA, dT_t = −p dφ, dT_h = r dφ, kjer je
p = 1/C_t in r = 1/C_h v sotoku, r = −1/C_h v protitoku (površino štejemo od toplega vstopa), p = 0 pri kondenzaciji. Pogoji lekcije
(stacionarno, brez izgub, stalna U in c_p, čisti sotok ali protitok) so s tem predpostavke izrekov. Prehodnosti, prestopnosti in faktorji mašenja so
podatki. »≈« je dokazan z mejo napake (za nezaokroženo verigo računa).
Ni v Leanu: definicije in vrste prenosnikov, popravni faktor F (diagrami), temperatura stene v sotoku, analogija z opekami, fazna sprememba znotraj
prenosnika, izbira tlakov, cena in gospodarni razmik, nihanje U s pretokom, prvo vprašanje kviza, postopek, risbe in interaktivna skica.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFKKT_KI2.ToplotniPrenosniki

open Filter Topology MeasureTheory

/-- Logaritemska srednja temperaturna razlika; pri enakih razlikah je ta razlika (da je to limita, dokaže `enaki_razliki`). -/
noncomputable def lmtd (a b : ℝ) : ℝ := if a = b then a else (a - b) / Real.log (a / b)

/-- Prenosnik na površini [0, A]: φ(x) je tok, prenesen do mesta x, T_t in T_h sta temperaturi tekočin na mestu x. Predpostavke so enačba
prenosa dφ = U(T_t − T_h)dx ter bilanci dT_t = −p dφ in dT_h = r dφ. -/
structure Prenosnik (Tt Th φ : ℝ → ℝ) (U A p r : ℝ) : Prop where
  zac : φ 0 = 0
  tok : ∀ x ∈ Set.Icc 0 A, HasDerivAt φ (U * (Tt x - Th x)) x
  topla : ∀ x ∈ Set.Icc 0 A, HasDerivAt Tt (-(p * (U * (Tt x - Th x)))) x
  hladna : ∀ x ∈ Set.Icc 0 A, HasDerivAt Th (r * (U * (Tt x - Th x))) x

/-! ## Orodje: računanje z mejami -/

/-- pomozno -/
theorem iv_abs {x a b c e : ℝ} (h : a ≤ x ∧ x ≤ b) (h₁ : c - e ≤ a) (h₂ : b ≤ c + e) : |x - c| ≤ e :=
  abs_le.2 ⟨by linarith [h.1], by linarith [h.2]⟩

/-- pomozno -/
theorem iv_c (c : ℝ) : c ≤ c ∧ c ≤ c := ⟨le_rfl, le_rfl⟩

/-- pomozno -/
theorem iv_mul {x y a b c d : ℝ} (hx : a ≤ x ∧ x ≤ b) (hy : c ≤ y ∧ y ≤ d) (ha : 0 ≤ a) (hc : 0 ≤ c) :
    a * c ≤ x * y ∧ x * y ≤ b * d :=
  ⟨mul_le_mul hx.1 hy.1 hc (ha.trans hx.1), mul_le_mul hx.2 hy.2 (hc.trans hy.1) (ha.trans (hx.1.trans hx.2))⟩

/-- pomozno -/
theorem iv_div {x y a b c d : ℝ} (hx : a ≤ x ∧ x ≤ b) (hy : c ≤ y ∧ y ≤ d) (ha : 0 ≤ a) (hc : 0 < c) :
    a / d ≤ x / y ∧ x / y ≤ b / c :=
  ⟨div_le_div₀ (ha.trans hx.1) hx.1 (hc.trans_le hy.1) hy.2, div_le_div₀ (ha.trans (hx.1.trans hx.2)) hx.2 hc hy.1⟩

/-- pomozno -/
theorem iv_add {x y a b c d : ℝ} (hx : a ≤ x ∧ x ≤ b) (hy : c ≤ y ∧ y ≤ d) : a + c ≤ x + y ∧ x + y ≤ b + d :=
  ⟨add_le_add hx.1 hy.1, add_le_add hx.2 hy.2⟩

/-- pomozno -/
theorem iv_sub {x y a b c d : ℝ} (hx : a ≤ x ∧ x ≤ b) (hy : c ≤ y ∧ y ≤ d) : a - d ≤ x - y ∧ x - y ≤ b - c :=
  ⟨sub_le_sub hx.1 hy.2, sub_le_sub hx.2 hy.1⟩

/-- Razširitev meja na krajši števili.
pomozno -/
theorem iv_w {x a b c d : ℝ} (hx : a ≤ x ∧ x ≤ b) (h₁ : c ≤ a) (h₂ : b ≤ d) : c ≤ x ∧ x ≤ d :=
  ⟨h₁.trans hx.1, hx.2.trans h₂⟩

/-- pomozno -/
theorem iv_pi : 3.141592 ≤ Real.pi ∧ Real.pi ≤ 3.141593 := ⟨Real.pi_gt_d6.le, Real.pi_lt_d6.le⟩

/-- Meje za ln y, y = 2^k z, iz vrste za ln((1+x)/(1−x)).
pomozno -/
theorem iv_ln {y z a b : ℝ} (k n : ℕ) (e : y = 2 ^ k * z) (hz : 1 ≤ z)
    (ha : a ≤ k * 0.6931471803 + 2 * ∑ i ∈ Finset.range n, ((z - 1) / (z + 1)) ^ (2 * i + 1) / (2 * i + 1))
    (hb : k * 0.6931471808 + 2 * ((∑ i ∈ Finset.range n, ((z - 1) / (z + 1)) ^ (2 * i + 1) / (2 * i + 1)) +
      ((z - 1) / (z + 1)) ^ (2 * n + 1) / (1 - ((z - 1) / (z + 1)) ^ 2)) ≤ b) : a ≤ Real.log y ∧ Real.log y ≤ b := by
  have h0 : 0 ≤ (z - 1) / (z + 1) := div_nonneg (by linarith) (by linarith)
  have h1 : (z - 1) / (z + 1) < 1 := by rw [div_lt_one (by linarith)]; linarith
  have q : (1 + (z - 1) / (z + 1)) / (1 - (z - 1) / (z + 1)) = z := by
    have : z + 1 ≠ 0 := by linarith
    field_simp
    ring_nf
  have l := Real.sum_range_le_log_div h0 h1 n
  have u := Real.log_div_le_sum_range_add h0 h1 n
  rw [q] at l u
  have t1 := mul_le_mul_of_nonneg_left Real.log_two_gt_d9.le (Nat.cast_nonneg (α := ℝ) k)
  have t2 := mul_le_mul_of_nonneg_left Real.log_two_lt_d9.le (Nat.cast_nonneg (α := ℝ) k)
  rw [e, Real.log_mul (by positivity) (by linarith), Real.log_pow]
  constructor <;> linarith

/-- Funkcija z odvodom 0 na [a, b] je tam stalna.
pomozno -/
theorem stalna {f : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (h : ∀ x ∈ Set.Icc a b, HasDerivAt f 0 x) : f b = f a :=
  constant_of_has_deriv_right_zero (fun x hx => (h x hx).continuousAt.continuousWithinAt)
    (fun x hx => (h x ⟨hx.1, hx.2.le⟩).hasDerivWithinAt) b ⟨hab, le_rfl⟩

/-! ## Orodje: logaritemska sredina -/

/-- pomozno -/
theorem lmtd_ne {a b : ℝ} (h : a ≠ b) : lmtd a b = (a - b) / Real.log (a / b) := by simp [lmtd, h]

/-- pomozno -/
theorem lmtd_self (a : ℝ) : lmtd a a = a := by simp [lmtd]

/-- pomozno -/
theorem log_ne {a b : ℝ} (ha : 0 < a) (hb : 0 < b) (h : a ≠ b) : Real.log (a / b) ≠ 0 :=
  Real.log_ne_zero_of_pos_of_ne_one (div_pos ha hb) (fun e => h ((div_eq_one_iff_eq hb.ne').1 e))

/-- pomozno -/
theorem lmtd_log {a b : ℝ} (ha : 0 < a) (hb : 0 < b) : a - b = lmtd a b * Real.log (a / b) := by
  by_cases h : a = b
  · subst h; simp [div_self ha.ne']
  · rw [lmtd_ne h, div_mul_cancel₀ _ (log_ne ha hb h)]

/-- pomozno -/
theorem lmtd_comm (a b : ℝ) : lmtd a b = lmtd b a := by
  by_cases h : a = b
  · rw [h]
  · rw [lmtd_ne h, lmtd_ne (Ne.symm h), ← inv_div b a, Real.log_inv, div_neg, ← neg_div, neg_sub]

/-- pomozno -/
theorem lmtd_mem' {a b : ℝ} (hb : 0 < b) (h : b < a) : b < lmtd a b ∧ lmtd a b < a := by
  have ha := hb.trans h
  have l : 0 < Real.log (a / b) := Real.log_pos ((one_lt_div hb).2 h)
  have u := Real.log_lt_sub_one_of_pos (div_pos ha hb) (fun e => h.ne' ((div_eq_one_iff_eq hb.ne').1 e))
  have v := Real.log_lt_sub_one_of_pos (div_pos hb ha) (fun e => h.ne ((div_eq_one_iff_eq ha.ne').1 e))
  rw [← inv_div a b, Real.log_inv, inv_div] at v
  rw [lmtd_ne h.ne', lt_div_iff₀ l, div_lt_iff₀ l]
  constructor
  · calc b * Real.log (a / b) < b * (a / b - 1) := mul_lt_mul_of_pos_left u hb
      _ = a - b := by field_simp
  · calc a - b = a * (1 - b / a) := by field_simp
      _ < a * Real.log (a / b) := mul_lt_mul_of_pos_left (by linarith) ha

/-- pomozno -/
theorem lmtd_mem {a b : ℝ} (ha : 0 < a) (hb : 0 < b) : min a b ≤ lmtd a b ∧ lmtd a b ≤ max a b := by
  rcases lt_trichotomy a b with h | h | h
  · have := lmtd_mem' ha h
    rw [lmtd_comm, min_eq_left h.le, max_eq_right h.le]; exact ⟨this.1.le, this.2.le⟩
  · subst h; simp [lmtd_self]
  · have := lmtd_mem' hb h
    rw [min_eq_right h.le, max_eq_left h.le]; exact ⟨this.1.le, this.2.le⟩

/-- pomozno -/
theorem lmtd_pos {a b : ℝ} (ha : 0 < a) (hb : 0 < b) : 0 < lmtd a b := (lt_min ha hb).trans_le (lmtd_mem ha hb).1

/-- Meje za lmtd iz mej za logaritem.
pomozno -/
theorem iv_lmtd {a b l u m n : ℝ} (h : b < a) (k : l ≤ Real.log (a / b) ∧ Real.log (a / b) ≤ u) (hl : 0 < l)
    (h₁ : m ≤ (a - b) / u) (h₂ : (a - b) / l ≤ n) : m ≤ lmtd a b ∧ lmtd a b ≤ n := by
  rw [lmtd_ne h.ne']
  exact iv_w (iv_div (iv_c _) k (by linarith) hl) h₁ h₂

/-- Meje za površino iz enačbe prenosa.
pomozno -/
theorem iv_A {P U A L l u m n : ℝ} (hP : 0 ≤ P) (hU : 0 < U) (h : P = U * A * L) (hL : l ≤ L ∧ L ≤ u) (hl : 0 < l)
    (h₁ : m ≤ P / (U * u)) (h₂ : P / (U * l) ≤ n) : m ≤ A ∧ A ≤ n := by
  have L0 := hl.trans_le hL.1
  have e : A = P / (U * L) := by rw [h]; field_simp
  rw [e]
  exact iv_w (iv_div (iv_c P) (iv_mul (iv_c U) hL hU.le hl.le) hP (by positivity)) h₁ h₂

/-- Površina iz enačbe prenosa obstaja (za primere).
pomozno -/
theorem prica {P U L : ℝ} (hU : 0 < U) (hL : 0 < L) : P = U * (P / (U * L)) * L := by field_simp

/-- Vrsta G(s) = Σ 2s^(2k)/(2k+1) = (1/s)·ln((1+s)/(1−s)).
pomozno -/
theorem G_sum {s : ℝ} (h : |s| < 1) : Summable fun k : ℕ => 2 / (2 * (k : ℝ) + 1) * s ^ (2 * k) := by
  have g : Summable fun k : ℕ => 2 * (s ^ 2) ^ k :=
    (summable_geometric_of_lt_one (sq_nonneg s) (by rw [← sq_abs]; exact pow_lt_one₀ (abs_nonneg s) h two_ne_zero)).mul_left 2
  refine Summable.of_nonneg_of_le (fun k => ?_) (fun k => ?_) g
  · rw [pow_mul]; positivity
  · rw [pow_mul]
    refine mul_le_mul_of_nonneg_right ?_ (by positivity)
    rw [div_le_iff₀ (by positivity)]
    have : (0 : ℝ) ≤ k := Nat.cast_nonneg k
    linarith

/-- Vsota vrste iz `G_sum`. -/
noncomputable def G (s : ℝ) : ℝ := ∑' k : ℕ, 2 / (2 * (k : ℝ) + 1) * s ^ (2 * k)

/-- pomozno -/
theorem G_nic : G 0 = 2 := by
  unfold G
  rw [tsum_eq_single 0 (fun k hk => by rw [zero_pow (by omega), mul_zero])]
  norm_num

/-- pomozno -/
theorem G_log {s : ℝ} (h : |s| < 1) : s * G s = Real.log ((1 + s) / (1 - s)) := by
  have a := abs_lt.1 h
  rw [Real.log_div (by linarith) (by linarith), ← (Real.hasSum_log_sub_log_of_abs_lt_one h).tsum_eq, G, ← tsum_mul_left]
  exact tsum_congr fun k => by ring

/-- pomozno -/
theorem G_lt {s t : ℝ} (h : |s| < |t|) (ht : |t| < 1) : G s < G t := by
  refine Summable.tsum_lt_tsum (i := 1) (fun k => ?_) ?_ (G_sum (h.trans ht)) (G_sum ht)
  · rw [pow_mul, pow_mul, ← sq_abs s, ← sq_abs t]
    exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by positivity) (pow_le_pow_left₀ (abs_nonneg s) h.le 2) k) (by positivity)
  · have := pow_lt_pow_left₀ h (abs_nonneg s) two_ne_zero
    rw [sq_abs, sq_abs] at this
    norm_num; linarith

/-- pomozno -/
theorem G_poz {s : ℝ} (h : |s| < 1) : 0 < G s := by
  by_cases e : s = 0
  · rw [e, G_nic]; norm_num
  · have := G_lt (s := 0) (t := s) (by simpa using e) h
    rw [G_nic] at this; linarith

/-- pomozno -/
theorem lmtd_G {a b : ℝ} (ha : 0 < a) (hb : 0 < b) : |(a - b) / (a + b)| < 1 ∧ lmtd a b = (a + b) / G ((a - b) / (a + b)) := by
  have s : 0 < a + b := by positivity
  have h1 : |(a - b) / (a + b)| < 1 := by
    rw [abs_div, abs_of_pos s, div_lt_one s, abs_lt]; constructor <;> linarith
  refine ⟨h1, ?_⟩
  by_cases h : a = b
  · subst h; rw [lmtd_self, sub_self, zero_div, G_nic]; ring
  · have g := G_log h1
    have q : (1 + (a - b) / (a + b)) / (1 - (a - b) / (a + b)) = a / b := by
      have : (1 - (a - b) / (a + b)) = 2 * b / (a + b) := by field_simp; ring
      rw [this]; field_simp; ring
    rw [q] at g
    have G0 := (G_poz h1).ne'
    have n : a - b ≠ 0 := sub_ne_zero.2 h
    rw [lmtd_ne h, ← g]; field_simp

/-- pomozno -/
theorem lmtd_razmik {a b a' b' : ℝ} (ha : 0 < a) (hb : 0 < b) (ha' : 0 < a') (hb' : 0 < b') (hs : a + b = a' + b') (h : |a' - b'| < |a - b|) :
    lmtd a b < lmtd a' b' := by
  have s : 0 < a' + b' := by positivity
  obtain ⟨l1, e1⟩ := lmtd_G ha hb
  obtain ⟨l2, e2⟩ := lmtd_G ha' hb'
  rw [e1, e2, hs]
  rw [hs] at l1
  refine div_lt_div_of_pos_left s (G_poz l2) (G_lt ?_ l1)
  rw [abs_div, abs_div]
  exact div_lt_div_of_pos_right h (abs_pos.2 s.ne')

/-- pomozno -/
theorem lmtd_aritm {a b : ℝ} (ha : 0 < a) (hb : 0 < b) (h : a ≠ b) : lmtd a b < (a + b) / 2 := by
  have := lmtd_razmik (a' := (a + b) / 2) (b' := (a + b) / 2) ha hb (by positivity) (by positivity) (by ring)
    (by rw [sub_self, abs_zero]; exact abs_pos.2 (sub_ne_zero.2 h))
  rwa [lmtd_self] at this

/-! ## Orodje: potek v prenosniku -/

section
variable {Tt Th φ : ℝ → ℝ} {U A p r : ℝ}

/-- pomozno -/
theorem lin (h : Prenosnik Tt Th φ U A p r) {x : ℝ} (hx : x ∈ Set.Icc 0 A) : Tt x = Tt 0 - p * φ x ∧ Th x = Th 0 + r * φ x := by
  have s : ∀ y ∈ Set.Icc 0 x, y ∈ Set.Icc 0 A := fun y hy => ⟨hy.1, hy.2.trans hx.2⟩
  have a := stalna (f := fun y => Tt y + p * φ y) hx.1 fun y hy =>
    ((h.topla y (s y hy)).add ((h.tok y (s y hy)).const_mul p)).congr_deriv (by ring)
  have b := stalna (f := fun y => Th y - r * φ y) hx.1 fun y hy =>
    ((h.hladna y (s y hy)).sub ((h.tok y (s y hy)).const_mul r)).congr_deriv (by ring)
  simp only [h.zac, mul_zero, add_zero, sub_zero] at a b
  constructor <;> linarith

/-- pomozno -/
theorem potek (h : Prenosnik Tt Th φ U A p r) {x : ℝ} (hx : x ∈ Set.Icc 0 A) :
    Tt x - Th x = (Tt 0 - Th 0) * Real.exp (-((p + r) * U * x)) := by
  have s : ∀ y ∈ Set.Icc 0 x, y ∈ Set.Icc 0 A := fun y hy => ⟨hy.1, hy.2.trans hx.2⟩
  have a := stalna (f := fun y => (Tt y - Th y) * Real.exp ((p + r) * U * y)) hx.1 fun y hy =>
    (((h.topla y (s y hy)).sub (h.hladna y (s y hy))).mul (((hasDerivAt_id y).const_mul ((p + r) * U)).exp)).congr_deriv
      (by simp only [Pi.sub_apply, id]; ring)
  simp only [mul_zero, Real.exp_zero, mul_one] at a
  rw [← a, mul_assoc, ← Real.exp_add, add_neg_cancel, Real.exp_zero, mul_one]

/-- pomozno -/
theorem enak_tok (h : Prenosnik Tt Th φ U A p r) (hA : 0 ≤ A) (hK : p + r = 0) : φ A = U * A * (Tt 0 - Th 0) := by
  have a := stalna (f := fun y => φ y - U * (Tt 0 - Th 0) * y) hA fun y hy =>
    ((h.tok y hy).sub ((hasDerivAt_id y).const_mul (U * (Tt 0 - Th 0)))).congr_deriv (by rw [potek h hy, hK]; simp)
  simp only [h.zac, mul_zero, sub_zero] at a
  linarith

/-- pomozno -/
theorem glavni (h : Prenosnik Tt Th φ U A p r) (hA : 0 ≤ A) (hD : 0 < Tt 0 - Th 0) :
    0 < Tt A - Th A ∧ φ A = U * A * lmtd (Tt 0 - Th 0) (Tt A - Th A) := by
  have m : A ∈ Set.Icc 0 A := ⟨hA, le_rfl⟩
  have e := potek h m
  have D1 : 0 < Tt A - Th A := by rw [e]; positivity
  refine ⟨D1, ?_⟩
  by_cases hK : p + r = 0
  · have : Tt A - Th A = Tt 0 - Th 0 := by rw [e, hK]; simp
    rw [this, lmtd_self, enak_tok h hA hK]
  · have l : Real.log ((Tt 0 - Th 0) / (Tt A - Th A)) = (p + r) * U * A := by
      rw [e, Real.exp_neg, div_mul_eq_div_div, div_self hD.ne', one_div, inv_inv, Real.log_exp]
    have g := lmtd_log hD D1
    rw [l] at g
    have c := lin h m
    refine mul_left_cancel₀ hK ?_
    linear_combination g + c.1 - c.2

end

/-- Rešitev enačb prenosnika z danima temperaturama na začetku. -/
noncomputable def vφ (U p r T₁ H₁ : ℝ) : ℝ → ℝ := fun x => (T₁ - H₁) / (p + r) * (1 - Real.exp (-((p + r) * U * x)))

/-- Model ima rešitev, zato predpostavke izrekov niso protislovne.
pomozno -/
theorem resitev (U A p r T₁ H₁ : ℝ) (hK : p + r ≠ 0) :
    Prenosnik (fun x => T₁ - p * vφ U p r T₁ H₁ x) (fun x => H₁ + r * vφ U p r T₁ H₁ x) (vφ U p r T₁ H₁) U A p r := by
  have d : ∀ x, HasDerivAt (vφ U p r T₁ H₁) (U * ((T₁ - p * vφ U p r T₁ H₁ x) - (H₁ + r * vφ U p r T₁ H₁ x))) x := fun x =>
    (((((hasDerivAt_id x).const_mul ((p + r) * U)).neg.exp).const_sub 1).const_mul ((T₁ - H₁) / (p + r))).congr_deriv
      (by simp only [vφ, id, Pi.neg_apply]; field_simp; ring)
  exact ⟨by simp [vφ], fun x _ => d x, fun x _ => (((d x).const_mul p).const_sub T₁).congr_deriv (by ring),
    fun x _ => (((d x).const_mul r).const_add H₁).congr_deriv (by ring)⟩

/-- Protitok z danima vstopnima temperaturama (T₁ na začetku, H₂ na koncu površine) obstaja.
pomozno -/
theorem obstaja_protitok (U A p r T₁ H₂ : ℝ) (hU : 0 < U) (hA : 0 < A) (hr : r < 0) (hK : p + r ≠ 0) :
    ∃ Tt Th φ : ℝ → ℝ, Prenosnik Tt Th φ U A p r ∧ Tt 0 = T₁ ∧ Th A = H₂ := by
  set w := 1 / (p + r) * (1 - Real.exp (-((p + r) * U * A))) with hw
  have w0 : 0 < w := by
    rcases lt_or_gt_of_ne hK with k | k
    · have : 1 < Real.exp (-((p + r) * U * A)) := Real.one_lt_exp_iff.2 (by have := mul_pos (mul_pos (neg_pos.2 k) hU) hA; linarith)
      exact mul_pos_of_neg_of_neg (one_div_neg.2 k) (by linarith)
    · have : Real.exp (-((p + r) * U * A)) < 1 := Real.exp_lt_one_iff.2 (by have := mul_pos (mul_pos k hU) hA; linarith)
      exact mul_pos (one_div_pos.2 k) (by linarith)
  have n : 1 - r * w ≠ 0 := by have := mul_pos (neg_pos.2 hr) w0; linarith
  refine ⟨_, _, _, resitev U A p r T₁ ((H₂ - T₁ * r * w) / (1 - r * w)) hK, by simp [vφ], ?_⟩
  have : ∀ H, vφ U p r T₁ H A = (T₁ - H) * w := fun H => by rw [hw, vφ]; ring
  simp only [this]
  field_simp; ring

/-! ## Meje za številske vrednosti -/

/-- pomozno -/
theorem ln_35_25 : 0.3364722 ≤ Real.log (35 / 25) ∧ Real.log (35 / 25) ≤ 0.3364723 :=
  iv_ln (z := 7/5) 0 8 (by norm_num) (by norm_num) (by norm_num [Finset.sum_range_succ]) (by norm_num [Finset.sum_range_succ])

/-- pomozno -/
theorem lm_35_25 : 29.7201 ≤ lmtd 35 25 ∧ lmtd 35 25 ≤ 29.7202 :=
  iv_lmtd (by norm_num) ln_35_25 (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem ln_45_15 : 1.0986122 ≤ Real.log (45 / 15) ∧ Real.log (45 / 15) ≤ 1.0986124 :=
  iv_ln (z := 3/2) 1 8 (by norm_num) (by norm_num) (by norm_num [Finset.sum_range_succ]) (by norm_num [Finset.sum_range_succ])

/-- pomozno -/
theorem lm_45_15 : 27.3071 ≤ lmtd 45 15 ∧ lmtd 45 15 ≤ 27.3072 :=
  iv_lmtd (by norm_num) ln_45_15 (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem ln_50_30 : 0.5108256 ≤ Real.log (50 / 30) ∧ Real.log (50 / 30) ≤ 0.5108257 :=
  iv_ln (z := 5/3) 0 8 (by norm_num) (by norm_num) (by norm_num [Finset.sum_range_succ]) (by norm_num [Finset.sum_range_succ])

/-- pomozno -/
theorem lm_50_30 : 39.1522 ≤ lmtd 50 30 ∧ lmtd 50 30 ≤ 39.1524 :=
  iv_lmtd (by norm_num) ln_50_30 (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem ln_100_40 : 0.9162907 ≤ Real.log (100 / 40) ∧ Real.log (100 / 40) ≤ 0.9162908 :=
  iv_ln (z := 5/4) 1 8 (by norm_num) (by norm_num) (by norm_num [Finset.sum_range_succ]) (by norm_num [Finset.sum_range_succ])

/-- pomozno -/
theorem lm_100_40 : 65.4813 ≤ lmtd 100 40 ∧ lmtd 100 40 ≤ 65.4815 :=
  iv_lmtd (by norm_num) ln_100_40 (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem ln_57_27 : 0.7472143 ≤ Real.log (57 / 27) ∧ Real.log (57 / 27) ≤ 0.7472145 :=
  iv_ln (z := 19/18) 1 8 (by norm_num) (by norm_num) (by norm_num [Finset.sum_range_succ]) (by norm_num [Finset.sum_range_succ])

/-- pomozno -/
theorem lm_57_27 : 40.1490 ≤ lmtd 57 27 ∧ lmtd 57 27 ≤ 40.1492 :=
  iv_lmtd (by norm_num) ln_57_27 (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem ln_77_7 : 2.3978952 ≤ Real.log (77 / 7) ∧ Real.log (77 / 7) ≤ 2.3978953 :=
  iv_ln (z := 11/8) 3 8 (by norm_num) (by norm_num) (by norm_num [Finset.sum_range_succ]) (by norm_num [Finset.sum_range_succ])

/-- pomozno -/
theorem lm_77_7 : 29.1922 ≤ lmtd 77 7 ∧ lmtd 77 7 ≤ 29.1923 :=
  iv_lmtd (by norm_num) ln_77_7 (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem ln_45_27 : 0.5108256 ≤ Real.log (45 / 27) ∧ Real.log (45 / 27) ≤ 0.5108257 :=
  iv_ln (z := 5/3) 0 8 (by norm_num) (by norm_num) (by norm_num [Finset.sum_range_succ]) (by norm_num [Finset.sum_range_succ])

/-- pomozno -/
theorem lm_45_27 : 35.2370 ≤ lmtd 45 27 ∧ lmtd 45 27 ≤ 35.2371 :=
  iv_lmtd (by norm_num) ln_45_27 (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem ln_63_58 : 0.0826916 ≤ Real.log (63 / 58) ∧ Real.log (63 / 58) ≤ 0.0826918 :=
  iv_ln (z := 63/58) 0 8 (by norm_num) (by norm_num) (by norm_num [Finset.sum_range_succ]) (by norm_num [Finset.sum_range_succ])

/-- pomozno -/
theorem lm_63_58 : 60.4654 ≤ lmtd 63 58 ∧ lmtd 63 58 ≤ 60.4657 :=
  iv_lmtd (by norm_num) ln_63_58 (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem ln_70_10 : 1.9459101 ≤ Real.log (70 / 10) ∧ Real.log (70 / 10) ≤ 1.9459102 :=
  iv_ln (z := 7/4) 2 8 (by norm_num) (by norm_num) (by norm_num [Finset.sum_range_succ]) (by norm_num [Finset.sum_range_succ])

/-- pomozno -/
theorem lm_70_10 : 30.8338 ≤ lmtd 70 10 ∧ lmtd 70 10 ≤ 30.8340 :=
  iv_lmtd (by norm_num) ln_70_10 (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem ln_45_35 : 0.2513144 ≤ Real.log (45 / 35) ∧ Real.log (45 / 35) ≤ 0.2513145 :=
  iv_ln (z := 9/7) 0 8 (by norm_num) (by norm_num) (by norm_num [Finset.sum_range_succ]) (by norm_num [Finset.sum_range_succ])

/-- pomozno -/
theorem lm_45_35 : 39.7907 ≤ lmtd 45 35 ∧ lmtd 45 35 ≤ 39.7909 :=
  iv_lmtd (by norm_num) ln_45_35 (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem ln_40_10 : 1.3862943 ≤ Real.log (40 / 10) ∧ Real.log (40 / 10) ≤ 1.3862944 :=
  iv_ln (z := 1) 2 8 (by norm_num) (by norm_num) (by norm_num [Finset.sum_range_succ]) (by norm_num [Finset.sum_range_succ])

/-- pomozno -/
theorem lm_40_10 : 21.6404 ≤ lmtd 40 10 ∧ lmtd 40 10 ≤ 21.6405 :=
  iv_lmtd (by norm_num) ln_40_10 (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem ln_60_20 : 1.0986122 ≤ Real.log (60 / 20) ∧ Real.log (60 / 20) ≤ 1.0986124 :=
  iv_ln (z := 3/2) 1 8 (by norm_num) (by norm_num) (by norm_num [Finset.sum_range_succ]) (by norm_num [Finset.sum_range_succ])

/-- pomozno -/
theorem lm_60_20 : 36.4095 ≤ lmtd 60 20 ∧ lmtd 60 20 ≤ 36.4096 :=
  iv_lmtd (by norm_num) ln_60_20 (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem ln_60_30 : 0.6931471 ≤ Real.log (60 / 30) ∧ Real.log (60 / 30) ≤ 0.6931473 :=
  iv_ln (z := 1) 1 8 (by norm_num) (by norm_num) (by norm_num [Finset.sum_range_succ]) (by norm_num [Finset.sum_range_succ])

/-- pomozno -/
theorem lm_60_30 : 43.2808 ≤ lmtd 60 30 ∧ lmtd 60 30 ≤ 43.2809 :=
  iv_lmtd (by norm_num) ln_60_30 (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem ln_60_10 : 1.7917594 ≤ Real.log (60 / 10) ∧ Real.log (60 / 10) ≤ 1.7917595 :=
  iv_ln (z := 3/2) 2 8 (by norm_num) (by norm_num) (by norm_num [Finset.sum_range_succ]) (by norm_num [Finset.sum_range_succ])

/-- pomozno -/
theorem lm_60_10 : 27.9055 ≤ lmtd 60 10 ∧ lmtd 60 10 ≤ 27.9056 :=
  iv_lmtd (by norm_num) ln_60_10 (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem ln_80_40 : 0.6931471 ≤ Real.log (80 / 40) ∧ Real.log (80 / 40) ≤ 0.6931473 :=
  iv_ln (z := 1) 1 8 (by norm_num) (by norm_num) (by norm_num [Finset.sum_range_succ]) (by norm_num [Finset.sum_range_succ])

/-- pomozno -/
theorem lm_80_40 : 57.7077 ≤ lmtd 80 40 ∧ lmtd 80 40 ≤ 57.7079 :=
  iv_lmtd (by norm_num) ln_80_40 (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem ln_10_1 : 2.3025850 ≤ Real.log (10 / 1) ∧ Real.log (10 / 1) ≤ 2.3025852 :=
  iv_ln (z := 5/4) 3 8 (by norm_num) (by norm_num) (by norm_num [Finset.sum_range_succ]) (by norm_num [Finset.sum_range_succ])

/-- pomozno -/
theorem lm_10_1 : 3.9086 ≤ lmtd 10 1 ∧ lmtd 10 1 ≤ 3.9087 :=
  iv_lmtd (by norm_num) ln_10_1 (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem ln_2_1 : 0.6931471 ≤ Real.log (2 / 1) ∧ Real.log (2 / 1) ≤ 0.6931473 :=
  iv_ln (z := 1) 1 8 (by norm_num) (by norm_num) (by norm_num [Finset.sum_range_succ]) (by norm_num [Finset.sum_range_succ])

/-- pomozno -/
theorem lm_2_1 : 1.4426 ≤ lmtd 2 1 ∧ lmtd 2 1 ≤ 1.4428 :=
  iv_lmtd (by norm_num) ln_2_1 (by norm_num) (by norm_num) (by norm_num)

/-! ## Uvod -/

/-- Mešanje enakih mas v loncu: bilanca da 50 °C. V protitoku je izid 20 °C in 80 °C skladen z bilanco, razlika med tekočinama na obeh koncih
je 10 K, entropija (na enoto mc) pa naraste, zato drugi zakon ni kršen; hladna izstopi toplejša od tople.
trditev: UNI-ULFKKT-KI2/toplotni-prenosniki#lonec-in-protitok
besedilo: »Hladna voda lahko izstopi z $80\,^\circ\mathrm{C}$, topla pa z $20\,^\circ\mathrm{C}$. Hladna je na koncu **toplejša** od tople in noben zakon termodinamike ni kršen.« -/
theorem lonec_in_protitok (m c T : ℝ) (hm : 0 < m) (hc : 0 < c) (h : m * c * (90 - T) = m * c * (T - 10)) :
    T = 50 ∧ m * c * (90 - 20) = m * c * (80 - 10) ∧ (90 - 80 : ℝ) = 10 ∧ (20 - 10 : ℝ) = 10 ∧ (20 : ℝ) < 80 ∧
      0 < Real.log ((20 + 273.15) / (90 + 273.15)) + Real.log ((80 + 273.15) / (10 + 273.15)) := by
  have := mul_left_cancel₀ (mul_pos hm hc).ne' h
  refine ⟨by linarith, by ring, by norm_num, by norm_num, by norm_num, ?_⟩
  rw [← Real.log_mul (by norm_num) (by norm_num)]
  exact Real.log_pos (by norm_num)

example := lonec_in_protitok 1 1 50 one_pos one_pos (by norm_num)

/-- Tak izid res sledi iz modela: pri enakih kapacitetah (C = 1) in U = 1, A = 7 rešitev enačb protitoka da izstopa 20 in 80 °C.
trditev: UNI-ULFKKT-KI2/toplotni-prenosniki#protitok-prehiti
besedilo: »V njem lahko hladna tekočina izstopi toplejša od izstopajoče tople, v sotoku nikoli.« -/
theorem protitok_prehiti : (∃ Tt Th φ : ℝ → ℝ, Prenosnik Tt Th φ 1 7 1 (-1) ∧ Tt 0 = 90 ∧ Th 7 = 10 ∧ Tt 7 = 20 ∧ Th 0 = 80 ∧ Tt 7 < Th 0) ∧
    ∀ (Tt Th φ : ℝ → ℝ) (U A p r : ℝ), Prenosnik Tt Th φ U A p r → 0 ≤ A → Th 0 < Tt 0 → Th A < Tt A := by
  refine ⟨⟨fun x => 90 - 10 * x, fun x => 80 - 10 * x, fun x => 10 * x, ⟨by norm_num, fun x _ => ?_, fun x _ => ?_, fun x _ => ?_⟩, by norm_num,
    by norm_num, by norm_num, by norm_num, by norm_num⟩, fun Tt Th φ U A p r h hA h0 => sub_pos.1 (glavni h hA (sub_pos.2 h0)).1⟩
  · exact ((hasDerivAt_id x).const_mul 10).congr_deriv (by ring)
  · exact (((hasDerivAt_id x).const_mul 10).const_sub 90).congr_deriv (by ring)
  · exact (((hasDerivAt_id x).const_mul 10).const_sub 80).congr_deriv (by ring)

example := protitok_prehiti.2 _ _ _ 1 1 1 1 (resitev 1 1 1 1 1 0 (by norm_num)) zero_le_one (by simp [vφ])

/-- Regenerator: 95 % od 68 K je 64,6 K, hladno mleko pride z 68,6 °C, do 72 °C manjka 3,4 K; pri isti tekočini in istem pretoku je taka tudi
razlika na drugem koncu.
trditev: UNI-ULFKKT-KI2/toplotni-prenosniki#regenerator
besedilo: »Hladno mleko pride iz njega že s $68{,}6\,^\circ\mathrm{C}$, grelnik doda le zadnje $3{,}4\,\mathrm{K}$.« -/
theorem regenerator (H T : ℝ) (h : H - 4 = 0.95 * (72 - 4)) (h' : 72 - T = H - 4) : H = 68.6 ∧ 72 - H = 3.4 ∧ T - 4 = 3.4 := by
  norm_num at h h'
  refine ⟨?_, ?_, ?_⟩ <;> norm_num <;> linarith

example := regenerator 68.6 7.4 (by norm_num) (by norm_num)

/-! ## Dvojna cev in pet odsekov -/

/-- Bilanca laboratorijske cevi.
trditev: UNI-ULFKKT-KI2/toplotni-prenosniki#bilanca-cevi
besedilo: »Topla voda odda $0{,}050 \cdot 4180 \cdot 20\,\mathrm{W} = 4180\,\mathrm{W}$, hladna sprejme $0{,}100 \cdot 4180 \cdot 10\,\mathrm{W} = 4180\,\mathrm{W}$.« -/
theorem bilanca_cevi : (0.050 * 4180 * (60 - 40) : ℝ) = 4180 ∧ (0.100 * 4180 * (25 - 15) : ℝ) = 4180 ∧ (60 - 25 : ℝ) = 35 ∧ (40 - 15 : ℝ) = 25 := by
  norm_num

/-- Pet odsekov s po petino toka: razlike v sredinah so 34, 32, 30, 28, 26 K (na začetku odseka i sta 35 − 2i in na koncu 33 − 2i).
trditev: UNI-ULFKKT-KI2/toplotni-prenosniki#pet-odsekov-razlike
besedilo: »Topla voda se v vsakem ohladi za $4\,\mathrm{K}$, hladna segreje za $2\,\mathrm{K}$, razlika se torej od odseka do odseka spremeni za $2\,\mathrm{K}$. V sredinah odsekov je $34$, $32$, $30$, $28$ in $26\,\mathrm{K}$.« -/
theorem pet_odsekov_razlike (Tt Th : ℝ → ℝ) (ht : ∀ φ, Tt φ = 60 - φ / (0.050 * 4180)) (hh : ∀ φ, Th φ = 25 - φ / (0.100 * 4180)) :
    (4180 / 5 : ℝ) = 836 ∧ (∀ φ, Tt φ - Tt (φ + 836) = 4 ∧ Th φ - Th (φ + 836) = 2) ∧
      ∀ i : ℕ, Tt (836 * (i + 1 / 2)) - Th (836 * (i + 1 / 2)) = 34 - 2 * i := by
  refine ⟨by norm_num, fun φ => ?_, fun i => ?_⟩
  · simp only [ht, hh]; constructor <;> ring
  · simp only [ht, hh]; ring

example := pet_odsekov_razlike (fun φ => 60 - φ / (0.050 * 4180)) (fun φ => 25 - φ / (0.100 * 4180)) (fun _ => rfl) (fun _ => rfl)

/-- Površine odsekov (na 0,00005) in njihova vsota (na 0,0005).
trditev: UNI-ULFKKT-KI2/toplotni-prenosniki#pet-odsekov-povrsine
besedilo: »| 1 | $34$ | $0{,}0224$ | | 2 | $32$ | $0{,}0238$ | | 3 | $30$ | $0{,}0253$ | | 4 | $28$ | $0{,}0271$ | | 5 | $26$ | $0{,}0292$ | Vsota je približno $0{,}128\,\mathrm{m^2}$.« -/
theorem pet_odsekov_povrsine : |(836 / (1100 * 34) : ℝ) - 0.0224| ≤ 0.00005 ∧ |(836 / (1100 * 32) : ℝ) - 0.0238| ≤ 0.00005 ∧
    |(836 / (1100 * 30) : ℝ) - 0.0253| ≤ 0.00005 ∧ |(836 / (1100 * 28) : ℝ) - 0.0271| ≤ 0.00005 ∧ |(836 / (1100 * 26) : ℝ) - 0.0292| ≤ 0.00005 ∧
    |(836 / (1100 * 34) + 836 / (1100 * 32) + 836 / (1100 * 30) + 836 / (1100 * 28) + 836 / (1100 * 26) : ℝ) - 0.128| ≤ 0.0005 := by
  norm_num [abs_le]

/-- Srednja razlika, ki da isto površino.
trditev: UNI-ULFKKT-KI2/toplotni-prenosniki#pet-odsekov-srednja
besedilo: »morala biti $\Delta T_\mathrm{sr} = 4180/(1100 \cdot 0{,}128)\,\mathrm{K} \approx 29{,}7\,\mathrm{K}$. To je malo **manj** od aritmetične sredine $30\,\mathrm{K}$« -/
theorem pet_odsekov_srednja : |(4180 / (1100 * 0.128) : ℝ) - 29.7| ≤ 0.05 ∧ (4180 / (1100 * 0.128) : ℝ) < (35 + 25) / 2 := by
  norm_num [abs_le]

/-! ## Bilanca in izrek -/

/-- Bilanci iz modela: v sotoku in v protitoku je tok enak spremembi temperature krat kapaciteta (izstop hladne je v protitoku na začetku
površine).
trditev: UNI-ULFKKT-KI2/toplotni-prenosniki#bilanca
besedilo: »$$\Phi = C_\mathrm{t}\,(T_\mathrm{t1} - T_\mathrm{t2})$$ $$\Phi = C_\mathrm{h}\,(T_\mathrm{h2} - T_\mathrm{h1})$$« -/
theorem bilanca (Tt Th φ : ℝ → ℝ) (U A Ct Ch r : ℝ) (hA : 0 ≤ A) (ht : 0 < Ct) (hh : 0 < Ch) (h : Prenosnik Tt Th φ U A (1 / Ct) r) :
    φ A = Ct * (Tt 0 - Tt A) ∧ (r = 1 / Ch → φ A = Ch * (Th A - Th 0)) ∧ (r = -(1 / Ch) → φ A = Ch * (Th 0 - Th A)) := by
  obtain ⟨a, b⟩ := lin h ⟨hA, le_rfl⟩
  refine ⟨by rw [a]; field_simp; ring, ?_, ?_⟩ <;> rintro rfl <;> rw [b] <;> field_simp <;> ring

example := bilanca _ _ _ 1 1 1 1 (1 / 1) zero_le_one one_pos one_pos (resitev 1 1 (1 / 1) (1 / 1) 1 0 (by norm_num))
example := (bilanca _ _ _ 1 1 1 1 (1 / 1) zero_le_one one_pos one_pos (resitev 1 1 (1 / 1) (1 / 1) 1 0 (by norm_num))).2.1 rfl
example := (bilanca _ _ _ 1 1 1 2 (-(1 / 2)) zero_le_one one_pos two_pos (resitev 1 1 (1 / 1) (-(1 / 2)) 1 0 (by norm_num))).2.2 rfl

/-- Glavni izrek iz enačbe prenosa in bilanc na dA: velja za katera koli stalna p in r, torej za sotok, protitok in kondenzacijo. Razlika na
drugem koncu je pozitivna, če je na prvem.
trditev: UNI-ULFKKT-KI2/toplotni-prenosniki#izrek-lmtd
besedilo: »$$\Phi = UA\,\Delta T_\mathrm{ln}, \qquad \Delta T_\mathrm{ln} = \frac{\Delta T_1 - \Delta T_2}{\ln(\Delta T_1/\Delta T_2)},$$« -/
theorem izrek_lmtd (Tt Th φ : ℝ → ℝ) (U A p r a b : ℝ) (hA : 0 ≤ A) (h : Prenosnik Tt Th φ U A p r) (ha : a = Tt 0 - Th 0) (hb : b = Tt A - Th A)
    (h0 : 0 < a) : 0 < b ∧ φ A = U * A * lmtd a b ∧ (a ≠ b → φ A = U * A * ((a - b) / Real.log (a / b))) ∧ (a = b → φ A = U * A * a) := by
  subst ha hb
  obtain ⟨p1, e⟩ := glavni h hA h0
  exact ⟨p1, e, fun n => by rw [e, lmtd_ne n], fun n => by rw [e, ← n, lmtd_self]⟩

example := izrek_lmtd _ _ _ 1 1 1 1 _ _ zero_le_one (resitev 1 1 1 1 1 0 (by norm_num)) rfl rfl (by simp [vφ])

/-- Koraki izpeljave: razlika je linearna v prenesenem toku z navedenim naklonom (Φ ≠ 0) in ln(ΔT₂/ΔT₁) = (ΔT₂ − ΔT₁)UA/Φ.
trditev: UNI-ULFKKT-KI2/toplotni-prenosniki#izpeljava
besedilo: »Integriramo po vsej površini: $\ln(\Delta T_2/\Delta T_1) = (\Delta T_2 - \Delta T_1)\,UA/\Phi$.« -/
theorem izpeljava (Tt Th φ : ℝ → ℝ) (U A p r : ℝ) (hA : 0 ≤ A) (h : Prenosnik Tt Th φ U A p r) (h0 : 0 < Tt 0 - Th 0) (hφ : φ A ≠ 0) :
    (∀ x ∈ Set.Icc 0 A, Tt x - Th x = (Tt 0 - Th 0) + ((Tt A - Th A) - (Tt 0 - Th 0)) / φ A * φ x) ∧
      Real.log ((Tt A - Th A) / (Tt 0 - Th 0)) = ((Tt A - Th A) - (Tt 0 - Th 0)) * (U * A) / φ A := by
  have m : A ∈ Set.Icc 0 A := ⟨hA, le_rfl⟩
  have c := lin h m
  have k : ((Tt A - Th A) - (Tt 0 - Th 0)) / φ A = -(p + r) := by
    rw [div_eq_iff hφ, c.1, c.2]; ring
  constructor
  · intro x hx
    have d := lin h hx
    rw [k, d.1, d.2]; ring
  · rw [mul_comm, mul_div_assoc, k, potek h m, mul_comm (Tt 0 - Th 0), mul_div_assoc, div_self h0.ne', mul_one, Real.log_exp]; ring

example := izpeljava _ _ _ 1 1 1 1 zero_le_one (resitev 1 1 1 1 1 0 (by norm_num)) (by simp [vφ])
  (by unfold vφ; have : Real.exp (-((1 + 1) * 1 * 1)) < 1 := Real.exp_lt_one_iff.2 (by norm_num)
      exact mul_ne_zero (by norm_num) (by linarith))

/-- Laboratorijska cev v protitoku: ΔT_ln (na 0,005) in površina (na 0,0005).
trditev: UNI-ULFKKT-KI2/toplotni-prenosniki#cev-protitok
besedilo: »Za laboratorijsko cev je $\Delta T_\mathrm{ln} = (35 - 25)/\ln(35/25) \approx 29{,}72\,\mathrm{K}$ in $A = 4180/(1100 \cdot 29{,}72)\,\mathrm{m^2} \approx 0{,}128\,\mathrm{m^2}$.« -/
theorem cev_protitok (A : ℝ) (h : 4180 = 1100 * A * lmtd (60 - 25) (40 - 15)) : |lmtd 35 25 - 29.72| ≤ 0.005 ∧ |A - 0.128| ≤ 0.0005 := by
  rw [show (60 - 25 : ℝ) = 35 by norm_num, show (40 - 15 : ℝ) = 25 by norm_num] at h
  exact ⟨iv_abs lm_35_25 (by norm_num) (by norm_num),
    iv_abs (iv_A (by norm_num) (by norm_num) h lm_35_25 (by norm_num) le_rfl le_rfl) (by norm_num) (by norm_num)⟩

example := cev_protitok _ (prica (by norm_num) (lmtd_pos (by norm_num) (by norm_num)))

/-- Enaki razliki: ΔT_ln je limita izraza (a − b)/ln(a/b), ko gre b proti a; v protitoku z enakima kapacitetama je razlika povsod enaka in
Φ = UA·ΔT.
trditev: UNI-ULFKKT-KI2/toplotni-prenosniki#enaki-razliki
besedilo: »naklon v koraku 1 je $0$, zato je $\Delta T$ povsod enaka in srednja razlika je kar $3{,}4\,\mathrm{K}$. Isto dobimo z limito. Do tega pride pri protitoku z enakima kapacitetama tokov.« -/
theorem enaki_razliki (a : ℝ) (ha : 0 < a) : lmtd a a = a ∧ Tendsto (fun b => (a - b) / Real.log (a / b)) (𝓝[≠] a) (𝓝 a) ∧
    ∀ (Tt Th φ : ℝ → ℝ) (U A C : ℝ), 0 ≤ A → Prenosnik Tt Th φ U A (1 / C) (-(1 / C)) → Tt 0 - Th 0 = a →
      (∀ x ∈ Set.Icc 0 A, Tt x - Th x = a) ∧ φ A = U * A * a := by
  refine ⟨lmtd_self a, ?_, fun Tt Th φ U A C hA h h0 => ⟨fun x hx => ?_, ?_⟩⟩
  · have t : Tendsto (fun b => lmtd a b) (𝓝[≠] a) (𝓝 a) := by
      have i : Tendsto (fun b : ℝ => b) (𝓝[≠] a) (𝓝 a) := nhdsWithin_le_nhds
      have p : ∀ᶠ b in 𝓝[≠] a, 0 < b := i.eventually (lt_mem_nhds ha)
      have l := (tendsto_const_nhds (x := a)).min i
      have u := (tendsto_const_nhds (x := a)).max i
      rw [min_self] at l
      rw [max_self] at u
      exact tendsto_of_tendsto_of_tendsto_of_le_of_le' l u (p.mono fun b hb => (lmtd_mem ha hb).1) (p.mono fun b hb => (lmtd_mem ha hb).2)
    refine t.congr' ?_
    filter_upwards [self_mem_nhdsWithin] with b hb
    exact lmtd_ne (Ne.symm hb)
  · rw [potek h hx, h0]; simp
  · rw [enak_tok h hA (by ring), h0]

example := enaki_razliki 3.4 (by norm_num)
example := (enaki_razliki 10 (by norm_num)).2.2 (fun x => 90 - 10 * x) (fun x => 80 - 10 * x) (fun x => 10 * x) 1 7 1 (by norm_num)
  ⟨by norm_num, fun x _ => ((hasDerivAt_id x).const_mul 10).congr_deriv (by ring),
    fun x _ => (((hasDerivAt_id x).const_mul 10).const_sub 90).congr_deriv (by ring),
    fun x _ => (((hasDerivAt_id x).const_mul 10).const_sub 80).congr_deriv (by ring)⟩ (by norm_num)

/-! ## Sotok ali protitok -/

/-- Ista cev v sotoku pri istih štirih temperaturah: površina je devet odstotkov (na 0,5) večja.
trditev: UNI-ULFKKT-KI2/toplotni-prenosniki#cev-sotok
besedilo: »Zato je $\Delta T_\mathrm{ln} = (45 - 15)/\ln(45/15) \approx 27{,}31\,\mathrm{K}$ in potrebna površina $0{,}139\,\mathrm{m^2}$, devet odstotkov več.« -/
theorem cev_sotok (A A' : ℝ) (h : 4180 = 1100 * A * lmtd (60 - 25) (40 - 15)) (h' : 4180 = 1100 * A' * lmtd (60 - 15) (40 - 25)) :
    |lmtd 45 15 - 27.31| ≤ 0.005 ∧ |A' - 0.139| ≤ 0.0005 ∧ |A' / A - 1.09| ≤ 0.005 := by
  rw [show (60 - 25 : ℝ) = 35 by norm_num, show (40 - 15 : ℝ) = 25 by norm_num] at h
  rw [show (60 - 15 : ℝ) = 45 by norm_num, show (40 - 25 : ℝ) = 15 by norm_num] at h'
  have a := iv_A (by norm_num) (by norm_num) h lm_35_25 (by norm_num) le_rfl le_rfl
  have a' := iv_A (by norm_num) (by norm_num) h' lm_45_15 (by norm_num) le_rfl le_rfl
  exact ⟨iv_abs lm_45_15 (by norm_num) (by norm_num), iv_abs a' (by norm_num) (by norm_num),
    iv_abs (iv_div a' a (by norm_num) (by norm_num)) (by norm_num) (by norm_num)⟩

example := cev_sotok _ _ (prica (by norm_num) (lmtd_pos (by norm_num) (by norm_num))) (prica (by norm_num) (lmtd_pos (by norm_num) (by norm_num)))

/-- Laboratorijska cev s stalnima pretokoma: v sotoku gresta obe temperaturi proti 30 °C (hladna od spodaj, topla od zgoraj), v protitoku se
izstopa izenačita natanko pri površini 0,38·ln 2, to je 0,26 m² (na 0,005).
trditev: UNI-ULFKKT-KI2/toplotni-prenosniki#cev-povecanje
besedilo: »V sotoku se ustavita tik ob $30\,^\circ\mathrm{C}$, v protitoku hladna voda toplo prehiti pri približno $0{,}26\,\mathrm{m^2}$.« -/
theorem cev_povecanje :
    (∀ Tt Th φ : ℝ → ℝ, (∀ A, 0 ≤ A → Prenosnik Tt Th φ 1100 A (1 / (0.050 * 4180)) (1 / (0.100 * 4180))) → Tt 0 = 60 → Th 0 = 15 →
      Tendsto Tt atTop (𝓝 30) ∧ Tendsto Th atTop (𝓝 30) ∧ ∀ x, 0 ≤ x → Th x < 30 ∧ 30 < Tt x) ∧
    (∀ (Tt Th φ : ℝ → ℝ) (A : ℝ), 0 ≤ A → Prenosnik Tt Th φ 1100 A (1 / (0.050 * 4180)) (-(1 / (0.100 * 4180))) → Tt 0 = 60 → Th A = 15 →
      (Tt A = Th 0 ↔ A = 0.38 * Real.log 2) ∧ (Tt A < Th 0 ↔ 0.38 * Real.log 2 < A)) ∧ |0.38 * Real.log 2 - 0.26| ≤ 0.005 := by
  refine ⟨fun Tt Th φ h h1 h2 => ?_, fun Tt Th φ A hA h h1 h2 => ?_, ?_⟩
  · have e : ∀ x, 0 ≤ x → Tt x = 30 + 30 * Real.exp (-((1 / (0.050 * 4180) + 1 / (0.100 * 4180)) * 1100 * x)) ∧
        Th x = 30 - 15 * Real.exp (-((1 / (0.050 * 4180) + 1 / (0.100 * 4180)) * 1100 * x)) := by
      intro x hx
      have m : x ∈ Set.Icc 0 x := ⟨hx, le_rfl⟩
      have a := lin (h x hx) m
      have b := potek (h x hx) m
      rw [h1, h2] at a b
      generalize Real.exp _ = E at b ⊢
      norm_num at a b ⊢
      constructor <;> linarith [a.1, a.2]
    have t : Tendsto (fun x : ℝ => Real.exp (-((1 / (0.050 * 4180) + 1 / (0.100 * 4180)) * 1100 * x))) atTop (𝓝 0) := by
      refine Real.tendsto_exp_atBot.comp (tendsto_neg_atTop_atBot.comp ?_)
      exact tendsto_id.const_mul_atTop (by norm_num)
    refine ⟨?_, ?_, fun x hx => ?_⟩
    · have := (t.const_mul 30).const_add 30
      rw [mul_zero, add_zero] at this
      exact this.congr' ((eventually_ge_atTop 0).mono fun x hx => (e x hx).1.symm)
    · have := (t.const_mul 15).const_sub 30
      rw [mul_zero, sub_zero] at this
      exact this.congr' ((eventually_ge_atTop 0).mono fun x hx => (e x hx).2.symm)
    · rw [(e x hx).1, (e x hx).2]
      constructor <;> linarith [Real.exp_pos (-((1 / (0.050 * 4180) + 1 / (0.100 * 4180)) * 1100 * x))]
  · have m : A ∈ Set.Icc 0 A := ⟨hA, le_rfl⟩
    have a := lin h m
    have b := potek h m
    rw [h1, h2] at a b
    have c : (1 / (0.050 * 4180) + -(1 / (0.100 * 4180))) * 1100 * A = A / 0.38 := by ring
    rw [c] at b
    -- D(A) = D(0)·E, razlika izstopov je sorazmerna z 1/2 − E
    have E0 := Real.exp_pos (-(A / 0.38))
    have two : Real.exp (-Real.log 2) = 1 / 2 := by rw [Real.exp_neg, Real.exp_log two_pos, one_div]
    have key : (Tt A - Th 0) * (2 - Real.exp (-(A / 0.38))) = 90 * (Real.exp (-(A / 0.38)) - 1 / 2) := by
      obtain ⟨a1, a2⟩ := a
      generalize Real.exp (-(A / 0.38)) = E at b ⊢
      norm_num at a1 a2 b ⊢
      have q : Th 0 = 15 + (60 - Tt A) / 2 := by linarith
      rw [q] at b ⊢
      linarith
    have E1 : Real.exp (-(A / 0.38)) ≤ 1 := Real.exp_le_one_iff.2 (by have : 0 ≤ A / 0.38 := by positivity
                                                                      linarith)
    have E2 : 0 < 2 - Real.exp (-(A / 0.38)) := by linarith
    constructor
    · constructor
      · intro q
        rw [q, sub_self, zero_mul] at key
        have : Real.exp (-(A / 0.38)) = Real.exp (-Real.log 2) := by rw [two]; linarith
        have := Real.exp_injective this
        have : A / 0.38 = Real.log 2 := by linarith
        rw [← this]; ring
      · intro q
        have : A / 0.38 = Real.log 2 := by rw [q]; ring
        rw [this, two, sub_self, mul_zero] at key
        rcases mul_eq_zero.1 key with k | k
        · linarith
        · norm_num at k
    · have l : Tt A < Th 0 ↔ Real.exp (-(A / 0.38)) < Real.exp (-Real.log 2) := by
        rw [two]
        constructor
        · intro q
          have := mul_neg_of_neg_of_pos (sub_neg.2 q) E2
          linarith
        · intro q
          by_contra k
          have := mul_nonneg (sub_nonneg.2 (not_lt.1 k)) E2.le
          linarith
      rw [l, Real.exp_lt_exp, neg_lt_neg_iff, lt_div_iff₀ (by norm_num), mul_comm]
  · have := Real.log_two_gt_d9
    have := Real.log_two_lt_d9
    rw [abs_le]; constructor <;> linarith

example := cev_povecanje.1 _ _ _ (fun A _ => resitev 1100 A (1 / (0.050 * 4180)) (1 / (0.100 * 4180)) 60 15 (by norm_num)) (by simp [vφ]) (by simp [vφ])
example : ∃ (Tt Th : ℝ → ℝ), Tt 1 < Th 0 ↔ 0.38 * Real.log 2 < 1 :=
  let ⟨Tt, Th, φ, h, h1, h2⟩ := obstaja_protitok 1100 1 (1 / (0.050 * 4180)) (-(1 / (0.100 * 4180))) 60 15 (by norm_num) one_pos (by norm_num) (by norm_num)
  ⟨Tt, Th, (cev_povecanje.2.1 Tt Th φ 1 zero_le_one h h1 h2).2⟩

/-- V sotoku je hladna tekočina povsod, tudi na izstopu, hladnejša od tople na istem mestu.
trditev: UNI-ULFKKT-KI2/toplotni-prenosniki#sotok-ne-preseze
besedilo: »V sotoku se temperaturi bližata skupni vrednosti, zato hladna tekočina na izstopu **nikoli ne preseže** tople.« -/
theorem sotok_ne_preseze (Tt Th φ : ℝ → ℝ) (U A Ct Ch : ℝ) (h : Prenosnik Tt Th φ U A (1 / Ct) (1 / Ch)) (h0 : Th 0 < Tt 0) :
    ∀ x ∈ Set.Icc 0 A, Th x < Tt x := fun x hx =>
  sub_pos.1 (by rw [potek h hx]; exact mul_pos (sub_pos.2 h0) (Real.exp_pos _))

example := sotok_ne_preseze _ _ _ 1 1 1 1 (resitev 1 1 (1 / 1) (1 / 1) 1 0 (by norm_num)) (by simp [vφ])

/-- Izrek o protitoku: pri istih štirih temperaturah, za katere je mogoč sotok (izstop hladne pod izstopom tople), ima protitok večjo ΔT_ln, če
se spremenita obe temperaturi; če se ena ne spremeni, sta enaki. Zadnja konjunkcija: pri enakem toku je v protitoku potrebna manjša površina.
trditev: UNI-ULFKKT-KI2/toplotni-prenosniki#protitok-ugodnejsi
besedilo: »je $\Delta T_\mathrm{ln}$ v protitoku večja kot v sotoku, če se spremenita temperaturi obeh tekočin. Če se ena ne spreminja (kondenzacija, vrenje), sta enaki.« -/
theorem protitok_ugodnejsi (t₁ t₂ h₁ h₂ : ℝ) (hm : h₂ < t₂) (ht : t₂ ≤ t₁) (hh : h₁ ≤ h₂) :
    (t₂ < t₁ → h₁ < h₂ → lmtd (t₁ - h₁) (t₂ - h₂) < lmtd (t₁ - h₂) (t₂ - h₁)) ∧
      (t₁ = t₂ ∨ h₁ = h₂ → lmtd (t₁ - h₁) (t₂ - h₂) = lmtd (t₁ - h₂) (t₂ - h₁)) ∧
      ∀ P U As Ap : ℝ, 0 < P → 0 < U → t₂ < t₁ → h₁ < h₂ → P = U * As * lmtd (t₁ - h₁) (t₂ - h₂) → P = U * Ap * lmtd (t₁ - h₂) (t₂ - h₁) → Ap < As := by
  have g : t₂ < t₁ → h₁ < h₂ → lmtd (t₁ - h₁) (t₂ - h₂) < lmtd (t₁ - h₂) (t₂ - h₁) := fun a b =>
    lmtd_razmik (by linarith) (by linarith) (by linarith) (by linarith) (by ring) (by
      rw [abs_of_pos (by linarith : (0 : ℝ) < t₁ - h₁ - (t₂ - h₂)), abs_lt]; constructor <;> linarith)
  refine ⟨g, ?_, fun P U As Ap hP hU a b e1 e2 => ?_⟩
  · rintro (rfl | rfl)
    · exact lmtd_comm _ _
    · rfl
  · have l1 := lmtd_pos (a := t₁ - h₁) (b := t₂ - h₂) (by linarith) (by linarith)
    have l2 := l1.trans (g a b)
    have x1 : As = P / (U * lmtd (t₁ - h₁) (t₂ - h₂)) := by rw [eq_div_iff (by positivity)]; linarith
    have x2 : Ap = P / (U * lmtd (t₁ - h₂) (t₂ - h₁)) := by rw [eq_div_iff (by positivity)]; linarith
    rw [x1, x2]
    exact div_lt_div_of_pos_left hP (by positivity) (mul_lt_mul_of_pos_left (g a b) hU)

example := (protitok_ugodnejsi 60 40 15 25 (by norm_num) (by norm_num) (by norm_num)).1 (by norm_num) (by norm_num)
example := (protitok_ugodnejsi 120 120 20 80 (by norm_num) le_rfl (by norm_num)).2.1 (Or.inl rfl)
example := (protitok_ugodnejsi 60 40 15 25 (by norm_num) (by norm_num) (by norm_num)).2.2 1 1 _ _ one_pos one_pos (by norm_num) (by norm_num)
  (prica one_pos (lmtd_pos (by norm_num) (by norm_num))) (prica one_pos (lmtd_pos (by norm_num) (by norm_num)))

/-- Kondenzacija pri 120 °C: zamenjava priključka vode zamenja končni razliki, ΔT_ln in tok ostaneta enaka.
trditev: UNI-ULFKKT-KI2/toplotni-prenosniki#zamenjava-prikljucka
besedilo: »$\Delta T_\mathrm{ln}$ se ob zamenjavi $\Delta T_1$ in $\Delta T_2$ ne spremeni.« -/
theorem zamenjava_prikljucka (a b U A h₁ h₂ : ℝ) : lmtd a b = lmtd b a ∧ U * A * lmtd (120 - h₁) (120 - h₂) = U * A * lmtd (120 - h₂) (120 - h₁) :=
  ⟨lmtd_comm a b, by rw [lmtd_comm]⟩

/-- Upori z oblogami: isti q skozi oba filma, steno in obe oblogi da vsoto uporov; oblogi zmanjšata U.
trditev: UNI-ULFKKT-KI2/toplotni-prenosniki#obloge
besedilo: »$$\frac{1}{U} = \frac{1}{\alpha_\mathrm{t}} + R_{f,\mathrm{t}} + \frac{d}{\lambda_\mathrm{s}} + R_{f,\mathrm{h}} + \frac{1}{\alpha_\mathrm{h}}.$$« -/
theorem obloge (q U αt Rt d lam Rh αh T₁ T₂ T₃ T₄ T₅ T₆ : ℝ) (ha : 0 < αt) (hR : 0 < Rt) (hl : 0 < lam) (hR' : 0 < Rh) (hb : 0 < αh) (hd : 0 < d)
    (hT : T₁ ≠ T₆) (h₁ : q = αt * (T₁ - T₂)) (h₂ : q = (T₂ - T₃) / Rt) (h₃ : q = lam * (T₃ - T₄) / d) (h₄ : q = (T₄ - T₅) / Rh)
    (h₅ : q = αh * (T₅ - T₆)) (hU : q = U * (T₁ - T₆)) :
    1 / U = 1 / αt + Rt + d / lam + Rh + 1 / αh ∧ U < 1 / (1 / αt + d / lam + 1 / αh) := by
  have n : T₁ - T₆ ≠ 0 := sub_ne_zero.2 hT
  have S0 : 0 < 1 / αt + Rt + d / lam + Rh + 1 / αh := by positivity
  have e : T₁ - T₆ = q * (1 / αt + Rt + d / lam + Rh + 1 / αh) := by
    have a : T₁ - T₂ = q * (1 / αt) := by rw [h₁]; field_simp
    have b : T₂ - T₃ = q * Rt := by rw [h₂]; field_simp
    have c : T₃ - T₄ = q * (d / lam) := by rw [h₃]; field_simp
    have f : T₄ - T₅ = q * Rh := by rw [h₄]; field_simp
    have g : T₅ - T₆ = q * (1 / αh) := by rw [h₅]; field_simp
    linear_combination a + b + c + f + g
  have q0 : q ≠ 0 := by rintro rfl; rw [zero_mul] at e; exact n e
  have u : U = 1 / (1 / αt + Rt + d / lam + Rh + 1 / αh) := by
    rw [eq_div_iff S0.ne']
    refine mul_left_cancel₀ q0 ?_
    calc q * (U * (1 / αt + Rt + d / lam + Rh + 1 / αh)) = U * (T₁ - T₆) := by rw [e]; ring
      _ = q * 1 := by rw [← hU, mul_one]
  refine ⟨by rw [u, one_div_one_div], ?_⟩
  rw [u]
  exact one_div_lt_one_div_of_lt (by positivity) (by linarith)

example := obloge 1 (1 / 5) 1 1 1 1 1 1 5 4 3 2 1 0 one_pos one_pos one_pos one_pos one_pos one_pos (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Preverba iz postopka: ΔT_ln leži strogo med različnima končnima razlikama in pod aritmetično sredino.
trditev: UNI-ULFKKT-KI2/toplotni-prenosniki#preverba-lege
besedilo: »$\Delta T_\mathrm{ln}$ mora ležati med obema končnima razlikama in biti pod njuno aritmetično sredino.« -/
theorem preverba_lege (a b : ℝ) (hb : 0 < b) (h : b < a) : b < lmtd a b ∧ lmtd a b < a ∧ lmtd a b < (a + b) / 2 :=
  ⟨(lmtd_mem' hb h).1, (lmtd_mem' hb h).2, lmtd_aritm (hb.trans h) hb h.ne'⟩

example := preverba_lege 2 1 one_pos one_lt_two

/-- ΔT_ln ni nikoli večja od aritmetične sredine; enaka ji je natanko pri enakih razlikah.
trditev: UNI-ULFKKT-KI2/toplotni-prenosniki#pod-aritmeticno
besedilo: »- $\Delta T_\mathrm{ln}$ ni nikoli večja od aritmetične sredine.« -/
theorem pod_aritmeticno (a b : ℝ) (ha : 0 < a) (hb : 0 < b) : lmtd a b ≤ (a + b) / 2 ∧ (lmtd a b = (a + b) / 2 ↔ a = b) := by
  by_cases h : a = b
  · subst h; rw [lmtd_self]; constructor
    · linarith
    · exact ⟨fun _ => rfl, fun _ => by ring⟩
  · have := lmtd_aritm ha hb h
    exact ⟨this.le, ⟨fun e => absurd e this.ne, fun e => absurd e h⟩⟩

example := pod_aritmeticno 2 1 two_pos one_pos

/-! ## Rešeni primeri -/

/-- Primer 1: tok olja, razliki, ΔT_ln (na 0,05) in površina (na 0,05).
trditev: UNI-ULFKKT-KI2/toplotni-prenosniki#primer-1
besedilo: »Odgovor: $A = 96\,000/(350 \cdot 39{,}15)\,\mathrm{m^2} \approx 7{,}0\,\mathrm{m^2}$.« -/
theorem primer_1 (P A : ℝ) (hP : P = 1.2 * 2000 * (90 - 50)) (h : P = 350 * A * lmtd (90 - 40) (50 - 20)) :
    P = 96000 ∧ |lmtd 50 30 - 39.2| ≤ 0.05 ∧ lmtd 50 30 < 40 ∧ |A - 7.0| ≤ 0.05 := by
  rw [show (90 - 40 : ℝ) = 50 by norm_num, show (50 - 20 : ℝ) = 30 by norm_num] at h
  have p : P = 96000 := by rw [hP]; norm_num
  rw [p] at h
  exact ⟨p, iv_abs lm_50_30 (by norm_num) (by norm_num), by linarith [lm_50_30.2],
    iv_abs (iv_A (by norm_num) (by norm_num) h lm_50_30 (by norm_num) le_rfl le_rfl) (by norm_num) (by norm_num)⟩

example := primer_1 _ _ rfl (prica (by norm_num) (lmtd_pos (by norm_num) (by norm_num)))

/-- Primer 2: tok, ΔT_ln (na 0,05), površina, dolžina cevi (na 0,05 m) in poraba pare na uro (na 0,5 kg); aritmetična sredina 70 K bi dala
krajšo cev.
trditev: UNI-ULFKKT-KI2/toplotni-prenosniki#primer-2
besedilo: »Odgovor: potrebujemo $16{,}3\,\mathrm{m}$ cevi (zvite v več prehodov) in $205\,\mathrm{kg}$ pare na uro.« -/
theorem primer_2 (P A L m : ℝ) (hP : P = 0.50 * 4180 * (80 - 20)) (h : P = 1500 * A * lmtd (120 - 20) (120 - 80)) (hL : A = Real.pi * 0.025 * L)
    (hm : P = m * 2.20e6) :
    P = 125400 ∧ |lmtd 100 40 - 65.5| ≤ 0.05 ∧ |A - 1.277| ≤ 0.0005 ∧ |L - 16.3| ≤ 0.05 ∧ m = 0.0570 ∧ |m * 3600 - 205| ≤ 0.5 ∧
      P / (1500 * ((100 + 40) / 2)) < A := by
  rw [show (120 - 20 : ℝ) = 100 by norm_num, show (120 - 80 : ℝ) = 40 by norm_num] at h
  have p : P = 125400 := by rw [hP]; norm_num
  rw [p] at h hm
  have a := iv_A (m := 1.2766) (n := 1.2768) (by norm_num) (by norm_num) h lm_100_40 (by norm_num) (by norm_num) (by norm_num)
  have l : L = A / (Real.pi * 0.025) := by rw [hL]; have := Real.pi_pos; field_simp
  have mm : m = 0.0570 := by norm_num at hm ⊢; linarith
  refine ⟨p, iv_abs lm_100_40 (by norm_num) (by norm_num), iv_abs a (by norm_num) (by norm_num), ?_, mm, by rw [mm]; norm_num [abs_le], ?_⟩
  · rw [l]
    exact iv_abs (iv_div a (iv_mul iv_pi (iv_c 0.025) (by norm_num) (by norm_num)) (by norm_num) (by norm_num)) (by norm_num) (by norm_num)
  · rw [p]; exact lt_of_lt_of_le (by norm_num) a.1

example := primer_2 _ _ _ _ rfl (prica (by norm_num) (lmtd_pos (by norm_num) (by norm_num)))
  (Eq.symm (mul_div_cancel₀ _ (by have := Real.pi_pos; positivity))) (Eq.symm (div_mul_cancel₀ _ (by norm_num)))

/-- pomozno -/
theorem U_toluen {U : ℝ} (hU : 1 / U = 1 / 900 + 2 * 2.0e-4 + 0.0020 / 50 + 1 / 3000) : U = 1 / (1 / 900 + 2 * 2.0e-4 + 0.0020 / 50 + 1 / 3000) := by
  rw [← hU, one_div_one_div]

/-- Primer 3 a: tok, pretok vode, prehodnost (na 0,5), ΔT_ln, površina in število cevi; 27 cevi je premalo, 28 zadošča.
trditev: UNI-ULFKKT-KI2/toplotni-prenosniki#primer-3a
besedilo: »Ena cev ima $\pi \cdot 0{,}025 \cdot 4{,}0 \approx 0{,}3142\,\mathrm{m^2}$, zato $N = 8{,}68/0{,}3142 \approx 27{,}6$. Zaokrožimo navzgor na $28$ cevi.« -/
theorem primer_3a (P m U A N : ℝ) (hP : P = 2.0 * 1850 * (95 - 45)) (hm : P = m * 4180 * (38 - 18))
    (hU : 1 / U = 1 / 900 + 2 * 2.0e-4 + 0.0020 / 50 + 1 / 3000) (h : P = U * A * lmtd (95 - 38) (45 - 18)) (hN : A = N * (Real.pi * 0.025 * 4.0)) :
    P = 185000 ∧ |m - 2.21| ≤ 0.005 ∧ |1 / U - 0.001884| ≤ 5e-7 ∧ |U - 531| ≤ 0.5 ∧ |lmtd 57 27 - 40.15| ≤ 0.005 ∧ |A - 8.68| ≤ 0.005 ∧
      |Real.pi * 0.025 * 4.0 - 0.3142| ≤ 0.00005 ∧ |N - 27.6| ≤ 0.05 ∧ ⌈N⌉ = 28 := by
  rw [show (95 - 38 : ℝ) = 57 by norm_num, show (45 - 18 : ℝ) = 27 by norm_num] at h
  have p : P = 185000 := by rw [hP]; norm_num
  have u := U_toluen hU
  have u' : 530.66 ≤ U ∧ U ≤ 530.661 := by rw [u]; norm_num
  rw [p] at h hm
  have m' : m = 185000 / (4180 * 20) := by rw [eq_div_iff (by norm_num)]; linarith
  have a := iv_A (m := 8.683) (n := 8.6833) (by norm_num) (by linarith [u'.1]) h lm_57_27 (by norm_num) (by rw [u]; norm_num) (by rw [u]; norm_num)
  have c := iv_mul (iv_mul iv_pi (iv_c 0.025) (by norm_num) (by norm_num)) (iv_c 4.0) (by norm_num) (by norm_num)
  have n : 27.63 ≤ N ∧ N ≤ 27.65 := by
    have : N = A / (Real.pi * 0.025 * 4.0) := by rw [hN]; have := Real.pi_pos; field_simp
    rw [this]; exact iv_w (iv_div a c (by norm_num) (by norm_num)) (by norm_num) (by norm_num)
  refine ⟨p, by rw [m']; norm_num [abs_le], by rw [hU]; norm_num [abs_le], iv_abs u' (by norm_num) (by norm_num), iv_abs lm_57_27 (by norm_num) (by norm_num),
    iv_abs a (by norm_num) (by norm_num), iv_abs c (by norm_num) (by norm_num), iv_abs n (by norm_num) (by norm_num), ?_⟩
  rw [Int.ceil_eq_iff]; push_cast; constructor <;> linarith [n.1, n.2]

example := primer_3a _ _ (1 / (1 / 900 + 2 * 2.0e-4 + 0.0020 / 50 + 1 / 3000)) _ _ rfl
  (show _ = 185000 / (4180 * (38 - 18)) * 4180 * (38 - 18) by norm_num) (one_div_one_div _)
  (prica (by norm_num) (lmtd_pos (by norm_num) (by norm_num))) (div_mul_cancel₀ _ (by have := Real.pi_pos; positivity)).symm

/-- Primer 3 b: čist prenosnik ima upor brez obeh oblog; prehodnost (na 0,5), površina (na 0,005), dodatek zaradi oblog 27 % (na 0,5).
trditev: UNI-ULFKKT-KI2/toplotni-prenosniki#primer-3b
besedilo: »prehodnost je $674\,\mathrm{W/(m^2\,K)}$ in površina $185\,000 \cdot 0{,}001484/40{,}15 \approx 6{,}84\,\mathrm{m^2}$. Obloge zahtevajo $27\,\%$ dodatne površine.« -/
theorem primer_3b (U U' A A' : ℝ) (hU : 1 / U = 1 / 900 + 2 * 2.0e-4 + 0.0020 / 50 + 1 / 3000) (hU' : 1 / U' = 1 / 900 + 0.0020 / 50 + 1 / 3000)
    (h : 185000 = U * A * lmtd (95 - 38) (45 - 18)) (h' : 185000 = U' * A' * lmtd (95 - 38) (45 - 18)) :
    1 / U' = 1 / U - 0.00040 ∧ |1 / U' - 0.001484| ≤ 5e-7 ∧ |U' - 674| ≤ 0.5 ∧ |A' - 6.84| ≤ 0.005 ∧ |A / A' - 1.27| ≤ 0.005 := by
  rw [show (95 - 38 : ℝ) = 57 by norm_num, show (45 - 18 : ℝ) = 27 by norm_num] at h h'
  have u := U_toluen hU
  have u' : U' = 1 / (1 / 900 + 0.0020 / 50 + 1 / 3000) := by rw [← hU', one_div_one_div]
  have a := iv_A (m := 8.683) (n := 8.6833) (by norm_num) (by rw [u]; norm_num) h lm_57_27 (by norm_num) (by rw [u]; norm_num) (by rw [u]; norm_num)
  have a' := iv_A (m := 6.84) (n := 6.8402) (by norm_num) (by rw [u']; norm_num) h' lm_57_27 (by norm_num) (by rw [u']; norm_num) (by rw [u']; norm_num)
  exact ⟨by rw [hU, hU']; norm_num, by rw [hU']; norm_num [abs_le], by rw [u']; norm_num [abs_le], iv_abs a' (by norm_num) (by norm_num),
    iv_abs (iv_div a a' (by norm_num) (by norm_num)) (by norm_num) (by norm_num)⟩

example := primer_3b (1 / (1 / 900 + 2 * 2.0e-4 + 0.0020 / 50 + 1 / 3000)) (1 / (1 / 900 + 0.0020 / 50 + 1 / 3000)) _ _ (one_div_one_div _)
  (one_div_one_div _) (prica (by norm_num) (lmtd_pos (by norm_num) (by norm_num))) (prica (by norm_num) (lmtd_pos (by norm_num) (by norm_num)))

/-- Primer 3 c: sotok, razliki 77 in 7 K, ΔT_ln (na 0,05) in površina (na 0,05).
trditev: UNI-ULFKKT-KI2/toplotni-prenosniki#primer-3c
besedilo: »Površina je $A = 185\,000/(530{,}7 \cdot 29{,}19)\,\mathrm{m^2} \approx 11{,}9\,\mathrm{m^2}$.« -/
theorem primer_3c (U A : ℝ) (hU : 1 / U = 1 / 900 + 2 * 2.0e-4 + 0.0020 / 50 + 1 / 3000) (h : 185000 = U * A * lmtd (95 - 18) (45 - 38)) :
    |lmtd 77 7 - 29.2| ≤ 0.05 ∧ |A - 11.9| ≤ 0.05 := by
  rw [show (95 - 18 : ℝ) = 77 by norm_num, show (45 - 38 : ℝ) = 7 by norm_num] at h
  have u := U_toluen hU
  exact ⟨iv_abs lm_77_7 (by norm_num) (by norm_num),
    iv_abs (iv_A (m := 11.942) (n := 11.943) (by norm_num) (by rw [u]; norm_num) h lm_77_7 (by norm_num) (by rw [u]; norm_num) (by rw [u]; norm_num))
      (by norm_num) (by norm_num)⟩

example := primer_3c (1 / (1 / 900 + 2 * 2.0e-4 + 0.0020 / 50 + 1 / 3000)) _ (one_div_one_div _) (prica (by norm_num) (lmtd_pos (by norm_num) (by norm_num)))

/-- Primer 3 d: sotoka z izstopoma 45 °C (toluen) in 50 °C (voda) ni pri nobenih U, A in kapacitetah.
trditev: UNI-ULFKKT-KI2/toplotni-prenosniki#primer-3d-sotok
besedilo: »d) V sotoku ni mogoče: voda bi izstopila pri $50\,^\circ\mathrm{C}$, toplejša od toluena s $45\,^\circ\mathrm{C}$.« -/
theorem primer_3d_sotok : ¬ ∃ (Tt Th φ : ℝ → ℝ) (U A Ct Ch : ℝ), 0 ≤ A ∧ Prenosnik Tt Th φ U A (1 / Ct) (1 / Ch) ∧ Tt 0 = 95 ∧ Th 0 = 18 ∧
    Tt A = 45 ∧ Th A = 50 := by
  rintro ⟨Tt, Th, φ, U, A, Ct, Ch, hA, h, a, b, c, d⟩
  have := sotok_ne_preseze Tt Th φ U A Ct Ch h (by rw [a, b]; norm_num) A ⟨hA, le_rfl⟩
  rw [c, d] at this
  norm_num at this

/-- Primer 3 d, protitok: ΔT_ln (na 0,05), površina (na 0,005), pretok vode (na 0,005); površine je 14 % več (na 0,5), vode natanko 37,5 % manj.
trditev: UNI-ULFKKT-KI2/toplotni-prenosniki#primer-3d
besedilo: »Za $14\,\%$ več površine prihranimo $37{,}5\,\%$ vode, a le v protitoku.« -/
theorem primer_3d (U A A' m m' : ℝ) (hU : 1 / U = 1 / 900 + 2 * 2.0e-4 + 0.0020 / 50 + 1 / 3000) (h : 185000 = U * A * lmtd (95 - 38) (45 - 18))
    (h' : 185000 = U * A' * lmtd (95 - 50) (45 - 18)) (hm : 185000 = m * 4180 * (38 - 18)) (hm' : 185000 = m' * 4180 * (50 - 18)) :
    |lmtd 45 27 - 35.2| ≤ 0.05 ∧ |A' - 9.89| ≤ 0.005 ∧ |m' - 1.38| ≤ 0.005 ∧ |A' / A - 1.14| ≤ 0.005 ∧ m' = (1 - 0.375) * m := by
  rw [show (95 - 38 : ℝ) = 57 by norm_num, show (45 - 18 : ℝ) = 27 by norm_num] at h
  rw [show (95 - 50 : ℝ) = 45 by norm_num, show (45 - 18 : ℝ) = 27 by norm_num] at h'
  have u := U_toluen hU
  have a := iv_A (m := 8.683) (n := 8.6833) (by norm_num) (by rw [u]; norm_num) h lm_57_27 (by norm_num) (by rw [u]; norm_num) (by rw [u]; norm_num)
  have a' := iv_A (m := 9.8935) (n := 9.8937) (by norm_num) (by rw [u]; norm_num) h' lm_45_27 (by norm_num) (by rw [u]; norm_num) (by rw [u]; norm_num)
  have e : m = 185000 / (4180 * 20) := by rw [eq_div_iff (by norm_num)]; linarith
  have e' : m' = 185000 / (4180 * 32) := by rw [eq_div_iff (by norm_num)]; linarith
  exact ⟨iv_abs lm_45_27 (by norm_num) (by norm_num), iv_abs a' (by norm_num) (by norm_num), by rw [e']; norm_num [abs_le],
    iv_abs (iv_div a' a (by norm_num) (by norm_num)) (by norm_num) (by norm_num), by rw [e, e']; norm_num⟩

example := primer_3d (1 / (1 / 900 + 2 * 2.0e-4 + 0.0020 / 50 + 1 / 3000)) _ _ (185000 / (4180 * 20)) (185000 / (4180 * 32)) (one_div_one_div _)
  (prica (by norm_num) (lmtd_pos (by norm_num) (by norm_num))) (prica (by norm_num) (lmtd_pos (by norm_num) (by norm_num))) (by norm_num) (by norm_num)

/-- Primer 4: tok, ΔT_ln (na 0,005) in prehodnost (na 0,5); aritmetična sredina 60,5 K je prevelika za manj kot desetinko odstotka.
trditev: UNI-ULFKKT-KI2/toplotni-prenosniki#primer-4
besedilo: »$\Delta T_\mathrm{ln} = (63 - 58)/\ln(63/58) \approx 60{,}47\,\mathrm{K}$ in $U = 418/(0{,}020 \cdot 60{,}47) \approx 346\,\mathrm{W/(m^2\,K)}$. Aritmetična sredina je $60{,}5\,\mathrm{K}$, razlika je manjša od desetinke odstotka.« -/
theorem primer_4 (P U : ℝ) (hP : P = 0.020 * 4180 * (20 - 15)) (h : P = U * 0.020 * lmtd (78 - 15) (78 - 20)) :
    P = 418 ∧ |lmtd 63 58 - 60.47| ≤ 0.005 ∧ |U - 346| ≤ 0.5 ∧ ((63 + 58) / 2 : ℝ) = 60.5 ∧ (60.5 - lmtd 63 58) / lmtd 63 58 < 0.001 := by
  rw [show (78 - 15 : ℝ) = 63 by norm_num, show (78 - 20 : ℝ) = 58 by norm_num] at h
  have p : P = 418 := by rw [hP]; norm_num
  have h2 : 418 = 0.020 * U * lmtd 63 58 := by rw [← p, h]; ring
  refine ⟨p, iv_abs lm_63_58 (by norm_num) (by norm_num),
    iv_abs (iv_A (by norm_num) (by norm_num) h2 lm_63_58 (by norm_num) le_rfl le_rfl) (by norm_num) (by norm_num), by norm_num, ?_⟩
  rw [div_lt_iff₀ (by linarith [lm_63_58.1])]; linarith [lm_63_58.1]

example := primer_4 418 (418 / (0.020 * lmtd (78 - 15) (78 - 20))) (by norm_num)
  (by have := (lmtd_pos (a := 78 - 15) (b := 78 - 20) (by norm_num) (by norm_num)).ne'; field_simp)

/-- Napaka aritmetične sredine pri razmerju končnih razlik 2 in 10, za katero koli manjšo razliko b.
trditev: UNI-ULFKKT-KI2/toplotni-prenosniki#napaka-aritmeticne
besedilo: »pri razmerju $2$ je približno $4\,\%$, pri $10$ že $41\,\%$.« -/
theorem napaka_aritmeticne (b : ℝ) (hb : 0 < b) : |(2 * b + b) / 2 / lmtd (2 * b) b - 1.04| ≤ 0.005 ∧ |(10 * b + b) / 2 / lmtd (10 * b) b - 1.41| ≤ 0.005 := by
  have e : ∀ k : ℝ, k ≠ 1 → lmtd (k * b) b = b * lmtd k 1 := fun k hk => by
    rw [lmtd_ne (fun h => hk (mul_right_cancel₀ hb.ne' (h.trans (one_mul b).symm))), lmtd_ne hk, mul_div_cancel_right₀ _ hb.ne', div_one]; ring
  rw [e 2 (by norm_num), e 10 (by norm_num), show (2 * b + b) / 2 / (b * lmtd 2 1) = 1.5 / lmtd 2 1 by field_simp; ring,
    show (10 * b + b) / 2 / (b * lmtd 10 1) = 5.5 / lmtd 10 1 by field_simp; ring]
  exact ⟨iv_abs (iv_div (iv_c _) lm_2_1 (by norm_num) (by norm_num)) (by norm_num) (by norm_num),
    iv_abs (iv_div (iv_c _) lm_10_1 (by norm_num) (by norm_num)) (by norm_num) (by norm_num)⟩

example := napaka_aritmeticne 1 one_pos

/-- Aritmetična sredina da pri istem toku premajhno površino (enako le pri enakih razlikah).
trditev: UNI-ULFKKT-KI2/toplotni-prenosniki#premajhen-prenosnik
besedilo: »Vedno je prevelika ali enaka, zato da premajhen prenosnik. Napaka ni na varni strani.« -/
theorem premajhen_prenosnik (P U A A' a b : ℝ) (hP : 0 < P) (hU : 0 < U) (ha : 0 < a) (hb : 0 < b) (h : P = U * A * lmtd a b) (h' : P = U * A' * ((a + b) / 2)) :
    A' ≤ A ∧ (a ≠ b → A' < A) := by
  have l := lmtd_pos ha hb
  have e : A = P / (U * lmtd a b) := by rw [eq_div_iff (by positivity)]; linarith
  have e' : A' = P / (U * ((a + b) / 2)) := by rw [eq_div_iff (by positivity)]; linarith
  rw [e, e']
  exact ⟨div_le_div_of_nonneg_left hP.le (by positivity) (mul_le_mul_of_nonneg_left (pod_aritmeticno a b ha hb).1 hU.le),
    fun n => div_lt_div_of_pos_left hP (by positivity) (mul_lt_mul_of_pos_left (lmtd_aritm ha hb n) hU)⟩

example := (premajhen_prenosnik 1 1 _ _ 2 1 one_pos one_pos two_pos one_pos (prica one_pos (lmtd_pos two_pos one_pos)) (prica one_pos (by norm_num))).2 (by norm_num)

/-! ## Naloga 1: vračanje toplote -/

/-- Protitok z znanima vstopnima temperaturama: razmerje razlik je E = e^(−UA(1/C_t − 1/C_h)), tok Φ sledi iz ΔT₂ = E·ΔT₁. Imenovalec
ni nič, če so U, A, C_t, C_h > 0 in C_t ≠ C_h. Števila naloge so posebni primer.
trditev: UNI-ULFKKT-KI2/toplotni-prenosniki#naloga-1-formula
besedilo: »Iz $68 - \Phi/C_\mathrm{t} = E\,(68 - \Phi/C_\mathrm{h})$ sledi $\Phi = \dfrac{68\,(1 - E)}{1/C_\mathrm{t} - E/C_\mathrm{h}}$.« -/
theorem naloga_1_formula (Tt Th φ : ℝ → ℝ) (U A Ct Ch D E : ℝ) (hA : 0 ≤ A) (h : Prenosnik Tt Th φ U A (1 / Ct) (-(1 / Ch))) (hD : D = Tt 0 - Th A)
    (hE : E = Real.exp (-(U * A * (1 / Ct - 1 / Ch)))) :
    Tt 0 - Th 0 = D - φ A / Ch ∧ Tt A - Th A = D - φ A / Ct ∧ D - φ A / Ct = E * (D - φ A / Ch) ∧
      (1 / Ct - E / Ch ≠ 0 → φ A = D * (1 - E) / (1 / Ct - E / Ch)) ∧ (0 < U → 0 < A → 0 < Ct → 0 < Ch → Ct ≠ Ch → 1 / Ct - E / Ch ≠ 0) := by
  have m : A ∈ Set.Icc 0 A := ⟨hA, le_rfl⟩
  obtain ⟨a, b⟩ := lin h m
  have c := potek h m
  have e1 : Tt 0 - Th 0 = D - φ A / Ch := by rw [hD, b]; ring
  have e2 : Tt A - Th A = D - φ A / Ct := by rw [hD, a]; ring
  have e3 : D - φ A / Ct = E * (D - φ A / Ch) := by
    rw [← e1, ← e2, c, hE, mul_comm]; congr 2; ring
  refine ⟨e1, e2, e3, fun n => ?_, fun hU hA' ht hh hne => ?_⟩
  · rw [eq_div_iff n]; linear_combination -e3
  · have hUA : 0 < U * A := mul_pos hU hA'
    have hi : 0 < 1 / Ch := one_div_pos.2 hh
    rw [div_eq_mul_one_div E Ch]
    rcases lt_or_gt_of_ne hne with c | c
    · have k := one_div_lt_one_div_of_lt ht c
      have : E < 1 := by rw [hE]; exact Real.exp_lt_one_iff.2 (neg_lt_zero.2 (mul_pos hUA (sub_pos.2 k)))
      nlinarith [mul_lt_mul_of_pos_right this hi]
    · have k := one_div_lt_one_div_of_lt hh c
      have : 1 < E := by rw [hE]; exact Real.one_lt_exp_iff.2 (neg_pos.2 (mul_neg_of_pos_of_neg hUA (sub_neg.2 k)))
      nlinarith [mul_lt_mul_of_pos_right this hi]

example : ∃ φ : ℝ → ℝ,
    φ 1 = 1 * (1 - Real.exp (-(1 * 1 * (1 / 1 - 1 / 2)))) / (1 / 1 - Real.exp (-(1 * 1 * (1 / 1 - 1 / 2))) / 2) :=
  let ⟨Tt, Th, φ, h, h1, h2⟩ := obstaja_protitok 1 1 (1 / 1) (-(1 / 2)) 1 0 one_pos one_pos (by norm_num) (by norm_num)
  have k := naloga_1_formula Tt Th φ 1 1 1 2 1 _ zero_le_one h (by rw [h1, h2]; norm_num) rfl
  ⟨φ, k.2.2.2.1 (k.2.2.2.2 one_pos one_pos one_pos two_pos (by norm_num))⟩

/-- Meje za e^(−x) iz mej za logaritem.
pomozno -/
theorem iv_E {x a b : ℝ} (ha : 0 < a) (hb : 0 < b) (h₁ : Real.log a ≤ x) (h₂ : x ≤ Real.log b) : 1 / b ≤ Real.exp (-x) ∧ Real.exp (-x) ≤ 1 / a := by
  rw [Real.exp_neg, ← one_div]
  exact ⟨one_div_le_one_div_of_le (Real.exp_pos x) ((Real.le_log_iff_exp_le hb).1 h₂), one_div_le_one_div_of_le ha ((Real.log_le_iff_le_exp ha).1 h₁)⟩

/-- pomozno -/
theorem iv_E1 : 0.63854403 ≤ Real.exp (-(1250 * 2.0 * (1 / (0.50 * 4180) - 1 / (0.80 * 4180)))) ∧
    Real.exp (-(1250 * 2.0 * (1 / (0.50 * 4180) - 1 / (0.80 * 4180)))) ≤ 0.63854408 := by
  have a := (iv_ln (y := 1.5660626) (z := 1.5660626) (a := 0) (b := 0.44856458) 0 9 (by norm_num) (by norm_num)
    (by norm_num [Finset.sum_range_succ]) (by norm_num [Finset.sum_range_succ])).2
  have b := (iv_ln (y := 1.5660627) (z := 1.5660627) (a := 0.44856460) (b := 1) 0 9 (by norm_num) (by norm_num)
    (by norm_num [Finset.sum_range_succ]) (by norm_num [Finset.sum_range_succ])).1
  exact iv_w (iv_E (a := 1.5660626) (b := 1.5660627) (by norm_num) (by norm_num) (a.trans (by norm_num)) (le_trans (by norm_num) b)) (by norm_num) (by norm_num)

/-- pomozno -/
theorem iv_E2 : 0.72399809 ≤ Real.exp (-(900 * 2.0 * (1 / (0.50 * 4180) - 1 / (0.80 * 4180)))) ∧
    Real.exp (-(900 * 2.0 * (1 / (0.50 * 4180) - 1 / (0.80 * 4180)))) ≤ 0.72399815 := by
  have a := (iv_ln (y := 1.3812190) (z := 1.3812190) (a := 0) (b := 0.3229665) 0 9 (by norm_num) (by norm_num)
    (by norm_num [Finset.sum_range_succ]) (by norm_num [Finset.sum_range_succ])).2
  have b := (iv_ln (y := 1.3812191) (z := 1.3812191) (a := 0.32296651) (b := 1) 0 9 (by norm_num) (by norm_num)
    (by norm_num [Finset.sum_range_succ]) (by norm_num [Finset.sum_range_succ])).1
  exact iv_w (iv_E (a := 1.3812190) (b := 1.3812191) (by norm_num) (by norm_num) (a.trans (by norm_num)) (le_trans (by norm_num) b)) (by norm_num) (by norm_num)

/-- pomozno -/
theorem iv_tok1 {Tt Th φ : ℝ → ℝ} (h : Prenosnik Tt Th φ 1250 2.0 (1 / (0.50 * 4180)) (-(1 / (0.80 * 4180)))) (h₁ : Tt 0 = 80) (h₂ : Th 2.0 = 12) :
    85487.1 ≤ φ 2.0 ∧ φ 2.0 ≤ 85487.3 := by
  have k := iv_E1
  have f := (naloga_1_formula Tt Th φ 1250 2.0 (0.50 * 4180) (0.80 * 4180) 68 _ (by norm_num) h (by rw [h₁, h₂]; norm_num) rfl).2.2.2.1
  have d := iv_sub (iv_c (1 / (0.50 * 4180))) (iv_div k (iv_c (0.80 * 4180)) (by norm_num) (by norm_num))
  rw [f (by have := d.1; norm_num at this ⊢; linarith)]
  exact iv_w (iv_div (iv_mul (iv_c 68) (iv_sub (iv_c 1) k) (by norm_num) (by norm_num)) d (by norm_num) (by norm_num)) (by norm_num) (by norm_num)

/-- pomozno -/
theorem iv_tok2 {Tt Th φ : ℝ → ℝ} (h : Prenosnik Tt Th φ 900 2.0 (1 / (0.50 * 4180)) (-(1 / (0.80 * 4180)))) (h₁ : Tt 0 = 80) (h₂ : Th 2.0 = 12) :
    71644.3 ≤ φ 2.0 ∧ φ 2.0 ≤ 71644.5 := by
  have k := iv_E2
  have f := (naloga_1_formula Tt Th φ 900 2.0 (0.50 * 4180) (0.80 * 4180) 68 _ (by norm_num) h (by rw [h₁, h₂]; norm_num) rfl).2.2.2.1
  have d := iv_sub (iv_c (1 / (0.50 * 4180))) (iv_div k (iv_c (0.80 * 4180)) (by norm_num) (by norm_num))
  rw [f (by have := d.1; norm_num at this ⊢; linarith)]
  exact iv_w (iv_div (iv_mul (iv_c 68) (iv_sub (iv_c 1) k) (by norm_num) (by norm_num)) d (by norm_num) (by norm_num)) (by norm_num) (by norm_num)

/-- Naloga 1 a iz modela protitoka: kapaciteti, eksponent, E, tok (na 5 W), izstopa (na 0,05 °C), razliki in ΔT_ln (na 0,05 K).
trditev: UNI-ULFKKT-KI2/toplotni-prenosniki#naloga-1a
besedilo: »Izstopa: $T_\mathrm{t2} = 80 - 85\,490/2090 \approx 39{,}1\,^\circ\mathrm{C}$ in $T_\mathrm{h2} = 12 + 85\,490/3344 \approx 37{,}6\,^\circ\mathrm{C}$.« -/
theorem naloga_1a (Tt Th φ : ℝ → ℝ) (h : Prenosnik Tt Th φ 1250 2.0 (1 / (0.50 * 4180)) (-(1 / (0.80 * 4180)))) (h₁ : Tt 0 = 80) (h₂ : Th 2.0 = 12) :
    (0.50 * 4180 : ℝ) = 2090 ∧ (0.80 * 4180 : ℝ) = 3344 ∧ |(2500 * (1 / 2090 - 1 / 3344) : ℝ) - 0.4486| ≤ 0.00005 ∧
      |Real.exp (-(1250 * 2.0 * (1 / (0.50 * 4180) - 1 / (0.80 * 4180)))) - 0.6385| ≤ 0.00005 ∧ |φ 2.0 - 85490| ≤ 5 ∧ |Tt 2.0 - 39.1| ≤ 0.05 ∧
      |Th 0 - 37.6| ≤ 0.05 ∧ |Tt 0 - Th 0 - 42.4| ≤ 0.05 ∧ |Tt 2.0 - Th 2.0 - 27.1| ≤ 0.05 ∧
      φ 2.0 = 2500 * lmtd (Tt 0 - Th 0) (Tt 2.0 - Th 2.0) ∧ |lmtd (Tt 0 - Th 0) (Tt 2.0 - Th 2.0) - 34.2| ≤ 0.05 := by
  have p := iv_tok1 h h₁ h₂
  obtain ⟨a, b⟩ := lin h (x := 2.0) (by norm_num)
  rw [h₁] at a
  rw [h₂] at b
  norm_num at a b
  have t0 : 37.564 ≤ Th 0 ∧ Th 0 ≤ 37.565 := by constructor <;> linarith [p.1, p.2]
  have tA : 39.0965 ≤ Tt 2.0 ∧ Tt 2.0 ≤ 39.0975 := by norm_num; constructor <;> linarith [p.1, p.2]
  have g := (glavni h (by norm_num) (by rw [h₁]; linarith [t0.2])).2
  have g' : φ 2.0 = 2500 * lmtd (Tt 0 - Th 0) (Tt 2.0 - Th 2.0) := by rw [g]; norm_num
  refine ⟨by norm_num, by norm_num, by norm_num [abs_le], iv_abs iv_E1 (by norm_num) (by norm_num), iv_abs p (by norm_num) (by norm_num),
    iv_abs tA (by norm_num) (by norm_num), iv_abs t0 (by norm_num) (by norm_num), ?_, ?_, g', ?_⟩
  · rw [h₁, abs_le]; constructor <;> linarith [t0.1, t0.2]
  · rw [h₂, abs_le]; constructor <;> linarith [tA.1, tA.2]
  · rw [abs_le]; constructor <;> linarith [p.1, p.2]

example : ∃ φ : ℝ → ℝ, |φ 2.0 - 85490| ≤ 5 :=
  let ⟨Tt, Th, φ, h, h1, h2⟩ := obstaja_protitok 1250 2.0 (1 / (0.50 * 4180)) (-(1 / (0.80 * 4180))) 80 12 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  ⟨φ, (naloga_1a Tt Th φ h h1 h2).2.2.2.2.1⟩

/-- Naloga 1 b in c: E in tok z oblogami, faktor mašenja (na 0,05·10⁻⁴), izgubljeni tok 13,843 kW (na 0,0005),
energija (na 5 kWh) in strošek (na 50 €) na leto; U pade za 28 %, tok le za 16 % (na 0,5), ΔT_ln pa naraste.
trditev: UNI-ULFKKT-KI2/toplotni-prenosniki#naloga-1bc
besedilo: »Prehodnost je zaradi oblog padla za $28\,\%$, tok pa le za $16\,\%$, ker se je hkrati povečala $\Delta T_\mathrm{ln}$.« -/
theorem naloga_1bc (Tt Th φ Tt' Th' φ' : ℝ → ℝ) (Rf : ℝ) (h : Prenosnik Tt Th φ 1250 2.0 (1 / (0.50 * 4180)) (-(1 / (0.80 * 4180)))) (h₁ : Tt 0 = 80)
    (h₂ : Th 2.0 = 12) (h' : Prenosnik Tt' Th' φ' 900 2.0 (1 / (0.50 * 4180)) (-(1 / (0.80 * 4180)))) (h₁' : Tt' 0 = 80) (h₂' : Th' 2.0 = 12)
    (hR : 1 / 900 = 1 / 1250 + Rf) :
    |Real.exp (-(900 * 2.0 * (1 / (0.50 * 4180) - 1 / (0.80 * 4180)))) - 0.7240| ≤ 0.00005 ∧ |φ' 2.0 / 1000 - 71.6| ≤ 0.05 ∧ |Rf - 3.1e-4| ≤ 0.05e-4 ∧
      |(φ 2.0 - φ' 2.0) / 1000 - 13.843| ≤ 0.0005 ∧ |(φ 2.0 - φ' 2.0) / 1000 * 4000 - 55370| ≤ 5 ∧ |(φ 2.0 - φ' 2.0) / 1000 * 4000 * 0.08 - 4400| ≤ 50 ∧
      (900 / 1250 : ℝ) = 1 - 0.28 ∧ |φ' 2.0 / φ 2.0 - (1 - 0.16)| ≤ 0.005 ∧
      lmtd (Tt 0 - Th 0) (Tt 2.0 - Th 2.0) < lmtd (Tt' 0 - Th' 0) (Tt' 2.0 - Th' 2.0) := by
  have p := iv_tok1 h h₁ h₂
  have p' := iv_tok2 h' h₁' h₂'
  have r : Rf = 1 / 900 - 1 / 1250 := by linarith
  have a := (lin h (x := 2.0) (by norm_num)).2
  have a' := (lin h' (x := 2.0) (by norm_num)).2
  have d : 0 < Tt 0 - Th 0 := by rw [h₂] at a; rw [h₁]; norm_num at a ⊢; norm_num at p; linarith [p.2]
  have d' : 0 < Tt' 0 - Th' 0 := by rw [h₂'] at a'; rw [h₁']; norm_num at a' ⊢; norm_num at p'; linarith [p'.2]
  have g := (glavni h (by norm_num) d).2
  have g' := (glavni h' (by norm_num) d').2
  refine ⟨iv_abs iv_E2 (by norm_num) (by norm_num), abs_le.2 ⟨by linarith [p'.1], by linarith [p'.2]⟩, by rw [r]; norm_num [abs_le],
    abs_le.2 ⟨by linarith [p.1, p'.2], by linarith [p.2, p'.1]⟩, abs_le.2 ⟨by linarith [p.1, p'.2], by linarith [p.2, p'.1]⟩,
    abs_le.2 ⟨by linarith [p.1, p'.2], by linarith [p.2, p'.1]⟩, by norm_num,
    iv_abs (iv_div p' p (by norm_num) (by norm_num)) (by norm_num) (by norm_num), ?_⟩
  linarith [p.1, p.2, p'.1, p'.2]

example : ∃ φ φ' : ℝ → ℝ, |(φ 2.0 - φ' 2.0) / 1000 - 13.843| ≤ 0.0005 :=
  let ⟨Tt, Th, φ, h, h1, h2⟩ := obstaja_protitok 1250 2.0 (1 / (0.50 * 4180)) (-(1 / (0.80 * 4180))) 80 12 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  let ⟨Tt', Th', φ', h', h1', h2'⟩ := obstaja_protitok 900 2.0 (1 / (0.50 * 4180)) (-(1 / (0.80 * 4180))) 80 12 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  ⟨φ, φ', (naloga_1bc Tt Th φ Tt' Th' φ' (1 / 900 - 1 / 1250) h h1 h2 h' h1' h2' (by norm_num)).2.2.2.1⟩

/-! ## Naloga 2: izpeljava za sotok -/

/-- Naloga 2, koraki 3 do 5: K = 1/C_t + 1/C_h, ln(ΔT₂/ΔT₁) = −KUA, ΔT₁ − ΔT₂ = KΦ in Φ = UA(ΔT₁ − ΔT₂)/ln(ΔT₁/ΔT₂); pri U, A > 0 sta razliki
različni, zato izraz ni 0/0.
trditev: UNI-ULFKKT-KI2/toplotni-prenosniki#naloga-2-izpeljava
besedilo: »Izrazimo $K = (\Delta T_1 - \Delta T_2)/\Phi$, vstavimo in dobimo $\Phi = UA\,(\Delta T_1 - \Delta T_2)/\ln(\Delta T_1/\Delta T_2)$.« -/
theorem naloga_2_izpeljava (Tt Th φ : ℝ → ℝ) (U A Ct Ch K : ℝ) (hU : 0 < U) (hA : 0 < A) (ht : 0 < Ct) (hh : 0 < Ch) (hK : K = 1 / Ct + 1 / Ch)
    (h : Prenosnik Tt Th φ U A (1 / Ct) (1 / Ch)) (h0 : 0 < Tt 0 - Th 0) :
    (∀ x ∈ Set.Icc 0 A, HasDerivAt (fun y => Tt y - Th y) (-(K * U * (Tt x - Th x))) x) ∧
      Real.log ((Tt A - Th A) / (Tt 0 - Th 0)) = -(K * U * A) ∧ (Tt 0 - Th 0) - (Tt A - Th A) = K * φ A ∧ Tt A - Th A < Tt 0 - Th 0 ∧
      φ A = U * A * (((Tt 0 - Th 0) - (Tt A - Th A)) / Real.log ((Tt 0 - Th 0) / (Tt A - Th A))) := by
  have m : A ∈ Set.Icc 0 A := ⟨hA.le, le_rfl⟩
  have K0 : 0 < K := by rw [hK]; positivity
  have c := lin h m
  have e := potek h m
  rw [← hK] at e
  have l : Tt A - Th A < Tt 0 - Th 0 := by
    rw [e]; exact mul_lt_of_lt_one_right h0 (Real.exp_lt_one_iff.2 (by have := mul_pos (mul_pos K0 hU) hA; linarith))
  refine ⟨fun x hx => ((h.topla x hx).sub (h.hladna x hx)).congr_deriv (by rw [hK]; ring), ?_, by rw [c.1, c.2, hK]; ring, l, ?_⟩
  · rw [e, mul_comm (Tt 0 - Th 0), mul_div_assoc, div_self h0.ne', mul_one, Real.log_exp]
  · rw [(glavni h hA.le h0).2, lmtd_ne l.ne']

example := naloga_2_izpeljava _ _ _ 1 1 1 1 _ one_pos one_pos one_pos one_pos rfl (resitev 1 1 (1 / 1) (1 / 1) 1 0 (by norm_num)) (by simp [vφ])

/-- Naloga 2, koraka 6 in 7: v neskončno velikem sotočnem prenosniku gresta obe temperaturi proti T_m, ki je natanko temperatura mešanice iz
bilance; pri vsaki končni površini je tok manjši od toka pri mešanju C_t(T_t1 − T_m).
trditev: UNI-ULFKKT-KI2/toplotni-prenosniki#naloga-2-mesanica
besedilo: »$T_\mathrm{m} = \dfrac{C_\mathrm{t}T_\mathrm{t1} + C_\mathrm{h}T_\mathrm{h1}}{C_\mathrm{t} + C_\mathrm{h}}$, kar je ravno temperatura mešanice. Sotok torej ne more prenesti več kot mešanje.« -/
theorem naloga_2_mesanica (Tt Th φ : ℝ → ℝ) (U Ct Ch Tm : ℝ) (hU : 0 < U) (ht : 0 < Ct) (hh : 0 < Ch)
    (h : ∀ A, 0 ≤ A → Prenosnik Tt Th φ U A (1 / Ct) (1 / Ch)) (h0 : Th 0 < Tt 0) (hm : Ct * (Tt 0 - Tm) = Ch * (Tm - Th 0)) :
    Tm = (Ct * Tt 0 + Ch * Th 0) / (Ct + Ch) ∧ Tendsto (fun A => Tt A - Th A) atTop (𝓝 0) ∧ Tendsto Tt atTop (𝓝 Tm) ∧ Tendsto Th atTop (𝓝 Tm) ∧
      ∀ A, 0 ≤ A → φ A < Ct * (Tt 0 - Tm) := by
  have s : 0 < Ct + Ch := by positivity
  have m : ∀ A : ℝ, 0 ≤ A → A ∈ Set.Icc 0 A := fun A hA => ⟨hA, le_rfl⟩
  have t : Tendsto (fun A => (Tt 0 - Th 0) * Real.exp (-((1 / Ct + 1 / Ch) * U * A))) atTop (𝓝 0) := by
    have : Tendsto (fun A : ℝ => Real.exp (-((1 / Ct + 1 / Ch) * U * A))) atTop (𝓝 0) :=
      Real.tendsto_exp_atBot.comp (tendsto_neg_atTop_atBot.comp (tendsto_id.const_mul_atTop (by positivity)))
    simpa using this.const_mul (Tt 0 - Th 0)
  have d : Tendsto (fun A => Tt A - Th A) atTop (𝓝 0) :=
    t.congr' ((eventually_ge_atTop 0).mono fun A hA => (potek (h A hA) (m A hA)).symm)
  have b : ∀ A, 0 ≤ A → φ A = Ct * (Tt 0 - Tt A) ∧ φ A = Ch * (Th A - Th 0) := fun A hA =>
    have q := bilanca Tt Th φ U A Ct Ch _ hA ht hh (h A hA)
    ⟨q.1, q.2.1 rfl⟩
  have e : ∀ A, 0 ≤ A → Tt A = Tm + Ch / (Ct + Ch) * (Tt A - Th A) ∧ Th A = Tm - Ct / (Ct + Ch) * (Tt A - Th A) := fun A hA => by
    have q := b A hA
    constructor <;> field_simp <;> linarith [q.1, q.2]
  refine ⟨by rw [eq_div_iff s.ne']; linarith, d, ?_, ?_, fun A hA => ?_⟩
  · have := (d.const_mul (Ch / (Ct + Ch))).const_add Tm
    rw [mul_zero, add_zero] at this
    exact this.congr' ((eventually_ge_atTop 0).mono fun A hA => (e A hA).1.symm)
  · have := (d.const_mul (Ct / (Ct + Ch))).const_sub Tm
    rw [mul_zero, sub_zero] at this
    exact this.congr' ((eventually_ge_atTop 0).mono fun A hA => (e A hA).2.symm)
  · have p := (glavni (h A hA) hA (sub_pos.2 h0)).1
    have q : 0 < Ch / (Ct + Ch) * (Tt A - Th A) := by positivity
    rw [(b A hA).1]
    exact mul_lt_mul_of_pos_left (by linarith [(e A hA).1]) ht

example := naloga_2_mesanica _ _ _ 1 1 1 (1 / 2) one_pos one_pos one_pos (fun A _ => resitev 1 A (1 / 1) (1 / 1) 1 0 (by norm_num)) (by simp [vφ])
  (by simp [vφ]; norm_num)

/-! ## Naloga 3: varnostni pregled -/

/-- Naloga 3 a: odvod funkcije f, f(1) = 0, f narašča za r > 1, zato ln r > 2(r − 1)/(r + 1) in ΔT_ln < (a + b)/2.
trditev: UNI-ULFKKT-KI2/toplotni-prenosniki#naloga-3a
besedilo: »Velja $f(1) = 0$ in $f'(r) = \dfrac{1}{r} - \dfrac{4}{(r + 1)^2} = \dfrac{(r - 1)^2}{r(r + 1)^2}$.« -/
theorem naloga_3a (f : ℝ → ℝ) (hf : ∀ r, f r = Real.log r - 2 * (r - 1) / (r + 1)) :
    f 1 = 0 ∧ (∀ r, 0 < r → HasDerivAt f (1 / r - 4 / (r + 1) ^ 2) r ∧ 1 / r - 4 / (r + 1) ^ 2 = (r - 1) ^ 2 / (r * (r + 1) ^ 2)) ∧
      StrictMonoOn f (Set.Ici 1) ∧ (∀ r, 1 < r → 2 * (r - 1) / (r + 1) < Real.log r) ∧
      ∀ a b, 0 < b → b < a → ((a - b) / Real.log (a / b) < (a + b) / 2 ↔ 2 * (a / b - 1) / (a / b + 1) < Real.log (a / b)) ∧
        (a - b) / Real.log (a / b) < (a + b) / 2 := by
  have f1 : f 1 = 0 := by rw [hf]; simp
  have d : ∀ r, 0 < r → HasDerivAt f (1 / r - 4 / (r + 1) ^ 2) r ∧ 1 / r - 4 / (r + 1) ^ 2 = (r - 1) ^ 2 / (r * (r + 1) ^ 2) := by
    intro r hr
    have n : r + 1 ≠ 0 := by linarith
    refine ⟨?_, by field_simp; ring⟩
    have e : f = fun r => Real.log r - 2 * (r - 1) / (r + 1) := funext hf
    rw [e]
    exact ((Real.hasDerivAt_log hr.ne').sub ((((hasDerivAt_id r).sub_const 1).const_mul 2).div ((hasDerivAt_id r).add_const 1) n)).congr_deriv
      (by simp only [id]; field_simp; ring)
  have mono : StrictMonoOn f (Set.Ici 1) := by
    refine strictMonoOn_of_deriv_pos (convex_Ici 1) (fun r hr => (d r (lt_of_lt_of_le one_pos hr)).1.continuousAt.continuousWithinAt) fun r hr => ?_
    rw [interior_Ici] at hr
    have r1 : 1 < r := hr
    have r0 : 0 < r := by linarith
    rw [(d r r0).1.deriv, (d r r0).2]
    have : 0 < r - 1 := by linarith
    positivity
  have g : ∀ r, 1 < r → 2 * (r - 1) / (r + 1) < Real.log r := fun r hr => by
    have := mono (Set.mem_Ici.2 le_rfl) (Set.mem_Ici.2 hr.le) hr
    rw [f1, hf] at this; linarith
  refine ⟨f1, d, mono, g, fun a b hb h => ?_⟩
  have r1 : 1 < a / b := (one_lt_div hb).2 h
  have l := Real.log_pos r1
  have a0 := hb.trans h
  have iff : (a - b) / Real.log (a / b) < (a + b) / 2 ↔ 2 * (a / b - 1) / (a / b + 1) < Real.log (a / b) := by
    rw [show 2 * (a / b - 1) / (a / b + 1) = (a - b) / ((a + b) / 2) by field_simp, div_lt_iff₀ l, div_lt_iff₀ (by positivity), mul_comm]
  exact ⟨iff, iff.2 (g _ r1)⟩

example := naloga_3a (fun r => Real.log r - 2 * (r - 1) / (r + 1)) (fun _ => rfl)

/-- Naloga 3 b: razliki v sotoku, ΔT_ln (na 0,05) in delež potrebne površine 77 % (na 0,5), če je površina določena z aritmetično sredino.
trditev: UNI-ULFKKT-KI2/toplotni-prenosniki#naloga-3b
besedilo: »Površina je obratno sorazmerna s srednjo razliko, zato ima hladilnik le $30{,}8/40 \approx 77\,\%$ potrebne površine.« -/
theorem naloga_3b (P U A A' : ℝ) (hP : 0 < P) (hU : 0 < U) (h : P = U * A * lmtd (80 - 10) (45 - 35)) (h' : P = U * A' * (((80 - 10) + (45 - 35)) / 2)) :
    (((80 - 10) + (45 - 35)) / 2 : ℝ) = 40 ∧ |lmtd 70 10 - 30.8| ≤ 0.05 ∧ A' / A = lmtd 70 10 / 40 ∧ |A' / A - 0.77| ≤ 0.005 ∧ A' < A := by
  rw [show (80 - 10 : ℝ) = 70 by norm_num, show (45 - 35 : ℝ) = 10 by norm_num] at h
  rw [show (((80 - 10) + (45 - 35)) / 2 : ℝ) = 40 by norm_num] at h'
  have l0 : 0 < lmtd 70 10 := by linarith [lm_70_10.1]
  have e : A = P / (U * lmtd 70 10) := by rw [eq_div_iff (by positivity)]; linarith
  have e' : A' = P / (U * 40) := by rw [eq_div_iff (by positivity)]; linarith
  have q : A' / A = lmtd 70 10 / 40 := by rw [e, e']; field_simp
  have A0 : 0 < A := by rw [e]; positivity
  have k := iv_div lm_70_10 (iv_c 40) (by norm_num) (by norm_num)
  refine ⟨by norm_num, iv_abs lm_70_10 (by norm_num) (by norm_num), q, by rw [q]; exact iv_abs k (by norm_num) (by norm_num), ?_⟩
  rw [← div_lt_one A0, q]; exact k.2.trans_lt (by norm_num)

example := naloga_3b 1 1 _ _ one_pos one_pos (prica one_pos (lmtd_pos (by norm_num) (by norm_num))) (prica one_pos (by norm_num))

/-- Naloga 3 c, koraki 6 do 8: vsoti razlik sta enaki, razmik je v protitoku manjši; zapis z razmikom s, razvoj v vrsto, ki z s narašča, in zato
večja ΔT_ln v protitoku.
trditev: UNI-ULFKKT-KI2/toplotni-prenosniki#naloga-3c
besedilo: »Ker je $\dfrac{1}{s}\ln\dfrac{1 + s}{1 - s} = 2\left(1 + \dfrac{s^2}{3} + \dfrac{s^4}{5} + \dots\right)$ naraščajoča funkcija $s$, $\Delta T_\mathrm{ln}$ z razmikom $s$ pada. Protitok ima manjši $s$, zato večjo $\Delta T_\mathrm{ln}$.« -/
theorem naloga_3c (S : ℝ) (hS : 0 < S) :
    (∀ s, 0 < s → s < 1 → lmtd (S * (1 + s) / 2) (S * (1 - s) / 2) = S * s / Real.log ((1 + s) / (1 - s)) ∧
      HasSum (fun k : ℕ => 2 * (s ^ (2 * k) / (2 * k + 1))) (1 / s * Real.log ((1 + s) / (1 - s)))) ∧
    lmtd (S * (1 + 0) / 2) (S * (1 - 0) / 2) = S / 2 ∧
    StrictMonoOn (fun s => 1 / s * Real.log ((1 + s) / (1 - s))) (Set.Ioo 0 1) ∧
    StrictAntiOn (fun s => lmtd (S * (1 + s) / 2) (S * (1 - s) / 2)) (Set.Ico 0 1) ∧
    ∀ t₁ t₂ h₁ h₂ : ℝ, h₂ < t₂ → t₂ < t₁ → h₁ < h₂ → (t₁ - h₁) + (t₂ - h₂) = (t₁ - h₂) + (t₂ - h₁) ∧
      |(t₁ - h₂) - (t₂ - h₁)| < (t₁ - h₁) - (t₂ - h₂) ∧ lmtd (t₁ - h₁) (t₂ - h₂) < lmtd (t₁ - h₂) (t₂ - h₁) := by
  have gs : ∀ s, 0 < s → s < 1 → 1 / s * Real.log ((1 + s) / (1 - s)) = G s := fun s h0 h1 => by
    rw [← G_log (by rw [abs_of_pos h0]; exact h1)]; field_simp
  refine ⟨fun s h0 h1 => ⟨?_, ?_⟩, ?_, fun s hs t ht st => ?_, fun s hs t ht st => ?_, fun t₁ t₂ h₁ h₂ a b c => ⟨by ring, ?_, ?_⟩⟩
  · have n : S * (1 + s) / 2 ≠ S * (1 - s) / 2 := by have := mul_pos hS h0; intro e; linarith
    have q : S * (1 + s) / 2 / (S * (1 - s) / 2) = (1 + s) / (1 - s) := by
      have : 1 - s ≠ 0 := by linarith
      field_simp
    rw [lmtd_ne n, q]; congr 1; ring
  · rw [gs s h0 h1]
    rw [show (fun k : ℕ => 2 * (s ^ (2 * k) / (2 * (k : ℝ) + 1))) = fun k : ℕ => 2 / (2 * (k : ℝ) + 1) * s ^ (2 * k) from funext fun k => by ring]
    exact (G_sum (by rw [abs_of_pos h0]; exact h1)).hasSum
  · rw [show S * (1 + 0) / 2 = S / 2 by ring, show S * (1 - 0) / 2 = S / 2 by ring, lmtd_self]
  · simp only [gs s hs.1 hs.2, gs t ht.1 ht.2]
    exact G_lt (by rw [abs_of_pos hs.1, abs_of_pos ht.1]; exact st) (by rw [abs_of_pos ht.1]; exact ht.2)
  · have p1 : ∀ x : ℝ, x ∈ Set.Ico (0 : ℝ) 1 → 0 < S * (1 + x) / 2 ∧ 0 < S * (1 - x) / 2 ∧ S * (1 + x) / 2 - S * (1 - x) / 2 = S * x := fun x hx => by
      have : 0 < 1 - x := by linarith [hx.2]
      have : 0 < 1 + x := by linarith [hx.1]
      exact ⟨by positivity, by positivity, by ring⟩
    refine lmtd_razmik (p1 t ht).1 (p1 t ht).2.1 (p1 s hs).1 (p1 s hs).2.1 (by ring) ?_
    rw [(p1 t ht).2.2, (p1 s hs).2.2, abs_of_nonneg (mul_nonneg hS.le hs.1), abs_of_nonneg (mul_nonneg hS.le ht.1)]
    exact mul_lt_mul_of_pos_left st hS
  · rw [abs_lt]; constructor <;> linarith
  · exact (protitok_ugodnejsi t₁ t₂ h₁ h₂ a b.le c.le).1 b c

example := naloga_3c 1 one_pos
example := (naloga_3c 1 one_pos).2.2.2.2 80 45 10 35 (by norm_num) (by norm_num) (by norm_num)

/-- Naloga 3 c, številsko: razliki 45 in 35 K, ΔT_ln (na 0,05); površini, določeni s 40 K, manjka pol odstotka (na 0,05).
trditev: UNI-ULFKKT-KI2/toplotni-prenosniki#naloga-3-protitok
besedilo: »Številsko: $a' = 80 - 35 = 45\,\mathrm{K}$, $b' = 45 - 10 = 35\,\mathrm{K}$, $\Delta T_\mathrm{ln} = (45 - 35)/\ln(45/35) \approx 39{,}8\,\mathrm{K}$.« -/
theorem naloga_3_protitok : (80 - 35 : ℝ) = 45 ∧ (45 - 10 : ℝ) = 35 ∧ |lmtd 45 35 - 39.8| ≤ 0.05 ∧ |1 - lmtd 45 35 / 40 - 0.005| ≤ 0.0005 := by
  refine ⟨by norm_num, by norm_num, iv_abs lm_45_35 (by norm_num) (by norm_num), abs_le.2 ⟨?_, ?_⟩⟩ <;> linarith [lm_45_35.1, lm_45_35.2]

/-! ## Bolj natančno: integral, učinkovitost in NTU -/

/-- Površina kot integral po prenesenem toku. Prva trditev: pri razliki, linearni v φ, je integral enak Φ/ΔT_ln (harmonična sredina). Druga: za
spremenljiva U in ΔT (zvezni, pozitivni funkciji φ) enačba prenosa dφ/dA = UΔT da A = ∫dφ/(UΔT).
trditev: UNI-ULFKKT-KI2/toplotni-prenosniki#integral-povrsine
besedilo: »Integral ostane, le da spremenljivi $U$ stoji pod njim, $A = \displaystyle\int_0^\Phi \dfrac{\mathrm{d}\varphi}{U\,\Delta T}$« -/
theorem integral_povrsine (a b P : ℝ) (ha : 0 < a) (hb : 0 < b) (hP : 0 < P) :
    (∫ t in (0 : ℝ)..P, 1 / (a + (b - a) / P * t)) = P / lmtd a b ∧
    (∀ U A : ℝ, 0 < U → P = U * A * lmtd a b → A = 1 / U * ∫ t in (0 : ℝ)..P, 1 / (a + (b - a) / P * t)) ∧
    ∀ (φ u d : ℝ → ℝ) (A : ℝ), 0 ≤ A → φ 0 = 0 → φ A = P → (∀ x ∈ Set.Icc 0 A, HasDerivAt φ (u (φ x) * d (φ x)) x) → Continuous u → Continuous d →
      (∀ t, 0 < u t) → (∀ t, 0 < d t) → A = ∫ t in (0 : ℝ)..P, 1 / (u t * d t) := by
  have I : (∫ t in (0 : ℝ)..P, 1 / (a + (b - a) / P * t)) = P / lmtd a b := by
    by_cases h : a = b
    · subst h; rw [lmtd_self]; simp [div_eq_mul_inv]
    · have n : b - a ≠ 0 := sub_ne_zero.2 (Ne.symm h)
      have pos : ∀ t ∈ Set.uIcc 0 P, 0 < a + (b - a) / P * t := by
        intro t ht
        rw [Set.uIcc_of_le hP.le] at ht
        have e : a + (b - a) / P * t = a * (1 - t / P) + b * (t / P) := by field_simp; ring
        have t1 : t / P ≤ 1 := (div_le_one hP).2 ht.2
        have t0 : 0 ≤ t / P := div_nonneg ht.1 hP.le
        rw [e]
        rcases eq_or_lt_of_le t0 with q | q
        · rw [← q]; linarith
        · have := mul_nonneg ha.le (sub_nonneg.2 t1)
          have := mul_pos hb q
          linarith
      have F : ∀ t ∈ Set.uIcc 0 P, HasDerivAt (fun t => P / (b - a) * Real.log (a + (b - a) / P * t)) (1 / (a + (b - a) / P * t)) t := fun t ht =>
        ((((((hasDerivAt_id t).const_mul ((b - a) / P)).const_add a).log (pos t ht).ne')).const_mul (P / (b - a))).congr_deriv
          (by have := (pos t ht).ne'; simp only [id]; field_simp)
      rw [intervalIntegral.integral_eq_sub_of_hasDerivAt F]
      · have e : a + (b - a) / P * P = b := by field_simp; ring
        have l : Real.log (a / b) = -(Real.log b - Real.log a) := by rw [Real.log_div ha.ne' hb.ne']; ring
        have l0 := log_ne ha hb h
        rw [e, mul_zero, add_zero, lmtd_ne h, l]
        rw [l] at l0
        have l1 : Real.log b - Real.log a ≠ 0 := fun q => l0 (by rw [q, neg_zero])
        have n2 : a - b ≠ 0 := sub_ne_zero.2 h
        field_simp; ring
      · refine ContinuousOn.intervalIntegrable ?_
        exact continuousOn_const.div (by fun_prop) fun t ht => (pos t ht).ne'
  refine ⟨I, fun U A hU h => ?_, fun φ u d A hA h0 hP' hφ cu cd pu pd => ?_⟩
  · have := (lmtd_pos ha hb).ne'
    rw [I, h]; field_simp
  · have c : Continuous fun t => 1 / (u t * d t) := continuous_const.div (cu.mul cd) fun t => (mul_pos (pu t) (pd t)).ne'
    have cφ : ContinuousOn φ (Set.uIcc 0 A) := by rw [Set.uIcc_of_le hA]; exact fun x hx => (hφ x hx).continuousAt.continuousWithinAt
    have s := intervalIntegral.integral_comp_mul_deriv (a := 0) (b := A) (f := φ) (f' := fun x => u (φ x) * d (φ x)) (g := fun t => 1 / (u t * d t))
      (fun x hx => hφ x (by rwa [Set.uIcc_of_le hA] at hx)) ((cu.comp_continuousOn cφ).mul (cd.comp_continuousOn cφ)) c
    rw [h0, hP'] at s
    rw [← s]
    have : ∀ x, ((fun t => 1 / (u t * d t)) ∘ φ) x * (u (φ x) * d (φ x)) = 1 := fun x => by
      have := (mul_pos (pu (φ x)) (pd (φ x))).ne'
      simp only [Function.comp]; rw [one_div, inv_mul_cancel₀ this]
    simp only [this]; simp

example := (integral_povrsine 2 1 1 two_pos one_pos one_pos).2.1 1 _ one_pos (prica one_pos (lmtd_pos two_pos one_pos))
example := (integral_povrsine 2 1 1 two_pos one_pos one_pos).2.2 (fun x => x) (fun _ => 1) (fun _ => 1) 1 zero_le_one rfl rfl
  (fun x _ => (hasDerivAt_id x).congr_deriv (by norm_num)) continuous_const continuous_const (fun _ => one_pos) (fun _ => one_pos)

/-- Učinkovitost protitoka iz modela, ε = Φ/(C_min(T_t1 − T_h1)), NTU = UA/C_min, C_r = C_min/C_max < 1; velja, če ima manjšo kapaciteto topla ali
hladna tekočina. Vedno je 0 < ε < 1.
trditev: UNI-ULFKKT-KI2/toplotni-prenosniki#ucinkovitost
besedilo: »$$\varepsilon = \frac{1 - \mathrm{e}^{-\mathrm{NTU}(1 - C_r)}}{1 - C_r\,\mathrm{e}^{-\mathrm{NTU}(1 - C_r)}}.$$« -/
theorem ucinkovitost (Tt Th φ : ℝ → ℝ) (U A Ct Ch Cmin Cmax ε N Cr : ℝ) (hU : 0 < U) (hA : 0 < A) (ht : 0 < Ct) (hh : 0 < Ch)
    (h : Prenosnik Tt Th φ U A (1 / Ct) (-(1 / Ch))) (h0 : Th A < Tt 0) (hmin : Cmin = min Ct Ch) (hmax : Cmax = max Ct Ch) (hne : Ct ≠ Ch)
    (hε : ε = φ A / (Cmin * (Tt 0 - Th A))) (hN : N = U * A / Cmin) (hr : Cr = Cmin / Cmax) :
    ε = (1 - Real.exp (-(N * (1 - Cr)))) / (1 - Cr * Real.exp (-(N * (1 - Cr)))) ∧ 0 < ε ∧ ε < 1 := by
  have D0 : 0 < Tt 0 - Th A := sub_pos.2 h0
  have k := (naloga_1_formula Tt Th φ U A Ct Ch (Tt 0 - Th A) _ hA.le h rfl rfl).2.2.1
  have c0 : 0 < Cmin := by rw [hmin]; exact lt_min ht hh
  have c1 : 0 < Cmax := by rw [hmax]; exact lt_max_of_lt_left ht
  have cc : Cmin < Cmax := by rw [hmin, hmax]; exact min_lt_max.2 hne
  have r0 : 0 < Cr := by rw [hr]; positivity
  have r1 : Cr < 1 := by rw [hr]; exact (div_lt_one c1).2 cc
  have N0 : 0 < N := by rw [hN]; positivity
  have e0 := Real.exp_pos (-(N * (1 - Cr)))
  have e1 : Real.exp (-(N * (1 - Cr))) < 1 := Real.exp_lt_one_iff.2 (by have := mul_pos N0 (sub_pos.2 r1); linarith)
  have dn : 0 < 1 - Cr * Real.exp (-(N * (1 - Cr))) := by have := mul_lt_mul_of_pos_right r1 e0; linarith
  have P : φ A = ε * Cmin * (Tt 0 - Th A) := by rw [hε]; field_simp
  have x : U * A * (1 / Cmin - 1 / Cmax) = N * (1 - Cr) := by rw [hN, hr]; field_simp
  have key : ε * (1 - Cr * Real.exp (-(N * (1 - Cr)))) = 1 - Real.exp (-(N * (1 - Cr))) := by
    refine mul_left_cancel₀ D0.ne' ?_
    rcases lt_or_gt_of_ne hne with q | q
    · rw [min_eq_left q.le] at hmin
      rw [max_eq_right q.le] at hmax
      rw [← hmin, ← hmax, x, P] at k
      have a1 : ε * Cmin * (Tt 0 - Th A) / Cmin = ε * (Tt 0 - Th A) := by field_simp
      have a2 : ε * Cmin * (Tt 0 - Th A) / Cmax = ε * Cr * (Tt 0 - Th A) := by rw [hr]; field_simp
      rw [a1, a2] at k
      linear_combination -k
    · rw [min_eq_right q.le] at hmin
      rw [max_eq_left q.le] at hmax
      rw [← hmin, ← hmax, show -(U * A * (1 / Cmax - 1 / Cmin)) = N * (1 - Cr) by rw [← x]; ring, P] at k
      have a1 : ε * Cmin * (Tt 0 - Th A) / Cmin = ε * (Tt 0 - Th A) := by field_simp
      have a2 : ε * Cmin * (Tt 0 - Th A) / Cmax = ε * Cr * (Tt 0 - Th A) := by rw [hr]; field_simp
      rw [a1, a2] at k
      have i : Real.exp (N * (1 - Cr)) * Real.exp (-(N * (1 - Cr))) = 1 := by rw [← Real.exp_add, add_neg_cancel, Real.exp_zero]
      linear_combination Real.exp (-(N * (1 - Cr))) * k + ((Tt 0 - Th A) - ε * (Tt 0 - Th A)) * i
  have E : ε = (1 - Real.exp (-(N * (1 - Cr)))) / (1 - Cr * Real.exp (-(N * (1 - Cr)))) := by rw [eq_div_iff dn.ne', key]
  refine ⟨E, by rw [E]; exact div_pos (by linarith) dn, ?_⟩
  rw [E, div_lt_one dn]
  have := mul_lt_mul_of_pos_right r1 e0
  linarith

example : ∃ ε : ℝ, 0 < ε ∧ ε < 1 :=
  let ⟨Tt, Th, φ, h, h1, h2⟩ := obstaja_protitok 1 1 (1 / 1) (-(1 / 2)) 1 0 one_pos one_pos (by norm_num) (by norm_num)
  ⟨_, (ucinkovitost Tt Th φ 1 1 1 2 _ _ _ _ _ one_pos one_pos one_pos two_pos h (by rw [h1, h2]; exact one_pos) rfl rfl (by norm_num) rfl rfl rfl).2⟩

/-- Enaki kapaciteti (C_r = 1): ε = NTU/(1 + NTU). ε = 0,95 natanko pri NTU = 19 in ε = 0,90 natanko pri NTU = 9; 19 je več kot dvakrat 9.
trditev: UNI-ULFKKT-KI2/toplotni-prenosniki#ntu-regenerator
besedilo: »Pri $C_r = 1$ se izraz poenostavi v $\varepsilon = \mathrm{NTU}/(1 + \mathrm{NTU})$. Regenerator s $95\,\%$ vračanjem ima $\varepsilon = 0{,}95$, zato potrebuje $\mathrm{NTU} = 0{,}95/0{,}05 = 19$. Za $90\,\%$ bi zadoščalo $9$: zadnjih pet odstotkov več kot podvoji površino.« -/
theorem ntu_regenerator (Tt Th φ : ℝ → ℝ) (U A C ε N : ℝ) (hU : 0 < U) (hA : 0 < A) (hC : 0 < C) (h : Prenosnik Tt Th φ U A (1 / C) (-(1 / C)))
    (h0 : Th A < Tt 0) (hε : ε = φ A / (C * (Tt 0 - Th A))) (hN : N = U * A / C) :
    ε = N / (1 + N) ∧ (ε = 0.95 ↔ N = 19) ∧ (ε = 0.90 ↔ N = 9) ∧ (0.95 / 0.05 : ℝ) = 19 ∧ (2 * 9 : ℝ) < 19 := by
  have D0 : 0 < Tt 0 - Th A := sub_pos.2 h0
  have N0 : 0 < N := by rw [hN]; positivity
  have a := (lin h ⟨hA.le, le_rfl⟩).2
  have b := enak_tok h hA.le (by ring)
  have P : φ A = ε * C * (Tt 0 - Th A) := by rw [hε]; field_simp
  have u : U * A = N * C := by rw [hN]; field_simp
  have t : Th 0 = Th A + ε * (Tt 0 - Th A) := by
    have : 1 / C * φ A = ε * (Tt 0 - Th A) := by rw [P]; field_simp
    linarith
  have E : ε = N / (1 + N) := by
    rw [eq_div_iff (by positivity)]
    refine mul_left_cancel₀ (mul_pos hC D0).ne' ?_
    rw [P, u, t] at b
    linear_combination b
  refine ⟨E, ?_, ?_, by norm_num, by norm_num⟩ <;> rw [E, div_eq_iff (by positivity)] <;> constructor <;> intro q <;> norm_num at q ⊢ <;> linarith

example := ntu_regenerator (fun x => 90 - 10 * x) (fun x => 80 - 10 * x) (fun x => 10 * x) 1 7 1 _ _ one_pos (by norm_num) one_pos
  ⟨by norm_num, fun x _ => ((hasDerivAt_id x).const_mul 10).congr_deriv (by ring),
    fun x _ => (((hasDerivAt_id x).const_mul 10).const_sub 90).congr_deriv (by ring),
    fun x _ => (((hasDerivAt_id x).const_mul 10).const_sub 80).congr_deriv (by ring)⟩ (by norm_num) rfl rfl

/-- Pasterizacija: moč segrevanja (na 0,5 kW), delež grelnika 5 % (na 0,5 kW), regeneratorja 95 % (na 0,5 kW) in površina plošč pri 3,4 K (na 0,5 m²).
trditev: UNI-ULFKKT-KI2/toplotni-prenosniki#pasterizacija
besedilo: »Regenerator prenaša $700\,\mathrm{kW}$ pri razliki $3{,}4\,\mathrm{K}$, kar pri $U = 3500\,\mathrm{W/(m^2\,K)}$ pomeni $59\,\mathrm{m^2}$ plošč.« -/
theorem pasterizacija (P Pg Pr A : ℝ) (hP : P = 10000 / 3600 * 3900 * (72 - 4)) (hr : Pr = 0.95 * P) (hg : Pg = P - Pr) (hA : Pr = 3500 * A * lmtd 3.4 3.4) :
    |P / 1000 - 737| ≤ 0.5 ∧ |Pg / 1000 - 37| ≤ 0.5 ∧ |Pr / 1000 - 700| ≤ 0.5 ∧ |A - 59| ≤ 0.5 := by
  rw [lmtd_self] at hA
  have a : A = Pr / (3500 * 3.4) := by rw [eq_div_iff (by norm_num)]; linarith
  rw [a, hg, hr, hP]; norm_num [abs_le]

example := pasterizacija _ _ _ _ rfl rfl rfl (prica (by norm_num) (lmtd_pos (by norm_num) (by norm_num)))

/-! ## Preveri se -/

/-- Kviz 2: vrednosti (na 0,05) in vrstni red; zadnji trije pari imajo aritmetično sredino 40.
trditev: UNI-ULFKKT-KI2/toplotni-prenosniki#kviz-vrstni-red
besedilo: »Vrednosti so $21{,}6$; $30{,}8$; $36{,}4$ in $40\,\mathrm{K}$. Zadnji trije imajo isto aritmetično sredino $40\,\mathrm{K}$, a bolj ko sta razliki razmaknjeni, manjša je $\Delta T_\mathrm{ln}$.« -/
theorem kviz_vrstni_red : |lmtd 40 10 - 21.6| ≤ 0.05 ∧ |lmtd 70 10 - 30.8| ≤ 0.05 ∧ |lmtd 60 20 - 36.4| ≤ 0.05 ∧ lmtd 40 40 = 40 ∧
    lmtd 40 10 < lmtd 70 10 ∧ lmtd 70 10 < lmtd 60 20 ∧ lmtd 60 20 < lmtd 40 40 ∧
    ((70 + 10) / 2 : ℝ) = 40 ∧ ((60 + 20) / 2 : ℝ) = 40 ∧ ((40 + 40) / 2 : ℝ) = 40 := by
  have a := lm_40_10
  have b := lm_70_10
  have c := lm_60_20
  refine ⟨iv_abs a (by norm_num) (by norm_num), iv_abs b (by norm_num) (by norm_num), iv_abs c (by norm_num) (by norm_num), lmtd_self _,
    by linarith [a.2, b.1], by linarith [b.2, c.1], by rw [lmtd_self]; linarith [c.2], by norm_num, by norm_num, by norm_num⟩

/-- Kviz 3: isti tok in dvojni pretok vode dasta izstop 30 °C, razliki 60 in 30 K, večjo ΔT_ln (na 0,05) in pri isti U manjšo površino, ki pa ni polovična.
trditev: UNI-ULFKKT-KI2/toplotni-prenosniki#kviz-dvojni-pretok
besedilo: »Razliki na koncih sta po novem $60$ in $30\,\mathrm{K}$, $\Delta T_\mathrm{ln} \approx 43{,}3\,\mathrm{K}$ namesto $39{,}2\,\mathrm{K}$.« -/
theorem kviz_dvojni_pretok (C P H U A A' : ℝ) (hC : 0 < C) (hU : 0 < U) (h : P = C * (40 - 20)) (h' : P = 2 * C * (H - 20))
    (hA : P = U * A * lmtd (90 - 40) (50 - 20)) (hA' : P = U * A' * lmtd (90 - H) (50 - 20)) :
    H = 30 ∧ 90 - H = 60 ∧ |lmtd 60 30 - 43.3| ≤ 0.05 ∧ |lmtd 50 30 - 39.2| ≤ 0.05 ∧ A' < A ∧ A / 2 < A' := by
  have e : H = 30 := by
    have : C * 10 = C * (H - 20) := by linarith
    linarith [mul_left_cancel₀ hC.ne' this]
  have P0 : 0 < P := by rw [h]; linarith
  rw [e, show (90 - 30 : ℝ) = 60 by norm_num, show (50 - 20 : ℝ) = 30 by norm_num] at hA'
  rw [show (90 - 40 : ℝ) = 50 by norm_num, show (50 - 20 : ℝ) = 30 by norm_num] at hA
  have a := lm_60_30
  have b := lm_50_30
  have l : 0 < lmtd 60 30 := by linarith [a.1]
  have l' : 0 < lmtd 50 30 := by linarith [b.1]
  have x : A = P / (U * lmtd 50 30) := by rw [eq_div_iff (by positivity)]; linarith
  have x' : A' = P / (U * lmtd 60 30) := by rw [eq_div_iff (by positivity)]; linarith
  refine ⟨e, by rw [e]; norm_num, iv_abs a (by norm_num) (by norm_num), iv_abs b (by norm_num) (by norm_num), ?_, ?_⟩
  · rw [x, x']; exact div_lt_div_of_pos_left P0 (by positivity) (mul_lt_mul_of_pos_left (by linarith [a.1, b.2]) hU)
  · rw [x, x', div_div]
    exact div_lt_div_of_pos_left P0 (by positivity) (by rw [mul_assoc]; exact mul_lt_mul_of_pos_left (by linarith [a.2, b.1]) hU)

example := kviz_dvojni_pretok 1 20 30 1 _ _ one_pos one_pos (by norm_num) (by norm_num) (prica one_pos (lmtd_pos (by norm_num) (by norm_num)))
  (prica one_pos (lmtd_pos (by norm_num) (by norm_num)))

/-- Kviz 4: sotok z grafa, razliki 60 in 10 K (na 0,05).
trditev: UNI-ULFKKT-KI2/toplotni-prenosniki#kviz-graf
besedilo: »Levo je $80 - 20 = 60\,\mathrm{K}$, desno $50 - 40 = 10\,\mathrm{K}$. $\Delta T_\mathrm{ln} = 50/\ln 6 \approx 27{,}9\,\mathrm{K}$.« -/
theorem kviz_graf : (80 - 20 : ℝ) = 60 ∧ (50 - 40 : ℝ) = 10 ∧ lmtd 60 10 = 50 / Real.log 6 ∧ |lmtd 60 10 - 27.9| ≤ 0.05 := by
  refine ⟨by norm_num, by norm_num, ?_, iv_abs lm_60_10 (by norm_num) (by norm_num)⟩
  rw [lmtd_ne (by norm_num)]; norm_num

/-- Kviz 5: tok, ΔT_ln = 40/ln 2 (na 0,05) in površina (na 0,005).
trditev: UNI-ULFKKT-KI2/toplotni-prenosniki#kviz-povrsina
besedilo: »$\Phi = 0{,}35 \cdot 4180 \cdot 40\,\mathrm{W} = 58\,520\,\mathrm{W}$, $\Delta T_\mathrm{ln} = (80 - 40)/\ln 2 \approx 57{,}7\,\mathrm{K}$, $A = 58\,520/(2000 \cdot 57{,}7) \approx 0{,}51\,\mathrm{m^2}$.« -/
theorem kviz_povrsina (P A : ℝ) (hP : P = 0.35 * 4180 * (60 - 20)) (h : P = 2000 * A * lmtd (100 - 20) (100 - 60)) :
    P = 58520 ∧ lmtd 80 40 = (80 - 40) / Real.log 2 ∧ |lmtd 80 40 - 57.7| ≤ 0.05 ∧ |A - 0.51| ≤ 0.005 := by
  rw [show (100 - 20 : ℝ) = 80 by norm_num, show (100 - 60 : ℝ) = 40 by norm_num] at h
  have p : P = 58520 := by rw [hP]; norm_num
  rw [p] at h
  refine ⟨p, ?_, iv_abs lm_80_40 (by norm_num) (by norm_num),
    iv_abs (iv_A (by norm_num) (by norm_num) h lm_80_40 (by norm_num) le_rfl le_rfl) (by norm_num) (by norm_num)⟩
  rw [lmtd_ne (by norm_num)]; norm_num

example := kviz_povrsina _ _ rfl (prica (by norm_num) (lmtd_pos (by norm_num) (by norm_num)))

end Evklid.Lekcije.UNI_ULFKKT_KI2.ToplotniPrenosniki
