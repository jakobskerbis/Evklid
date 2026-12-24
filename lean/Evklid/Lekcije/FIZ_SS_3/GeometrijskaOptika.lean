/-
vir: content/lessons/FIZ-SS-3/geometrijska-optika.md
sha256: dfd53167889776b3adb2abf26260979a72bf674dd1ba3651c6977a16c2d47a92
Model: koti so realna števila v stopinjah, `st x` = x·π/180; dolžine so v metrih (cm, mm kot faktorja). Lom
(`Lom n₁ n₂ x y`): n₁ sin x° = n₂ sin y° in 0 ≤ y ≤ 90 (lomni zakon za vpadni kot x in lomni kot y); lomljenega žarka ni,
kadar takega y ni. Lomni zakon iz hitrosti je izpeljan iz enakih časov potovanja valovnih front. Odboj je zrcaljenje smeri
žarka čez mejo z enotsko pravokotnico n. Slika tanke leče (`Slika f a P b y`) je presečišče dveh značilnih žarkov iz vrha predmeta
(vzporedni gre po leči skozi gorišče, sredinski naravnost); enačba leče in povečava sta iz tega izpeljani. Višina
y < 0 pomeni obrnjeno sliko, b < 0 navidezno. Lomni količniki 1,00, 1,33 in 1,50 so iz lekcije. Kjer je
vrednost zaokrožena, je dokazana meja, ki ustreza zapisanim mestom.
Ni v Leanu: meritve kotov (dokazano je, da se lomni zakon z njimi ujema na zapisano desetinko); da je hitrost svetlobe v
vodi in steklu taka, kot je; Keplerjevo in Snellovo delo; optična vlakna, briljant, prizme in lupa kot naprave; kje vidi
ribo oko; debelina leč; risba, simulacija in zgodba o potapljačici.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_SS_3.GeometrijskaOptika

open Real InnerProductGeometry
open scoped RealInnerProductSpace

/-! ## Osnove: numerične meje za sinus in kosinus, slika leče -/

/-- Pomožna trditev (Taylor z ostankom iz `Complex.exp_bound`, n = 10): za `|x| ≤ 1` sta `cos x` in `sin x`
oddaljena od Taylorjevih polinomov največ `|x|¹⁰·11/36288000`.
pomozno -/
theorem taylor_sin_cos (x : ℝ) (hx : |x| ≤ 1) :
    |Real.cos x - (1 - x ^ 2 / 2 + x ^ 4 / 24 - x ^ 6 / 720 + x ^ 8 / 40320)| ≤ |x| ^ 10 * (11 / 36288000) ∧
    |Real.sin x - (x - x ^ 3 / 6 + x ^ 5 / 120 - x ^ 7 / 5040 + x ^ 9 / 362880)| ≤
      |x| ^ 10 * (11 / 36288000) := by
  have hb := Complex.exp_bound (x := (x : ℂ) * Complex.I) (by simpa using hx) (n := 10) (by norm_num)
  have h2 : Complex.I ^ 2 = -1 := Complex.I_sq
  have h3 : Complex.I ^ 3 = -Complex.I := by rw [pow_succ, h2]; ring
  have h4 : Complex.I ^ 4 = 1 := by rw [pow_succ, h3]; ring_nf; rw [h2]; ring
  have h5 : Complex.I ^ 5 = Complex.I := by rw [pow_succ, h4, one_mul]
  have h6 : Complex.I ^ 6 = -1 := by rw [pow_succ, h5, Complex.I_mul_I]
  have h7 : Complex.I ^ 7 = -Complex.I := by rw [pow_succ, h6]; ring
  have h8 : Complex.I ^ 8 = 1 := by rw [pow_succ, h7]; ring_nf; rw [h2]; ring
  have h9 : Complex.I ^ 9 = Complex.I := by rw [pow_succ, h8, one_mul]
  have hsum : ∑ m ∈ Finset.range 10, ((x : ℂ) * Complex.I) ^ m / (m.factorial : ℂ) =
      ((1 - x ^ 2 / 2 + x ^ 4 / 24 - x ^ 6 / 720 + x ^ 8 / 40320 : ℝ) : ℂ) +
      ((x - x ^ 3 / 6 + x ^ 5 / 120 - x ^ 7 / 5040 + x ^ 9 / 362880 : ℝ) : ℂ) * Complex.I := by
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, mul_pow, h2, h3, h4, h5, h6, h7, h8, h9,
      Nat.factorial]
    push_cast
    ring
  rw [hsum, Complex.exp_ofReal_mul_I] at hb
  have hn : ‖(x : ℂ) * Complex.I‖ = |x| := by simp
  rw [hn] at hb
  have e : (Real.cos x : ℂ) + (Real.sin x : ℂ) * Complex.I -
      (((1 - x ^ 2 / 2 + x ^ 4 / 24 - x ^ 6 / 720 + x ^ 8 / 40320 : ℝ) : ℂ) +
      ((x - x ^ 3 / 6 + x ^ 5 / 120 - x ^ 7 / 5040 + x ^ 9 / 362880 : ℝ) : ℂ) * Complex.I) =
      ((Real.cos x - (1 - x ^ 2 / 2 + x ^ 4 / 24 - x ^ 6 / 720 + x ^ 8 / 40320) : ℝ) : ℂ) +
      ((Real.sin x - (x - x ^ 3 / 6 + x ^ 5 / 120 - x ^ 7 / 5040 + x ^ 9 / 362880) : ℝ) : ℂ) *
        Complex.I := by push_cast; ring
  rw [e] at hb
  have hk : |x| ^ 10 * ((Nat.succ 10 : ℕ) * ((Nat.factorial 10 : ℕ) * (10 : ℕ) : ℝ)⁻¹) =
      |x| ^ 10 * (11 / 36288000) := by norm_num [Nat.factorial]
  rw [hk] at hb
  constructor
  · refine le_trans (le_of_eq ?_) ((Complex.abs_re_le_norm _).trans hb)
    rw [Complex.add_re, Complex.ofReal_re, Complex.re_ofReal_mul, Complex.I_re, mul_zero, add_zero]
  · refine le_trans (le_of_eq ?_) ((Complex.abs_im_le_norm _).trans hb)
    rw [Complex.add_im, Complex.ofReal_im, Complex.im_ofReal_mul, Complex.I_im, mul_one, zero_add]

/-- Predpostavke trditve `taylor_sin_cos` se dajo izpolniti (`x = 0`). -/
example : |(0:ℝ)| ≤ 1 := by norm_num

/-- Pomožna trditev: `|π − 3,1415926536| ≤ 10⁻¹⁰` (iz `pi_gt_d20`, `pi_lt_d20`).
pomozno -/
theorem pi_blizu : |π - 3.1415926536| ≤ 1 / 10 ^ 10 := by
  have h1 := pi_gt_d20
  have h2 := pi_lt_d20
  rw [abs_le]; constructor <;> norm_num at * <;> linarith

/-- Pomožna trditev: `cos` pri kotu `θ°` (`0 ≤ θ ≤ 57`) je blizu Taylorjevega polinoma v
`q = θ·3,1415926536/180`.
pomozno -/
theorem cos_stopinj (θ q : ℝ) (hq : q = θ * 3.1415926536 / 180) (h0 : 0 ≤ θ) (h1 : θ ≤ 57) :
    |Real.cos (θ * π / 180) - (1 - q ^ 2 / 2 + q ^ 4 / 24 - q ^ 6 / 720 + q ^ 8 / 40320)| ≤
      θ / 180 * (1 / 10 ^ 10) + q ^ 10 * (11 / 36288000) := by
  have hq0 : 0 ≤ q := by rw [hq]; positivity
  have hq1 : |q| ≤ 1 := by rw [abs_of_nonneg hq0, hq]; linarith
  have ht := (taylor_sin_cos q hq1).1
  rw [abs_of_nonneg hq0] at ht
  have hd : |θ * π / 180 - q| ≤ θ / 180 * (1 / 10 ^ 10) := by
    rw [hq, show θ * π / 180 - θ * 3.1415926536 / 180 = θ / 180 * (π - 3.1415926536) by ring, abs_mul,
      abs_of_nonneg (by positivity)]
    exact mul_le_mul_of_nonneg_left pi_blizu (by positivity)
  calc _ = |(Real.cos (θ * π / 180) - Real.cos q) +
        (Real.cos q - (1 - q ^ 2 / 2 + q ^ 4 / 24 - q ^ 6 / 720 + q ^ 8 / 40320))| := by ring_nf
    _ ≤ _ := (abs_add_le _ _).trans (add_le_add ((abs_cos_sub_cos_le _ _).trans hd) ht)

/-- Predpostavke trditev `cos_stopinj` in `sin_stopinj` se dajo izpolniti (`θ = q = 0`). -/
example : (0:ℝ) = 0 * 3.1415926536 / 180 ∧ (0:ℝ) ≤ 0 ∧ (0:ℝ) ≤ 57 := by norm_num

/-- Pomožna trditev: `sin` pri kotu `θ°` (`0 ≤ θ ≤ 57`) je blizu Taylorjevega polinoma v
`q = θ·3,1415926536/180`.
pomozno -/
theorem sin_stopinj (θ q : ℝ) (hq : q = θ * 3.1415926536 / 180) (h0 : 0 ≤ θ) (h1 : θ ≤ 57) :
    |Real.sin (θ * π / 180) - (q - q ^ 3 / 6 + q ^ 5 / 120 - q ^ 7 / 5040 + q ^ 9 / 362880)| ≤
      θ / 180 * (1 / 10 ^ 10) + q ^ 10 * (11 / 36288000) := by
  have hq0 : 0 ≤ q := by rw [hq]; positivity
  have hq1 : |q| ≤ 1 := by rw [abs_of_nonneg hq0, hq]; linarith
  have ht := (taylor_sin_cos q hq1).2
  rw [abs_of_nonneg hq0] at ht
  have hd : |θ * π / 180 - q| ≤ θ / 180 * (1 / 10 ^ 10) := by
    rw [hq, show θ * π / 180 - θ * 3.1415926536 / 180 = θ / 180 * (π - 3.1415926536) by ring, abs_mul,
      abs_of_nonneg (by positivity)]
    exact mul_le_mul_of_nonneg_left pi_blizu (by positivity)
  calc _ = |(Real.sin (θ * π / 180) - Real.sin q) +
        (Real.sin q - (q - q ^ 3 / 6 + q ^ 5 / 120 - q ^ 7 / 5040 + q ^ 9 / 362880))| := by ring_nf
    _ ≤ _ := (abs_add_le _ _).trans (add_le_add ((abs_sin_sub_sin_le _ _).trans hd) ht)

/-- Slika predmeta višine P na razdalji a: na razdalji b in višini y se sekata vzporedni žarek (po leči gre skozi
gorišče) in žarek skozi središče leče. -/
structure Slika (f a P b y : ℝ) : Prop where
  vzporedni : y = P - P / f * b
  sredinski : y = -(P / a) * b

/-- Slika je natanko tam, kjer velja enačba leče, na višini −P·b/a.
pomozno -/
theorem slika_iff (f a P b y : ℝ) (hf : f ≠ 0) (ha : a ≠ 0) (hP : P ≠ 0) :
    Slika f a P b y ↔ b ≠ 0 ∧ 1 / f = 1 / a + 1 / b ∧ y = -(P * (b / a)) := by
  constructor
  · rintro ⟨h1, h2⟩
    have hb : b ≠ 0 := by
      rintro rfl; apply hP; rw [h2] at h1; simpa using h1.symm
    refine ⟨hb, ?_, by rw [h2]; ring⟩
    rw [h2] at h1
    field_simp at h1 ⊢
    linarith
  · rintro ⟨hb, h, h2⟩
    refine ⟨?_, by rw [h2]; ring⟩
    rw [h2]
    have : P / f * b = P * b * (1 / f) := by ring
    rw [this, h]; field_simp; ring

/-- pomozno -/
theorem slika_lin {f a P b y : ℝ} (hf : f ≠ 0) (ha : a ≠ 0) (hP : P ≠ 0) (h : Slika f a P b y) :
    b * (a - f) = a * f ∧ y * (a - f) = -(P * f) := by
  obtain ⟨hb, e, hy⟩ := (slika_iff _ _ _ _ _ hf ha hP).1 h
  have e' : b * (a - f) = a * f := by field_simp at e; linarith
  refine ⟨e', ?_⟩
  rw [hy, show -(P * (b / a)) * (a - f) = -(P / a * (b * (a - f))) by ring, e']; field_simp

/-- Kjer predmet ni v gorišču, slika obstaja.
pomozno -/
theorem slika_obstaja (f a P : ℝ) (hf : f ≠ 0) (ha : a ≠ 0) (h : a ≠ f) :
    Slika f a P (a * f / (a - f)) (-(P * f / (a - f))) := by
  have : a - f ≠ 0 := sub_ne_zero.2 h
  constructor <;> field_simp
  ring

/-- Zbiralna leča, predmet med goriščem in lečo: slika je navidezna, pokončna in povečana.
pomozno -/
theorem lupa {f a P b y : ℝ} (ha : 0 < a) (haf : a < f) (hP : 0 < P) (h : Slika f a P b y) : b < 0 ∧ P < y := by
  have hf : 0 < f := ha.trans haf
  obtain ⟨h1, h2⟩ := slika_lin hf.ne' ha.ne' hP.ne' h
  have : 0 < a * f := by positivity
  constructor
  · by_contra hh; push Not at hh; nlinarith
  · by_contra hh; push Not at hh; nlinarith

/-- Pri vsaki sliki je |y|/P = |b|/a.
pomozno -/
theorem povecava_abs {f a P b y : ℝ} (hf : f ≠ 0) (ha : 0 < a) (hP : 0 < P) (h : Slika f a P b y) : |y| / P = |b| / a := by
  rw [((slika_iff _ _ _ _ _ hf ha.ne' hP.ne').1 h).2.2, abs_neg, abs_mul, abs_div, abs_of_pos hP, abs_of_pos ha]
  field_simp

/-- Kot x stopinj v radianih. -/
noncomputable def st (x : ℝ) : ℝ := x * π / 180
/-- Centimeter. -/
noncomputable def cm : ℝ := 1 / 100
/-- Milimeter. -/
noncomputable def mm : ℝ := 1 / 1000
/-- Prostor. -/
abbrev E3 := EuclideanSpace ℝ (Fin 3)
/-- Lomni zakon za vpadni kot x in lomni kot y (v stopinjah). -/
def Lom (n₁ n₂ x y : ℝ) : Prop := n₁ * sin (st x) = n₂ * sin (st y) ∧ 0 ≤ y ∧ y ≤ 90

/-- pomozno -/
theorem sin_meja (θ lo hi q : ℝ) (hq : q = θ * 3.1415926536 / 180) (h0 : 0 ≤ θ) (h1 : θ ≤ 57)
    (a : lo < q - q ^ 3 / 6 + q ^ 5 / 120 - q ^ 7 / 5040 + q ^ 9 / 362880 -
      (θ / 180 * (1 / 10 ^ 10) + q ^ 10 * (11 / 36288000)))
    (b : q - q ^ 3 / 6 + q ^ 5 / 120 - q ^ 7 / 5040 + q ^ 9 / 362880 +
      (θ / 180 * (1 / 10 ^ 10) + q ^ 10 * (11 / 36288000)) < hi) : lo < sin (st θ) ∧ sin (st θ) < hi := by
  have h := abs_le.1 (sin_stopinj θ q hq h0 h1)
  rw [st]; constructor <;> linarith [h.1, h.2]
/-- pomozno -/
theorem cos_meja (θ lo hi q : ℝ) (hq : q = θ * 3.1415926536 / 180) (h0 : 0 ≤ θ) (h1 : θ ≤ 57)
    (a : lo < 1 - q ^ 2 / 2 + q ^ 4 / 24 - q ^ 6 / 720 + q ^ 8 / 40320 -
      (θ / 180 * (1 / 10 ^ 10) + q ^ 10 * (11 / 36288000)))
    (b : 1 - q ^ 2 / 2 + q ^ 4 / 24 - q ^ 6 / 720 + q ^ 8 / 40320 +
      (θ / 180 * (1 / 10 ^ 10) + q ^ 10 * (11 / 36288000)) < hi) : lo < cos (st θ) ∧ cos (st θ) < hi := by
  have h := abs_le.1 (cos_stopinj θ q hq h0 h1)
  rw [st]; constructor <;> linarith [h.1, h.2]
/-- pomozno -/
theorem sin_kompl (x : ℝ) : sin (st x) = cos (st (90 - x)) := by
  rw [← cos_pi_div_two_sub]; congr 1; unfold st; ring
/-- pomozno -/
theorem s0 : sin (st 0) = 0 := by simp [st]
/-- pomozno -/
theorem s30 : sin (st 30) = 1 / 2 := by rw [show st 30 = π / 6 by unfold st; ring, sin_pi_div_six]
/-- pomozno -/
theorem s60 : sin (st 60) = √3 / 2 := by rw [show st 60 = π / 3 by unfold st; ring, sin_pi_div_three]
/-- pomozno -/
theorem s90 : sin (st 90) = 1 := by rw [show st 90 = π / 2 by unfold st; ring, sin_pi_div_two]
/-- pomozno -/
theorem s50 : 0.76604 < sin (st 50) ∧ sin (st 50) < 0.76605 :=
  sin_meja 50 _ _ _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- pomozno -/
theorem s80 : 0.9848 < sin (st 80) ∧ sin (st 80) < 0.98481 := by
  rw [sin_kompl, show (90 - 80 : ℝ) = 10 by norm_num]
  exact cos_meja 10 _ _ _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem sin_raste {x y : ℝ} (h0 : 0 ≤ x) (h : x < y) (h1 : y ≤ 90) : sin (st x) < sin (st y) := by
  have hp := pi_pos
  refine sin_lt_sin_of_lt_of_le_pi_div_two ?_ ?_ ?_ <;> unfold st
  · have : 0 ≤ x * π / 180 := by positivity
    linarith
  · nlinarith
  · gcongr
/-- pomozno -/
theorem sin_raste_iff {x y : ℝ} (hx : 0 ≤ x) (hx' : x ≤ 90) (hy : 0 ≤ y) (hy' : y ≤ 90) :
    sin (st x) < sin (st y) ↔ x < y := by
  refine ⟨fun h => ?_, fun h => sin_raste hx h hy'⟩
  by_contra hh
  rcases (not_lt.1 hh).lt_or_eq with h1 | h1
  · linarith [sin_raste hy h1 hx']
  · rw [h1] at h; exact lt_irrefl _ h
/-- pomozno -/
theorem sin_nn {x : ℝ} (h0 : 0 ≤ x) (h1 : x ≤ 90) : 0 ≤ sin (st x) := by
  rcases h0.lt_or_eq with h | h
  · rw [← s0]; exact (sin_raste le_rfl h h1).le
  · rw [← h, s0]
/-- Lomni kot med lo in hi iz mej za sinus.
pomozno -/
theorem kot_meje {n₁ n₂ x y u v : ℝ} (lo hi : ℝ) (h : Lom n₁ n₂ x y) (hn : 0 < n₂)
    (l0 : 0 ≤ lo) (h9 : hi ≤ 90) (hl : lo ≤ hi) (a : sin (st lo) < u) (a' : n₂ * u ≤ n₁ * sin (st x))
    (b : v < sin (st hi)) (b' : n₁ * sin (st x) ≤ n₂ * v) : lo < y ∧ y < hi := by
  rw [h.1] at a' b'
  exact ⟨(sin_raste_iff l0 (hl.trans h9) h.2.1 h.2.2).1 (a.trans_le (le_of_mul_le_mul_left a' hn)),
    (sin_raste_iff h.2.1 h.2.2 (l0.trans hl) h9).1 (lt_of_le_of_lt (le_of_mul_le_mul_left b' hn) b)⟩
/-- Kjer je n₁ sin x ≤ n₂, lomljeni žarek obstaja.
pomozno -/
theorem lom_prica (n₁ n₂ x : ℝ) (h1 : 0 ≤ n₁) (hn : 0 < n₂) (h0 : 0 ≤ x) (hx : x ≤ 90) (h : n₁ * sin (st x) ≤ n₂) :
    Lom n₁ n₂ x (arcsin (n₁ * sin (st x) / n₂) * 180 / π) := by
  have hp := pi_pos
  have hs := sin_nn h0 hx
  have h3 : 0 ≤ n₁ * sin (st x) / n₂ := by positivity
  have e : st (arcsin (n₁ * sin (st x) / n₂) * 180 / π) = arcsin (n₁ * sin (st x) / n₂) := by unfold st; field_simp
  refine ⟨?_, ?_, ?_⟩
  · rw [e, sin_arcsin (by linarith) ((div_le_one hn).2 h)]; field_simp
  · have := arcsin_nonneg.2 h3; positivity
  · rw [div_le_iff₀ hp]; have := arcsin_le_pi_div_two (n₁ * sin (st x) / n₂); linarith
/-- V optično gostejšo ali enako snov lomljeni žarek vedno obstaja.
pomozno -/
theorem lom_prica' (n₁ n₂ x : ℝ) (h1 : 0 < n₁) (hn : n₁ ≤ n₂) (h0 : 0 ≤ x) (hx : x ≤ 90) :
    Lom n₁ n₂ x (arcsin (n₁ * sin (st x) / n₂) * 180 / π) :=
  lom_prica n₁ n₂ x h1.le (h1.trans_le hn) h0 hx (by have := sin_le_one (st x); nlinarith)
/-- Obrnjena pot žarka.
pomozno -/
theorem lom_obrni {n₁ n₂ x y : ℝ} (h : Lom n₁ n₂ x y) (h0 : 0 ≤ x) (hx : x ≤ 90) : Lom n₂ n₁ y x := ⟨h.1.symm, h0, hx⟩
/-- K pravokotnici oziroma od pravokotnice.
pomozno -/
theorem lom_smer {n₁ n₂ x y : ℝ} (h : Lom n₁ n₂ x y) (h1 : 0 < n₁) (h0 : 0 < x) (hx : x ≤ 90) (hn : n₁ < n₂) : y < x := by
  have hs : 0 < sin (st x) := by rw [← s0]; exact sin_raste le_rfl h0 hx
  have h2 : 0 < n₂ := h1.trans hn
  refine (sin_raste_iff h.2.1 h.2.2 h0.le hx).1 ?_
  have := h.1
  by_contra hh
  have : n₂ * sin (st x) ≤ n₂ * sin (st y) := mul_le_mul_of_nonneg_left (not_lt.1 hh) h2.le
  nlinarith
/-- pomozno -/
theorem lom_smer' {n₁ n₂ x y : ℝ} (h : Lom n₁ n₂ x y) (h2 : 0 < n₂) (h0 : 0 < x) (hx : x ≤ 90) (hn : n₂ < n₁) : x < y := by
  have hy : 0 < y := by
    rcases h.2.1.lt_or_eq with h3 | h3
    · exact h3
    · exfalso
      have h4 := h.1
      have hs : 0 < sin (st x) := by rw [← s0]; exact sin_raste le_rfl h0 hx
      rw [← h3, s0, mul_zero] at h4
      have := mul_pos (h2.trans hn) hs; linarith
  exact lom_smer (lom_obrni h h0.le hx) h2 hy h.2.2 hn

/-- Mejni kot iz vode v zrak: 1,33·sin α = 1.
pomozno -/
theorem mejni_voda {a : ℝ} (h0 : 0 ≤ a) (h9 : a ≤ 90) (h : Lom 1.33 1.00 a 90) :
    sin (st a) = 1.00 / 1.33 ∧ 48.75 < a ∧ a < 48.76 := by
  have e : sin (st a) = 1.00 / 1.33 := by have := h.1; rw [s90] at this; norm_num at this ⊢; linarith
  refine ⟨e, ?_, ?_⟩
  · refine (sin_raste_iff (by norm_num) (by norm_num) h0 h9).1 ?_
    rw [e]
    exact (sin_meja 48.75 0 (1.00 / 1.33) _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2
  · refine (sin_raste_iff h0 h9 (by norm_num) (by norm_num)).1 ?_
    rw [e]
    exact (sin_meja 48.76 (1.00 / 1.33) 1 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1
/-- pomozno -/
theorem mejni_prica : ∃ a, 0 ≤ a ∧ a ≤ 90 ∧ Lom 1.33 1.00 a 90 := by
  have h := lom_prica' 1.00 1.33 90 (by norm_num) (by norm_num) (by norm_num) le_rfl
  exact ⟨_, h.2.1, h.2.2, lom_obrni h (by norm_num) le_rfl⟩

/-- pomozno -/
theorem leca_b {f a P b y : ℝ} (hf : f ≠ 0) (ha : 0 < a) (hP : 0 < P) (h : Slika f a P b y) (hq : a ≠ f) :
    b = a * f / (a - f) ∧ y = -(P * f / (a - f)) := by
  have h0 : a - f ≠ 0 := sub_ne_zero.2 hq
  obtain ⟨h1, h2⟩ := slika_lin hf ha.ne' hP.ne' h
  exact ⟨by rw [eq_div_iff h0]; exact h1, by rw [← neg_div, eq_div_iff h0]; exact h2⟩
/-- Predmet dlje od 2f, med f in 2f, bližje od f.
pomozno -/
theorem leca_lege {f a P b y : ℝ} (hf : 0 < f) (ha : 0 < a) (hP : 0 < P) (h : Slika f a P b y) :
    (2 * f < a → 0 < b ∧ |y| < P) ∧ (f < a → a < 2 * f → 0 < b ∧ P < |y|) ∧ (a < f → b < 0 ∧ 0 < y ∧ P < y) := by
  obtain ⟨h1, h2⟩ := slika_lin hf.ne' ha.ne' hP.ne' h
  refine ⟨fun h3 => ?_, fun h3 h4 => ?_, fun h3 => ?_⟩
  · have hq : 0 < a - f := by linarith
    obtain ⟨e1, e2⟩ := leca_b hf.ne' ha hP h (by linarith)
    refine ⟨by rw [e1]; positivity, ?_⟩
    rw [e2, abs_neg, abs_of_pos (by positivity), div_lt_iff₀ hq]; nlinarith
  · have hq : 0 < a - f := by linarith
    obtain ⟨e1, e2⟩ := leca_b hf.ne' ha hP h (by linarith)
    refine ⟨by rw [e1]; positivity, ?_⟩
    rw [e2, abs_neg, abs_of_pos (by positivity), lt_div_iff₀ hq]; nlinarith
  · obtain ⟨a1, a2⟩ := lupa ha h3 hP h
    exact ⟨a1, hP.trans a2, a2⟩
/-- pomozno -/
theorem zgled_risba : Slika 2 3 1.5 6 (-3) := by constructor <;> norm_num
/-- pomozno -/
theorem zgled_dalec : Slika 10 30 1 15 (-0.5) := by constructor <;> norm_num
/-- pomozno -/
theorem zgled_blizu : Slika 10 5 1 (-10) 2 := by constructor <;> norm_num

/-! ## Razlaga 1 in 2: lom -/

/-- Razlaga 1: lomni zakon (zrak–voda) da pri 10° lomni kot 7,5° na desetinko, to je 0,75 vpadnega.
trditev: FIZ-SS-3/geometrijska-optika#deset-stopinj
besedilo: »Pri $\alpha = 10^\circ$ izmerimo $\beta = 7{,}5^\circ$, torej je lomni kot $0{,}75$ vpadnega.« -/
theorem deset_stopinj (y : ℝ) (h : Lom 1.00 1.33 10 y) : |y - 7.5| < 0.05 ∧ (7.5 : ℝ) = 0.75 * 10 := by
  obtain ⟨a, b⟩ := sin_meja 10 0.17364 0.17365 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨c, d⟩ := kot_meje 7.45 7.55 h (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (sin_meja 7.45 0 0.1299 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2 (by linarith)
    (sin_meja 7.55 0.1311 1 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1 (by linarith)
  exact ⟨by rw [abs_lt]; constructor <;> linarith, by norm_num⟩
example := deset_stopinj _ (lom_prica' 1.00 1.33 10 (by norm_num) (by norm_num) (by norm_num) (by norm_num))
/-- Tabela, 30°: ugibanje 22,5°, lomni zakon 22,1°.
trditev: FIZ-SS-3/geometrijska-optika#tabela-30
besedilo: »| $30^\circ$ | $22{,}5^\circ$ | $22{,}1^\circ$ |« -/
theorem tabela_30 (y : ℝ) (h : Lom 1.00 1.33 30 y) : (0.75 * 30 : ℝ) = 22.5 ∧ |y - 22.1| < 0.05 := by
  obtain ⟨c, d⟩ := kot_meje 22.05 22.15 h (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (sin_meja 22.05 0 0.3755 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2 (by rw [s30]; norm_num)
    (sin_meja 22.15 0.377 1 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1 (by rw [s30]; norm_num)
  exact ⟨by norm_num, by rw [abs_lt]; constructor <;> linarith⟩
example := tabela_30 _ (lom_prica' 1.00 1.33 30 (by norm_num) (by norm_num) (by norm_num) (by norm_num))
/-- Tabela, 60°: ugibanje 45,0°, lomni zakon 40,6°.
trditev: FIZ-SS-3/geometrijska-optika#tabela-60
besedilo: »| $60^\circ$ | $45{,}0^\circ$ | $40{,}6^\circ$ |« -/
theorem tabela_60 (y : ℝ) (h : Lom 1.00 1.33 60 y) : (0.75 * 60 : ℝ) = 45.0 ∧ |y - 40.6| < 0.05 := by
  have a : 1.73205 < √3 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have b : √3 < 1.73206 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  obtain ⟨c, d⟩ := kot_meje 40.55 40.65 h (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (sin_meja 40.55 0 0.6502 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2 (by rw [s60]; linarith)
    (sin_meja 40.65 0.6514 1 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1 (by rw [s60]; linarith)
  exact ⟨by norm_num, by rw [abs_lt]; constructor <;> linarith⟩
example := tabela_60 _ (lom_prica' 1.00 1.33 60 (by norm_num) (by norm_num) (by norm_num) (by norm_num))
/-- Tabela, 80°: ugibanje 60,0°, lomni zakon 47,8°.
trditev: FIZ-SS-3/geometrijska-optika#tabela-80
besedilo: »| $80^\circ$ | $60{,}0^\circ$ | $47{,}8^\circ$ |« -/
theorem tabela_80 (y : ℝ) (h : Lom 1.00 1.33 80 y) : (0.75 * 80 : ℝ) = 60.0 ∧ |y - 47.8| < 0.05 := by
  obtain ⟨a, b⟩ := s80
  obtain ⟨c, d⟩ := kot_meje 47.75 47.85 h (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (sin_meja 47.75 0 0.7403 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2 (by linarith)
    (sin_meja 47.85 0.7413 1 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1 (by linarith)
  exact ⟨by norm_num, by rw [abs_lt]; constructor <;> linarith⟩
example := tabela_80 _ (lom_prica' 1.00 1.33 80 (by norm_num) (by norm_num) (by norm_num) (by norm_num))

/-- Razlaga 2: svetloba je v vakuumu n-krat hitrejša kot v snovi natanko tedaj, ko je n = c₀/c; pri c < c₀ je n > 1.
trditev: FIZ-SS-3/geometrijska-optika#lomni-kolicnik
besedilo: »$$n = \frac{c_0}{c}$$« -/
theorem lomni_kolicnik (n c₀ c : ℝ) (hc : 0 < c) (h : c < c₀) : (c₀ = n * c ↔ n = c₀ / c) ∧ 1 < c₀ / c :=
  ⟨by rw [eq_div_iff hc.ne', eq_comm], (one_lt_div hc).2 h⟩
example := lomni_kolicnik 1.5 3 2 (by norm_num) (by norm_num)
/-- Razlaga 2: v istem času t val v prvi snovi napreduje za c₁t = d sin α, v drugi za c₂t = d sin β (d je odsek meje);
z n = c₀/c sledi lomni zakon.
trditev: FIZ-SS-3/geometrijska-optika#lomni-zakon
besedilo: »$$n_1 \sin\alpha = n_2 \sin\beta$$« -/
theorem lomni_zakon (c₀ c₁ c₂ d t α β n₁ n₂ : ℝ) (h1 : 0 < c₁) (h2 : 0 < c₂) (hd : 0 < d) (e1 : d * sin α = c₁ * t)
    (e2 : d * sin β = c₂ * t) (hn1 : n₁ = c₀ / c₁) (hn2 : n₂ = c₀ / c₂) : n₁ * sin α = n₂ * sin β := by
  have a : sin α = c₁ * t / d := by rw [← e1]; field_simp
  have b : sin β = c₂ * t / d := by rw [← e2]; field_simp
  rw [a, b, hn1, hn2]; field_simp
example := lomni_zakon 3 2 1 1 (1 / 2) (π / 2) (π / 6) (3 / 2) 3 (by norm_num) (by norm_num) (by norm_num)
  (by rw [sin_pi_div_two]; norm_num) (by rw [sin_pi_div_six]) rfl (by norm_num)
/-- Razlaga 2: pri n₂ > n₁ je β < α, v obratni smeri (iz snovi 2 v snov 1) je lomni kot večji od vpadnega.
trditev: FIZ-SS-3/geometrijska-optika#k-pravokotnici
besedilo: »Če je $n_2 > n_1$, je $\beta < \alpha$: žarek se lomi **k pravokotnici**. V obratni smeri se lomi **od pravokotnice**.« -/
theorem k_pravokotnici (n₁ n₂ α β : ℝ) (h1 : 0 < n₁) (hn : n₁ < n₂) (h0 : 0 < α) (h9 : α ≤ 90) :
    (Lom n₁ n₂ α β → β < α) ∧ (Lom n₂ n₁ α β → α < β) :=
  ⟨fun h => lom_smer h h1 h0 h9 hn, fun h => lom_smer' h h1 h0 h9 hn⟩
example := (k_pravokotnici 1 1.33 30 _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1
  (lom_prica' 1 1.33 30 (by norm_num) (by norm_num) (by norm_num) (by norm_num))
/-- Premisli: pri majhnih kotih (v radianih, α > 0) se sin α od α razlikuje za manj kot α³/6.
trditev: FIZ-SS-3/geometrijska-optika#majhni-koti
besedilo: »Tam je $\sin\alpha$ skoraj sorazmeren z $\alpha$« -/
theorem majhni_koti (α : ℝ) (h0 : 0 < α) : sin α < α ∧ α - α ^ 3 / 6 < sin α :=
  ⟨sin_lt h0, sin_gt_sub_cube h0⟩
example := majhni_koti 0.1 (by norm_num)

/-! ## Razlaga 3 in 4: odboj in popolni odboj -/

/-- Smer d, zrcaljena čez ravnino s pravokotnico n. -/
noncomputable def odbita (d n : E3) : E3 := d - (2 * ⟪d, n⟫) • n
/-- pomozno -/
theorem odbita_kot (d n : E3) (hn : ‖n‖ = 1) : angle (odbita d n) n = angle (-d) n := by
  have h1 : ⟪odbita d n, n⟫ = -⟪d, n⟫ := by
    rw [odbita, inner_sub_left, inner_smul_left, real_inner_self_eq_norm_sq, hn]; simp; ring
  have h2 : ‖odbita d n‖ = ‖d‖ := by
    rw [← sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _), odbita, norm_sub_sq_real, inner_smul_right, norm_smul, hn, mul_one,
      Real.norm_eq_abs, sq_abs]
    ring
  rw [angle, angle, h1, h2, norm_neg, inner_neg_left]
/-- Razlaga 3: odbojni kot (med odbitim žarkom in pravokotnico) je enak vpadnemu (med obrnjenim vpadnim žarkom in
pravokotnico), odbiti žarek leži v ravnini vpadnega žarka in pravokotnice.
trditev: FIZ-SS-3/geometrijska-optika#odbojni-zakon
besedilo: »odbojni kot $\alpha'$ je enak vpadnemu, $\alpha' = \alpha$, in oba žarka ležita v isti ravnini s pravokotnico.« -/
theorem odbojni_zakon (d n : E3) (hn : ‖n‖ = 1) :
    angle (odbita d n) n = angle (-d) n ∧ odbita d n ∈ Submodule.span ℝ {d, n} := by
  refine ⟨odbita_kot d n hn, ?_⟩
  unfold odbita
  exact Submodule.sub_mem _ (Submodule.subset_span (by simp)) (Submodule.smul_mem _ _ (Submodule.subset_span (by simp)))
example := odbojni_zakon (EuclideanSpace.single 0 1 - EuclideanSpace.single 1 1) (EuclideanSpace.single 1 1) (by simp)
/-- Razlaga 4: iz optično gostejše v redkejšo snov je lomni kot večji od vpadnega.
trditev: FIZ-SS-3/geometrijska-optika#od-pravokotnice
besedilo: »Žarek se lomi od pravokotnice, zato je $\beta$ večji od $\alpha$.« -/
theorem od_pravokotnice (α β : ℝ) (h0 : 0 < α) (h9 : α ≤ 90) (h : Lom 1.33 1.00 α β) : α < β :=
  lom_smer' h (by norm_num) h0 h9 (by norm_num)
example := od_pravokotnice 30 _ (by norm_num) (by norm_num)
  (lom_prica 1.33 1.00 30 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by rw [s30]; norm_num))
/-- Razlaga 4: vpadni kot, ki mu ustreza lomni kot 90°, je natanko določen s sin αₘ = n₂/n₁.
trditev: FIZ-SS-3/geometrijska-optika#mejni-kot
besedilo: »$$\sin\alpha_m = \frac{n_2}{n_1}$$« -/
theorem mejni_kot (n₁ n₂ a : ℝ) (h1 : 0 < n₁) : Lom n₁ n₂ a 90 ↔ sin (st a) = n₂ / n₁ := by
  rw [Lom, s90, mul_one, eq_div_iff h1.ne', mul_comm]
  exact ⟨fun h => h.1, fun h => ⟨h, by norm_num, le_rfl⟩⟩
example := mejni_kot 1.33 1 48.75 (by norm_num)
/-- pomozno -/
theorem popolni (n₁ n₂ a x : ℝ) (h1 : 0 < n₁) (h2 : 0 < n₂) (ha : 0 ≤ a) (h : Lom n₁ n₂ a 90) (hx : a < x) (h9 : x ≤ 90) :
    (¬∃ y, Lom n₁ n₂ x y) ∧ n₂ < n₁ := by
  have e := h.1
  rw [s90, mul_one] at e
  have := sin_raste ha hx h9
  refine ⟨fun ⟨y, hy⟩ => ?_, ?_⟩
  · have h3 := hy.1; have h4 := sin_le_one (st y); nlinarith
  · have h4 := sin_le_one (st x); nlinarith
/-- Razlaga 4: nad mejnim kotom lomljenega žarka ni; to se zgodi le pri n₂ < n₁ (pri n₁ ≤ n₂ lomljeni žarek vedno je).
trditev: FIZ-SS-3/geometrijska-optika#popolni-odboj
besedilo: »Pri vpadnem kotu, večjem od mejnega, lomljenega žarka ni: vsa svetloba se odbije nazaj. To je **popolni odboj**. Zgodi se le, ko svetloba prehaja v snov z **manjšim** lomnim količnikom.« -/
theorem popolni_odboj (n₁ n₂ a x : ℝ) (h1 : 0 < n₁) (h2 : 0 < n₂) (hx0 : 0 ≤ x) (h9 : x ≤ 90) :
    (0 ≤ a → Lom n₁ n₂ a 90 → a < x → ¬∃ y, Lom n₁ n₂ x y) ∧ ((¬∃ y, Lom n₁ n₂ x y) → n₂ < n₁) := by
  refine ⟨fun h0 h hx => (popolni n₁ n₂ a x h1 h2 h0 h hx h9).1, fun h => ?_⟩
  by_contra hh
  exact h ⟨_, lom_prica' n₁ n₂ x h1 (not_lt.1 hh) hx0 h9⟩
example := (popolni_odboj 2 1 30 60 (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1 (by norm_num)
  ⟨by rw [s30, s90]; norm_num, by norm_num, le_rfl⟩ (by norm_num)

/-! ## Razlaga 5: leča -/

/-- Razlaga 5: presečišče značilnih žarkov leži tam, kjer velja enačba leče.
trditev: FIZ-SS-3/geometrijska-optika#enacba-lece
besedilo: »$$\frac{1}{f} = \frac{1}{a} + \frac{1}{b}$$« -/
theorem enacba_lece (f a P b y : ℝ) (hf : f ≠ 0) (ha : a ≠ 0) (hP : P ≠ 0) :
    Slika f a P b y ↔ b ≠ 0 ∧ 1 / f = 1 / a + 1 / b ∧ y = -(P * (b / a)) := slika_iff f a P b y hf ha hP
example := enacba_lece 2 3 1.5 6 (-3) (by norm_num) (by norm_num) (by norm_num)
/-- Razlaga 5: višina realne slike S = |y| proti višini predmeta je b/a.
trditev: FIZ-SS-3/geometrijska-optika#povecava
besedilo: »$$\frac{S}{P} = \frac{b}{a}$$« -/
theorem povecava (f a P b y S : ℝ) (hf : f ≠ 0) (ha : 0 < a) (hP : 0 < P) (hb : 0 < b) (h : Slika f a P b y) (hS : S = |y|) :
    S / P = b / a := by rw [hS, povecava_abs hf ha hP h, abs_of_pos hb]
example := povecava 2 3 1.5 6 (-3) 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num) zgled_risba (by norm_num)
/-- Razlaga 5: na risbi a = 3, b = 6 (f = 2), slika dvakrat večja; za a > 2f manjša; za a < f je b < 0 in slika pokončna.
trditev: FIZ-SS-3/geometrijska-optika#lege-predmeta
besedilo: »Na risbi je $a = 3$, $b = 6$, zato je slika dvakrat večja. Če pa je predmet dlje od $2f$, je slika manjša od predmeta. Slika z $b > 0$ je **realna**: nastane za lečo in jo ujameš na zaslon. Če je predmet bližje od $f$, izide $b < 0$: slika je **navidezna**, pokončna in na isti strani kot predmet.« -/
theorem lege_predmeta (f a P b y : ℝ) (hf : 0 < f) (ha : 0 < a) (hP : 0 < P) (h : Slika f a P b y) :
    (f = 2 → a = 3 → b = 6 ∧ |y| = 2 * P) ∧ (2 * f < a → |y| < P) ∧ (a < f → b < 0 ∧ 0 < y) ∧ (0 < b ↔ f < a) := by
  obtain ⟨h1, h2, h3⟩ := leca_lege hf ha hP h
  refine ⟨?_, fun h4 => (h1 h4).2, fun h4 => ⟨(h3 h4).1, (h3 h4).2.1⟩, fun hb => ?_, fun h4 => ?_⟩
  · rintro rfl rfl
    obtain ⟨e1, e2⟩ := leca_b (by norm_num) (by norm_num) hP h (by norm_num)
    refine ⟨by rw [e1]; norm_num, ?_⟩
    rw [e2, abs_neg, abs_of_pos (by norm_num; exact hP)]; norm_num; ring
  · by_contra hh
    have e := (slika_lin hf.ne' ha.ne' hP.ne' h).1
    have : 0 < a * f := by positivity
    nlinarith [mul_nonneg hb.le (sub_nonneg.2 (not_lt.1 hh))]
  · rw [(leca_b hf.ne' ha hP h (by linarith)).1]; have : 0 < a - f := by linarith
    positivity
example := (lege_predmeta 2 3 1.5 6 (-3) (by norm_num) (by norm_num) (by norm_num) zgled_risba).1 rfl rfl
/-- Premisli: ko se predmet približuje gorišču (a' < a), sta b in višina slike večja; pri a = 2f je slika enako velika;
pri a = f slike ni (žarka sta vzporedna).
trditev: FIZ-SS-3/geometrijska-optika#priblizevanje
besedilo: »Slika se oddaljuje od leče in raste. Ko je predmet pri $2f$, je slika enako velika; bližje gorišču je vedno večja in bolj oddaljena. Ko predmet doseže gorišče, gredo žarki za lečo vzporedno in slike ni.« -/
theorem priblizevanje (f a a' P b b' y y' : ℝ) (hf : 0 < f) (h1 : f < a') (h2 : a' < a) (hP : 0 < P) (h : Slika f a P b y)
    (h' : Slika f a' P b' y') : b < b' ∧ |y| < |y'| ∧ (∀ c z, Slika f (2 * f) P c z → c = 2 * f ∧ |z| = P) ∧
      (¬∃ c z, Slika f f P c z) := by
  have ha' : 0 < a' := hf.trans h1
  have q1 : 0 < a' - f := by linarith
  have q2 : 0 < a - f := by linarith
  obtain ⟨e1, e2⟩ := leca_b hf.ne' (ha'.trans h2) hP h (by linarith)
  obtain ⟨e3, e4⟩ := leca_b hf.ne' ha' hP h' (by linarith)
  refine ⟨?_, ?_, fun c z hc => ?_, ?_⟩
  · rw [e1, e3, div_lt_div_iff₀ q2 q1]; nlinarith [mul_pos hf hf]
  · rw [e2, e4, abs_neg, abs_neg, abs_of_pos (by positivity), abs_of_pos (by positivity)]; gcongr
  · obtain ⟨e5, e6⟩ := leca_b hf.ne' (by positivity) hP hc (by linarith)
    have e : 2 * f - f = f := by ring
    rw [e] at e5 e6
    refine ⟨by rw [e5]; field_simp, ?_⟩
    rw [e6, show P * f / f = P by field_simp, abs_neg, abs_of_pos hP]
  · rintro ⟨c, z, hc⟩
    have := (slika_lin hf.ne' hf.ne' hP.ne' hc).1
    rw [sub_self, mul_zero] at this
    exact (mul_pos hf hf).ne this
example := priblizevanje 10 30 15 1 15 30 (-0.5) (-2) (by norm_num) (by norm_num) (by norm_num) (by norm_num) zgled_dalec
  (by constructor <;> norm_num)

/-! ## Rešena primera 1 in 2 -/

/-- Primer 1: iz lomnega zakona sinus lomnega kota (n₂ ≠ 0).
trditev: FIZ-SS-3/geometrijska-optika#laser-obrazec
besedilo: »$n_1 \sin\alpha = n_2 \sin\beta$, torej $\sin\beta = \dfrac{n_1 \sin\alpha}{n_2}$« -/
theorem laser_obrazec (n₁ n₂ α β : ℝ) (hn : n₂ ≠ 0) : n₁ * sin α = n₂ * sin β ↔ sin β = n₁ * sin α / n₂ := by
  rw [eq_div_iff hn, mul_comm (sin β), eq_comm]
example := laser_obrazec 1 1.33 1 1 (by norm_num)
/-- Primer 1: sin 50° = 0,766 na tri decimalke.
trditev: FIZ-SS-3/geometrijska-optika#laser-sinus
besedilo: »Sinus vpadnega kota: $\sin 50^\circ \approx 0{,}766$.« -/
theorem laser_sinus : |sin (st 50) - 0.766| < 0.0005 := by
  obtain ⟨a, b⟩ := s50; rw [abs_lt]; constructor <;> linarith
/-- Primer 1: sin β = 0,766/1,33 = 0,576 na tri decimalke.
trditev: FIZ-SS-3/geometrijska-optika#laser-sinus-beta
besedilo: »Izrazimo sinus lomnega kota: $\sin\beta = \dfrac{1{,}00 \cdot 0{,}766}{1{,}33} \approx 0{,}576$.« -/
theorem laser_sinus_beta (y : ℝ) (h : Lom 1.00 1.33 50 y) :
    sin (st y) = 1.00 * sin (st 50) / 1.33 ∧ |1.00 * 0.766 / 1.33 - (0.576 : ℝ)| < 0.0005 ∧ |sin (st y) - 0.576| < 0.0005 := by
  obtain ⟨a, b⟩ := s50
  have e := (laser_obrazec _ _ _ _ (by norm_num)).1 h.1
  refine ⟨e, by rw [abs_lt]; norm_num, ?_⟩
  have := h.1
  rw [abs_lt]; constructor <;> linarith
example := laser_sinus_beta _ (lom_prica' 1.00 1.33 50 (by norm_num) (by norm_num) (by norm_num) (by norm_num))
/-- Primer 1: lomni kot je 35,2° na desetinko.
trditev: FIZ-SS-3/geometrijska-optika#laser-kot
besedilo: »Kot poiščemo z obratno funkcijo: $\beta \approx 35{,}2^\circ$.« -/
theorem laser_kot (y : ℝ) (h : Lom 1.00 1.33 50 y) : |y - 35.2| < 0.05 := by
  obtain ⟨a, b⟩ := s50
  obtain ⟨c, d⟩ := kot_meje 35.15 35.25 h (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (sin_meja 35.15 0 0.57585 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2 (by linarith)
    (sin_meja 35.25 0.577 1 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1 (by linarith)
  rw [abs_lt]; constructor <;> linarith
example := laser_kot _ (lom_prica' 1.00 1.33 50 (by norm_num) (by norm_num) (by norm_num) (by norm_num))
/-- Primer 1, odgovor: 35,2°, bližje pravokotnici od vpadnih 50°, ker je 1,33 > 1,00.
trditev: FIZ-SS-3/geometrijska-optika#laser-odgovor
besedilo: »žarek potuje v vodi pod kotom $35{,}2^\circ$ glede na pravokotnico, torej bližje pravokotnici, ker je voda optično gostejša.« -/
theorem laser_odgovor (y : ℝ) (h : Lom 1.00 1.33 50 y) : |y - 35.2| < 0.05 ∧ y < 50 ∧ (1.00 : ℝ) < 1.33 :=
  ⟨laser_kot y h, lom_smer h (by norm_num) (by norm_num) (by norm_num) (by norm_num), by norm_num⟩
example := laser_odgovor _ (lom_prica' 1.00 1.33 50 (by norm_num) (by norm_num) (by norm_num) (by norm_num))

/-- Primer 2: mejni kot; v pravokotnem trikotniku z žarkom d (r = d sin αₘ, h = d cos αₘ) je r = h tan αₘ.
trditev: FIZ-SS-3/geometrijska-optika#okno-obrazca
besedilo: »$\sin\alpha_m = \dfrac{n_2}{n_1}$, nato $r = h \tan\alpha_m$« -/
theorem okno_obrazca (n₁ n₂ a r h d : ℝ) (h1 : 0 < n₁) (hL : Lom n₁ n₂ a 90) (hr : r = d * sin (st a))
    (hh : h = d * cos (st a)) (hh0 : 0 < h) : sin (st a) = n₂ / n₁ ∧ r = h * tan (st a) := by
  have hc : cos (st a) ≠ 0 := by rintro h0; rw [h0, mul_zero] at hh; linarith
  refine ⟨(mejni_kot n₁ n₂ a h1).1 hL, ?_⟩
  rw [hr, hh, tan_eq_sin_div_cos]; field_simp
example := okno_obrazca 2 1 30 1 (√3) 2 (by norm_num) ⟨by rw [s30, s90]; norm_num, by norm_num, le_rfl⟩
  (by rw [s30]; norm_num) (by rw [show st 30 = π / 6 by unfold st; ring, cos_pi_div_six]; ring) (by positivity)
/-- Primer 2: svetloba z neba se lomi k pravokotnici; žarek pri 90° ima v vodi lomni kot αₘ (obrnjena pot mejnega
žarka), pri manjših vpadnih kotih je lomni kot manjši.
trditev: FIZ-SS-3/geometrijska-optika#okno-obrnjena-pot
besedilo: »Svetloba z neba se ob vstopu v vodo lomi k pravokotnici. Celo žarek, ki vpada tik ob gladini ($90^\circ$), ima v vodi lomni kot le $\alpha_m$, saj je to obrnjena pot mejnega žarka.« -/
theorem okno_obrnjena_pot (a x y : ℝ) (h0 : 0 ≤ a) (h9 : a ≤ 90) (h : Lom 1.33 1.00 a 90) (hx0 : 0 < x) (hx : x < 90)
    (hy : Lom 1.00 1.33 x y) : y < x ∧ Lom 1.00 1.33 90 a ∧ y < a := by
  refine ⟨lom_smer hy (by norm_num) hx0 hx.le (by norm_num), lom_obrni h h0 h9, ?_⟩
  refine (sin_raste_iff hy.2.1 hy.2.2 h0 h9).1 ?_
  have e1 := h.1; have e2 := hy.1; have e3 := sin_raste hx0.le hx le_rfl
  rw [s90] at e1 e3; nlinarith
example : ∃ a : ℝ, 0 ≤ a := by
  obtain ⟨a, h0, h9, h⟩ := mejni_prica
  have := okno_obrnjena_pot a 50 _ h0 h9 h (by norm_num) (by norm_num)
    (lom_prica' 1.00 1.33 50 (by norm_num) (by norm_num) (by norm_num) (by norm_num))
  exact ⟨a, h0⟩
/-- Primer 2: sin αₘ = 1/1,33 = 0,752 (na tri decimalke), αₘ = 48,8° (na desetinko).
trditev: FIZ-SS-3/geometrijska-optika#okno-mejni
besedilo: »$\sin\alpha_m = \dfrac{1{,}00}{1{,}33} \approx 0{,}752$, torej $\alpha_m \approx 48{,}8^\circ$.« -/
theorem okno_mejni (a : ℝ) (h0 : 0 ≤ a) (h9 : a ≤ 90) (h : Lom 1.33 1.00 a 90) :
    sin (st a) = 1.00 / 1.33 ∧ |1.00 / 1.33 - (0.752 : ℝ)| < 0.0005 ∧ |a - 48.8| < 0.05 := by
  obtain ⟨e, h1, h2⟩ := mejni_voda h0 h9 h
  exact ⟨e, by rw [abs_lt]; norm_num, by rw [abs_lt]; constructor <;> linarith⟩
example : ∃ a : ℝ, |a - 48.8| < 0.05 := by
  obtain ⟨a, h0, h9, h⟩ := mejni_prica; exact ⟨a, (okno_mejni a h0 h9 h).2.2⟩
/-- Primer 2: tan 48,8° = 1,14 na dve decimalki.
trditev: FIZ-SS-3/geometrijska-optika#okno-tangens
besedilo: »$\tan 48{,}8^\circ \approx 1{,}14$.« -/
theorem okno_tangens : |tan (st 48.8) - 1.14| < 0.005 := by
  obtain ⟨a, b⟩ := sin_meja 48.8 0.7524 0.75242 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨c, d⟩ := cos_meja 48.8 0.65868 0.6587 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have hc : 0 < cos (st 48.8) := by linarith
  rw [tan_eq_sin_div_cos, abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ hc, div_lt_iff₀ hc]
  constructor <;> linarith
/-- Primer 2: r = 2,0·1,14 = 2,28, na desetinko 2,3 m.
trditev: FIZ-SS-3/geometrijska-optika#okno-polmer
besedilo: »$r = 2{,}0\,\mathrm{m} \cdot 1{,}14 \approx 2{,}3\,\mathrm{m}$.« -/
theorem okno_polmer : (2.0 * 1.14 : ℝ) = 2.28 ∧ |2.0 * 1.14 - (2.3 : ℝ)| < 0.05 := by
  constructor
  · norm_num
  · rw [abs_lt]; norm_num
/-- Primer 2, odgovor: iz pravega mejnega kota in globine 2,0 m: 48,8° in polmer 2,3 m.
trditev: FIZ-SS-3/geometrijska-optika#okno-odgovor
besedilo: »mejni kot je $48{,}8^\circ$; potapljač vidi nebo v krogu s polmerom okoli $2{,}3\,\mathrm{m}$.« -/
theorem okno_odgovor (a : ℝ) (h0 : 0 ≤ a) (h9 : a ≤ 90) (h : Lom 1.33 1.00 a 90) :
    |a - 48.8| < 0.05 ∧ |2.0 * tan (st a) - 2.3| < 0.05 := by
  obtain ⟨e, h1, h2⟩ := mejni_voda h0 h9 h
  have hp := pi_pos
  have hc : 0 < cos (st a) := by
    refine cos_pos_of_mem_Ioo ⟨?_, ?_⟩ <;> unfold st
    · have : 0 ≤ a * π / 180 := by positivity
      linarith
    · nlinarith
  have hq := sin_sq_add_cos_sq (st a)
  rw [e] at hq
  refine ⟨by rw [abs_lt]; constructor <;> linarith, ?_⟩
  have c1 : 0.659 < cos (st a) := by by_contra hh; norm_num at hq; nlinarith
  have c2 : cos (st a) < 0.66 := by by_contra hh; norm_num at hq; nlinarith
  rw [tan_eq_sin_div_cos, e, ← mul_div_assoc, abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ hc,
    div_lt_iff₀ hc]
  constructor <;> norm_num <;> linarith
example : ∃ a : ℝ, |2.0 * tan (st a) - 2.3| < 0.05 := by
  obtain ⟨a, h0, h9, h⟩ := mejni_prica; exact ⟨a, (okno_odgovor a h0 h9 h).2⟩

/-! ## Rešeni primer 3: fotografija -/

/-- Primer 3: iz enačbe leče in povečave.
trditev: FIZ-SS-3/geometrijska-optika#foto-obrazca
besedilo: »$\dfrac{1}{b} = \dfrac{1}{f} - \dfrac{1}{a}$, nato $S = P \cdot \dfrac{b}{a}$« -/
theorem foto_obrazca (f a P b y S : ℝ) (hf : f ≠ 0) (ha : 0 < a) (hP : 0 < P) (hb : 0 < b) (h : Slika f a P b y)
    (hS : S = |y|) : 1 / b = 1 / f - 1 / a ∧ S = P * (b / a) := by
  have e := ((slika_iff _ _ _ _ _ hf ha.ne' hP.ne').1 h).2.1
  exact ⟨by linarith, by rw [← povecava f a P b y S hf ha hP hb h hS]; field_simp⟩
example := foto_obrazca 2 3 1.5 6 (-3) 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num) zgled_risba (by norm_num)
/-- Primer 3: 1/b = 1/0,200 − 1/25 = 4,96 m⁻¹.
trditev: FIZ-SS-3/geometrijska-optika#foto-obratna
besedilo: »$\dfrac{1}{b} = \dfrac{1}{0{,}200\,\mathrm{m}} - \dfrac{1}{25\,\mathrm{m}} = 4{,}96\,\mathrm{m^{-1}}$.« -/
theorem foto_obratna (b y : ℝ) (h : Slika (200 * mm) 25 1.80 b y) :
    1 / b = 1 / 0.200 - 1 / 25 ∧ (1 / 0.200 - 1 / 25 : ℝ) = 4.96 := by
  have e := ((slika_iff _ _ _ _ _ (by norm_num [mm]) (by norm_num) (by norm_num)).1 h).2.1
  refine ⟨?_, by norm_num⟩
  norm_num [mm] at e ⊢; linarith
/-- pomozno -/
theorem foto_b {b y : ℝ} (h : Slika (200 * mm) 25 1.80 b y) : b = 25 / 124 ∧ y = -(1.80 / 124) := by
  obtain ⟨e1, e2⟩ := leca_b (by norm_num [mm]) (by norm_num) (by norm_num) h (by norm_num [mm])
  constructor
  · rw [e1]; norm_num [mm]
  · rw [e2]; norm_num [mm]
/-- pomozno -/
theorem foto_prica : Slika (200 * mm) 25 1.80 (25 / 124) (-(1.80 / 124)) := by constructor <;> norm_num [mm]
example := foto_obratna _ _ foto_prica
/-- Primer 3: b = 0,2016 m (na štiri decimalke) ≈ 202 mm, le malo dlje od gorišča (200 mm).
trditev: FIZ-SS-3/geometrijska-optika#foto-razdalja
besedilo: »$b \approx 0{,}2016\,\mathrm{m} \approx 202\,\mathrm{mm}$. Tipalo je le malo dlje od gorišča« -/
theorem foto_razdalja (b y : ℝ) (h : Slika (200 * mm) 25 1.80 b y) :
    |b - 0.2016| < 0.00005 ∧ |b - 202 * mm| < 0.5 * mm ∧ 200 * mm < b := by
  rw [(foto_b h).1]
  refine ⟨by rw [abs_lt]; norm_num, by rw [abs_lt]; norm_num [mm], by norm_num [mm]⟩
example := foto_razdalja _ _ foto_prica
/-- Primer 3: S = 0,0145 m ≈ 14,5 mm; slika je realna (b > 0), obrnjena (y < 0), 124-krat manjša, krajša od 24 mm.
trditev: FIZ-SS-3/geometrijska-optika#foto-visina
besedilo: »$S = 1{,}80\,\mathrm{m} \cdot \dfrac{0{,}2016\,\mathrm{m}}{25\,\mathrm{m}} \approx 0{,}0145\,\mathrm{m} = 14{,}5\,\mathrm{mm}$. Slika je realna, obrnjena in okoli $124$-krat manjša od tekača, zato se celoten tekač ujame na tipalo, visoko $24\,\mathrm{mm}$.« -/
theorem foto_visina (b y : ℝ) (h : Slika (200 * mm) 25 1.80 b y) :
    |1.80 * (0.2016 / 25) - (0.0145 : ℝ)| < 0.00005 ∧ |(|y|) - 14.5 * mm| < 0.05 * mm ∧ 0 < b ∧ y < 0 ∧ 1.80 = 124 * |y| ∧
      |y| < 24 * mm := by
  obtain ⟨e1, e2⟩ := foto_b h
  have e3 : |y| = 1.80 / 124 := by rw [e2, abs_neg, abs_of_pos (by norm_num)]
  rw [e3, e1, e2]
  refine ⟨by rw [abs_lt]; norm_num, by rw [abs_lt]; norm_num [mm], by norm_num, by norm_num, by norm_num, by norm_num [mm]⟩
example := foto_visina _ _ foto_prica

/-! ## Pogoste napake in povzetek -/

/-- Pogoste napake: pri 80° je ugibanje 60° za 12° (na stopinjo) predaleč; razmerje sinusov je stalno n₂/n₁.
trditev: FIZ-SS-3/geometrijska-optika#napaka-delez
besedilo: »pri $80^\circ$ ugibanje zgreši za $12^\circ$. Stalno je razmerje sinusov, zato vedno računaj z $n_1 \sin\alpha = n_2 \sin\beta$.« -/
theorem napaka_delez (y : ℝ) (h : Lom 1.00 1.33 80 y) :
    |0.75 * 80 - y - 12| < 0.5 ∧ ∀ n₁ n₂ α β, 0 < n₁ → 0 < α → α ≤ 90 → 0 < n₂ → Lom n₁ n₂ α β →
      sin (st α) / sin (st β) = n₂ / n₁ := by
  obtain ⟨c, d⟩ := abs_lt.1 (tabela_80 y h).2
  refine ⟨by rw [abs_lt]; constructor <;> linarith, fun n₁ n₂ α β h1 h0 h9 h2 hL => ?_⟩
  have hs : 0 < sin (st α) := by rw [← s0]; exact sin_raste le_rfl h0 h9
  have e := hL.1
  have hb : sin (st β) ≠ 0 := fun h0 => by rw [h0, mul_zero] at e; exact (mul_pos h1 hs).ne' e
  rw [div_eq_div_iff hb h1.ne']; linarith
example := (napaka_delez _ (lom_prica' 1.00 1.33 80 (by norm_num) (by norm_num) (by norm_num) (by norm_num))).2 1 2 90 30
  (by norm_num) (by norm_num) (by norm_num) (by norm_num) ⟨by rw [s90, s30]; norm_num, by norm_num, by norm_num⟩
/-- Pogoste napake: iz zraka v vodo se žarek lomi k pravokotnici in lomljeni žarek vedno je; popolni odboj zahteva n₂ < n₁.
trditev: FIZ-SS-3/geometrijska-optika#napaka-obe-smeri
besedilo: »Iz zraka v vodo popolnega odboja ni, ker se žarek lomi k pravokotnici in lomljeni žarek vedno obstaja. Popolni odboj je možen samo pri prehodu v snov z manjšim lomnim količnikom.« -/
theorem napaka_obe_smeri (x : ℝ) (h0 : 0 < x) (h9 : x ≤ 90) :
    (∃ y, Lom 1.00 1.33 x y ∧ y < x) ∧ ∀ n₁ n₂, 0 < n₁ → 0 < n₂ → (¬∃ y, Lom n₁ n₂ x y) → n₂ < n₁ := by
  have h := lom_prica' 1.00 1.33 x (by norm_num) (by norm_num) h0.le h9
  exact ⟨⟨_, h, lom_smer h (by norm_num) h0 h9 (by norm_num)⟩, fun n₁ n₂ h1 h2 =>
    (popolni_odboj n₁ n₂ 0 x h1 h2 h0.le h9).2⟩
example := (napaka_obe_smeri 60 (by norm_num) (by norm_num)).2 2 1 (by norm_num) (by norm_num)
  (popolni 2 1 30 60 (by norm_num) (by norm_num) (by norm_num) ⟨by rw [s30, s90]; norm_num, by norm_num, le_rfl⟩
    (by norm_num) (by norm_num)).1
/-- Pogoste napake: dlje od 2f je slika manjša, bližje od f navidezna; torej ne vedno povečana.
trditev: FIZ-SS-3/geometrijska-optika#napaka-poveca
besedilo: »Če je predmet dlje od $2f$, je slika manjša; če je bližje od $f$, je navidezna. Odloča lega predmeta glede na $f$ in $2f$.« -/
theorem napaka_poveca (f a P b y : ℝ) (hf : 0 < f) (ha : 0 < a) (hP : 0 < P) (h : Slika f a P b y) :
    (2 * f < a → |y| < P) ∧ (a < f → b < 0) :=
  ⟨fun h1 => ((leca_lege hf ha hP h).1 h1).2, fun h1 => ((leca_lege hf ha hP h).2.2 h1).1⟩
example := (napaka_poveca 10 30 1 15 (-0.5) (by norm_num) (by norm_num) (by norm_num) zgled_dalec).1 (by norm_num)
/-- Pogoste napake: S/P = a/b velja le pri a = b; slika je večja natanko tedaj, ko je dlje od leče kot predmet.
trditev: FIZ-SS-3/geometrijska-optika#napaka-obrnjena
besedilo: »**Obrnjena povečava.** $\dfrac{S}{P} = \dfrac{a}{b}$ je napačno. Slika je večja, kadar je dlje od leče kot predmet, zato je v števcu $b$.« -/
theorem napaka_obrnjena (f a P b y : ℝ) (hf : f ≠ 0) (ha : 0 < a) (hP : 0 < P) (hb : 0 < b) (h : Slika f a P b y) :
    |y| / P = b / a ∧ (|y| / P = a / b ↔ a = b) ∧ (P < |y| ↔ a < b) := by
  have e : |y| / P = b / a := povecava f a P b y _ hf ha hP hb h rfl
  refine ⟨e, ?_, ?_⟩
  · rw [e, div_eq_div_iff ha.ne' hb.ne', eq_comm]
    exact mul_self_inj_of_nonneg ha.le hb.le
  · rw [← one_lt_div hP, e, one_lt_div ha]
example := napaka_obrnjena 2 3 1.5 6 (-3) (by norm_num) (by norm_num) (by norm_num) (by norm_num) zgled_risba

/-- Povzetek: odbojni kot je enak vpadnemu (kota od pravokotnice).
trditev: FIZ-SS-3/geometrijska-optika#povzetek-odboj
besedilo: »Odbojni zakon: odbojni kot je enak vpadnemu, $\alpha' = \alpha$.« -/
theorem povzetek_odboj (d n : E3) (hn : ‖n‖ = 1) : angle (odbita d n) n = angle (-d) n := odbita_kot d n hn
example := povzetek_odboj (EuclideanSpace.single 0 1 - EuclideanSpace.single 1 1) (EuclideanSpace.single 1 1) (by simp)
/-- Povzetek: lomni zakon iz hitrosti; v gostejšo snov k pravokotnici; lomni kot ni sorazmeren vpadnemu (90° → 30°, a 30° ne
da 10°, za n₂ = 2 n₁).
trditev: FIZ-SS-3/geometrijska-optika#povzetek-lom
besedilo: »Lomni zakon $n_1 \sin\alpha = n_2 \sin\beta$; ob prehodu v optično gostejšo snov (večji $n$) se žarek lomi k pravokotnici. Lomni kot ni sorazmeren vpadnemu.« -/
theorem povzetek_lom (c₀ c₁ c₂ d t α β : ℝ) (h1 : 0 < c₁) (h2 : 0 < c₂) (hd : 0 < d) (e1 : d * sin α = c₁ * t)
    (e2 : d * sin β = c₂ * t) :
    c₀ / c₁ * sin α = c₀ / c₂ * sin β ∧
      (∀ n₁ n₂ x y, 0 < n₁ → n₁ < n₂ → 0 < x → x ≤ 90 → Lom n₁ n₂ x y → y < x) ∧
      ¬∃ k, ∀ x y, 0 ≤ x → x ≤ 90 → Lom 1 2 x y → y = k * x := by
  refine ⟨lomni_zakon c₀ c₁ c₂ d t α β _ _ h1 h2 hd e1 e2 rfl rfl, fun n₁ n₂ x y a b c d h => lom_smer h a c d b, ?_⟩
  rintro ⟨k, hk⟩
  have h9 := hk 90 30 (by norm_num) le_rfl ⟨by rw [s90, s30]; norm_num, by norm_num, by norm_num⟩
  have hL := lom_prica' 1 2 30 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h3 := hk 30 _ (by norm_num) (by norm_num) hL
  have h4 := hL.1
  rw [h3, show k = 1 / 3 by linarith, show (1 / 3 * 30 : ℝ) = 10 by norm_num, s30] at h4
  have := (sin_meja 10 0 0.18 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2
  linarith
example := (povzetek_lom 3 2 1 1 (1 / 2) (π / 2) (π / 6) (by norm_num) (by norm_num) (by norm_num)
  (by rw [sin_pi_div_two]; norm_num) (by rw [sin_pi_div_six])).2.1 1 2 90 30 (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) ⟨by rw [s90, s30]; norm_num, by norm_num, by norm_num⟩
/-- Povzetek: popolni odboj nad mejnim kotom, le pri n₂ < n₁; sin αₘ = n₂/n₁, za vodo in zrak 48,8°.
trditev: FIZ-SS-3/geometrijska-optika#povzetek-popolni
besedilo: »Popolni odboj nastane pri prehodu v snov z manjšim $n$, ko je vpadni kot večji od mejnega: $\sin\alpha_m = \dfrac{n_2}{n_1}$ (voda–zrak $48{,}8^\circ$)« -/
theorem povzetek_popolni (n₁ n₂ a x : ℝ) (h1 : 0 < n₁) (h2 : 0 < n₂) (h0 : 0 ≤ a) (h : Lom n₁ n₂ a 90) (hx : a < x)
    (h9 : x ≤ 90) : (¬∃ y, Lom n₁ n₂ x y) ∧ n₂ < n₁ ∧ sin (st a) = n₂ / n₁ ∧
      ∀ c, 0 ≤ c → c ≤ 90 → Lom 1.33 1.00 c 90 → |c - 48.8| < 0.05 := by
  obtain ⟨p, q⟩ := popolni n₁ n₂ a x h1 h2 h0 h hx h9
  exact ⟨p, q, (mejni_kot n₁ n₂ a h1).1 h, fun c c0 c9 hc => (okno_mejni c c0 c9 hc).2.2⟩
example : ∃ a : ℝ, |a - 48.8| < 0.05 := by
  obtain ⟨a, h0, h9, h⟩ := mejni_prica
  exact ⟨a, (povzetek_popolni 2 1 30 60 (by norm_num) (by norm_num) (by norm_num)
    ⟨by rw [s30, s90]; norm_num, by norm_num, le_rfl⟩ (by norm_num) (by norm_num)).2.2.2 a h0 h9 h⟩
/-- Povzetek: enačba leče in povečava iz značilnih žarkov, trije primeri lege predmeta.
trditev: FIZ-SS-3/geometrijska-optika#povzetek-leca
besedilo: »Enačba leče $\dfrac{1}{f} = \dfrac{1}{a} + \dfrac{1}{b}$, povečava $\dfrac{S}{P} = \dfrac{b}{a}$. Predmet dlje od $2f$: manjša realna slika; med $f$ in $2f$: večja realna; bližje od $f$: navidezna, pokončna« -/
theorem povzetek_leca (f a P b y : ℝ) (hf : 0 < f) (ha : 0 < a) (hP : 0 < P) (h : Slika f a P b y) :
    1 / f = 1 / a + 1 / b ∧ (0 < b → |y| / P = b / a) ∧ (2 * f < a → 0 < b ∧ |y| < P) ∧
      (f < a → a < 2 * f → 0 < b ∧ P < |y|) ∧ (a < f → b < 0 ∧ 0 < y) := by
  obtain ⟨h1, h2, h3⟩ := leca_lege hf ha hP h
  exact ⟨((slika_iff _ _ _ _ _ hf.ne' ha.ne' hP.ne').1 h).2.1, fun hb => povecava f a P b y _ hf.ne' ha hP hb h rfl, h1, h2,
    fun h4 => ⟨(h3 h4).1, (h3 h4).2.1⟩⟩
example := (povzetek_leca 2 3 1.5 6 (-3) (by norm_num) (by norm_num) (by norm_num) zgled_risba).2.1 (by norm_num)

/-! ## Zgodba in korak za korakom -/

/-- Zgodba: pri 0° ni loma: edini lomni kot je 0°.
trditev: FIZ-SS-3/geometrijska-optika#zgodba-nic
besedilo: »pri vpadnem kotu $0^\circ$ ni loma« -/
theorem zgodba_nic (n₁ n₂ y : ℝ) (h2 : 0 < n₂) (h : Lom n₁ n₂ 0 y) : y = 0 := by
  have e := h.1
  rw [s0, mul_zero] at e
  have e1 : sin (st y) = 0 := by rcases mul_eq_zero.1 e.symm with h3 | h3; · linarith
                                 · exact h3
  by_contra hh
  have := sin_raste le_rfl (lt_of_le_of_ne h.2.1 (Ne.symm hh)) h.2.2
  rw [s0] at this; linarith
example := zgodba_nic 1 1 0 (by norm_num) ⟨rfl, le_rfl, by norm_num⟩
/-- Zgodba: iz vode v zrak da 20° lomni kot okoli 27° (odklon od pravokotnice), 40° pa skoraj 59°.
trditev: FIZ-SS-3/geometrijska-optika#zgodba-koti
besedilo: »Žarek v vodi oklepa s pravokotnico $20^\circ$, v zraku pa že okoli $27^\circ$: ob izhodu se odkloni od pravokotnice. Pri $40^\circ$ v vodi gre v zraku že pod skoraj $59^\circ$« -/
theorem zgodba_koti (y z : ℝ) (h : Lom 1.33 1.00 20 y) (h' : Lom 1.33 1.00 40 z) :
    |y - 27| < 0.5 ∧ 20 < y ∧ 58.5 < z ∧ z < 59 := by
  obtain ⟨a, b⟩ := sin_meja 20 0.34202 0.34203 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨a', b'⟩ := sin_meja 40 0.64278 0.64279 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨c, d⟩ := kot_meje 26.5 27.5 h (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (sin_meja 26.5 0 0.4463 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2 (by linarith)
    (sin_meja 27.5 0.4617 1 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1 (by linarith)
  obtain ⟨c', d'⟩ := kot_meje (u := 0.8527) (v := 0.8571) 58.5 59 h' (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (by rw [sin_kompl, show (90 - 58.5 : ℝ) = 31.5 by norm_num]
        exact (cos_meja 31.5 0 0.8527 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2) (by linarith)
    (by rw [sin_kompl, show (90 - 59 : ℝ) = 31 by norm_num]
        exact (cos_meja 31 0.8571 1 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1) (by linarith)
  exact ⟨by rw [abs_lt]; constructor <;> linarith, by linarith, c', d'⟩
example := zgodba_koti _ _
  (lom_prica 1.33 1.00 20 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by
    have := (sin_meja 20 0 0.343 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2; linarith))
  (lom_prica 1.33 1.00 40 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by
    have := (sin_meja 40 0 0.643 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2; linarith))

/-- Korak za korakom: iz enačbe leče 1/b = 1/f − 1/a, povečava b/a (po velikosti |b|/a).
trditev: FIZ-SS-3/geometrijska-optika#korak-obrazca
besedilo: »Vsakič izračunamo $\dfrac{1}{b} = \dfrac{1}{f} - \dfrac{1}{a}$ in povečavo $\dfrac{b}{a}$« -/
theorem korak_obrazca (a P b y : ℝ) (ha : 0 < a) (hP : 0 < P) (h : Slika 10 a P b y) :
    1 / b = 1 / 10 - 1 / a ∧ |y| / P = |b| / a := by
  have e := ((slika_iff _ _ _ _ _ (by norm_num) ha.ne' hP.ne').1 h).2.1
  exact ⟨by linarith, povecava_abs (by norm_num) ha hP h⟩
example := korak_obrazca 30 1 15 (-0.5) (by norm_num) (by norm_num) zgled_dalec
/-- Tabela, f = 10 cm, a = 30 cm: b = 15 cm, povečava 0,5, slika realna in manjša.
trditev: FIZ-SS-3/geometrijska-optika#vrstica-30
besedilo: »| $30\,\mathrm{cm}$ | $15\,\mathrm{cm}$ | $0{,}5$ | realna, manjša |« -/
theorem vrstica_30 (P b y : ℝ) (hP : 0 < P) (h : Slika 10 30 P b y) : b = 15 ∧ |y| / P = 0.5 ∧ 0 < b ∧ |y| < P := by
  have e : b = 15 := by rw [(leca_b (by norm_num) (by norm_num) hP h (by norm_num)).1]; norm_num
  have e2 := povecava_abs (by norm_num) (by norm_num) hP h
  rw [e] at e2; norm_num at e2
  refine ⟨e, by rw [e2]; norm_num, by rw [e]; norm_num, ((leca_lege (by norm_num) (by norm_num) hP h).1 (by norm_num)).2⟩
example := vrstica_30 1 15 (-0.5) (by norm_num) zgled_dalec
/-- Tabela, a = 20 cm: b = 20 cm, povečava 1, slika realna in enako velika.
trditev: FIZ-SS-3/geometrijska-optika#vrstica-20
besedilo: »| $20\,\mathrm{cm}$ | $20\,\mathrm{cm}$ | $1$ | realna, enaka |« -/
theorem vrstica_20 (P b y : ℝ) (hP : 0 < P) (h : Slika 10 20 P b y) : b = 20 ∧ |y| / P = 1 ∧ 0 < b ∧ |y| = P := by
  have e : b = 20 := by rw [(leca_b (by norm_num) (by norm_num) hP h (by norm_num)).1]; norm_num
  have e2 := povecava_abs (by norm_num) (by norm_num) hP h
  rw [e] at e2; norm_num at e2
  exact ⟨e, e2, by rw [e]; norm_num, by rwa [div_eq_one_iff_eq hP.ne'] at e2⟩
/-- pomozno -/
theorem zgled_dvaf : Slika 10 20 1 20 (-1) := by constructor <;> norm_num
/-- pomozno -/
theorem zgled_petnajst : Slika 10 15 1 30 (-2) := by constructor <;> norm_num
example := vrstica_20 1 20 (-1) (by norm_num) zgled_dvaf
/-- Tabela, a = 15 cm: b = 30 cm, povečava 2, slika realna in večja.
trditev: FIZ-SS-3/geometrijska-optika#vrstica-15
besedilo: »| $15\,\mathrm{cm}$ | $30\,\mathrm{cm}$ | $2$ | realna, večja |« -/
theorem vrstica_15 (P b y : ℝ) (hP : 0 < P) (h : Slika 10 15 P b y) : b = 30 ∧ |y| / P = 2 ∧ 0 < b ∧ P < |y| := by
  have e : b = 30 := by rw [(leca_b (by norm_num) (by norm_num) hP h (by norm_num)).1]; norm_num
  have e2 := povecava_abs (by norm_num) (by norm_num) hP h
  rw [e] at e2; norm_num at e2
  exact ⟨e, e2, by rw [e]; norm_num, ((leca_lege (by norm_num) (by norm_num) hP h).2.1 (by norm_num) (by norm_num)).2⟩
example := vrstica_15 1 30 (-2) (by norm_num) zgled_petnajst
/-- Tabela, a = 5 cm: b = −10 cm, povečava 2, slika navidezna (b < 0) in pokončna (y > 0).
trditev: FIZ-SS-3/geometrijska-optika#vrstica-5
besedilo: »| $5\,\mathrm{cm}$ | $-10\,\mathrm{cm}$ | $2$ | navidezna, pokončna |« -/
theorem vrstica_5 (P b y : ℝ) (hP : 0 < P) (h : Slika 10 5 P b y) : b = -10 ∧ |y| / P = 2 ∧ b < 0 ∧ 0 < y := by
  have e : b = -10 := by rw [(leca_b (by norm_num) (by norm_num) hP h (by norm_num)).1]; norm_num
  have e2 := povecava_abs (by norm_num) (by norm_num) hP h
  rw [e] at e2; norm_num at e2
  exact ⟨e, e2, by rw [e]; norm_num, ((leca_lege (by norm_num) (by norm_num) hP h).2.2 (by norm_num)).2.1⟩
example := vrstica_5 1 (-10) 2 (by norm_num) zgled_blizu
/-- Korak 1: 1/b = 1/10 − 1/30 = 2/30, b = 15.
trditev: FIZ-SS-3/geometrijska-optika#korak-30
besedilo: »Pri $a = 30\,\mathrm{cm}$: $\dfrac{1}{b} = \dfrac{1}{10} - \dfrac{1}{30} = \dfrac{2}{30}$, zato $b = 15\,\mathrm{cm}$.« -/
theorem korak_30 (b : ℝ) (h : 1 / 10 = 1 / 30 + 1 / b) : 1 / b = 1 / 10 - 1 / 30 ∧ (1 / 10 - 1 / 30 : ℝ) = 2 / 30 ∧ b = 15 := by
  have e : 1 / b = 1 / 15 := by linarith
  exact ⟨by linarith, by norm_num, by simpa using e⟩
example := korak_30 15 (by norm_num)
/-- Korak 2: pri a = 2f je razdalja slike enaka a in višina enaka P (za vsako zbiralno lečo).
trditev: FIZ-SS-3/geometrijska-optika#korak-20
besedilo: »Pri $a = 20\,\mathrm{cm} = 2f$ sta predmet in slika enako oddaljena in enako velika.« -/
theorem korak_20 (f P b y : ℝ) (hf : 0 < f) (hP : 0 < P) (h : Slika f (2 * f) P b y) : (20 : ℝ) = 2 * 10 ∧ b = 2 * f ∧ |y| = P := by
  obtain ⟨e1, e2⟩ := leca_b hf.ne' (by positivity) hP h (by linarith)
  have e : 2 * f - f = f := by ring
  rw [e] at e1 e2
  refine ⟨by norm_num, by rw [e1]; field_simp, ?_⟩
  rw [e2, show P * f / f = P by field_simp, abs_neg, abs_of_pos hP]
example := korak_20 10 1 20 (-1) (by norm_num) (by norm_num) (by norm_num; exact zgled_dvaf)
/-- Korak 3: 1/b = 1/10 − 1/15 = 1/30, b = 30.
trditev: FIZ-SS-3/geometrijska-optika#korak-15
besedilo: »Pri $a = 15\,\mathrm{cm}$ je $\dfrac{1}{b} = \dfrac{1}{10} - \dfrac{1}{15} = \dfrac{1}{30}$, zato $b = 30\,\mathrm{cm}$.« -/
theorem korak_15 (b : ℝ) (h : 1 / 10 = 1 / 15 + 1 / b) : 1 / b = 1 / 10 - 1 / 15 ∧ (1 / 10 - 1 / 15 : ℝ) = 1 / 30 ∧ b = 30 := by
  have e : 1 / b = 1 / 30 := by linarith
  exact ⟨by linarith, by norm_num, by simpa using e⟩
example := korak_15 30 (by norm_num)
/-- Korak 4: 1/b = 1/10 − 1/5 = −1/10, b = −10 (navidezna slika), |b|/a = 2.
trditev: FIZ-SS-3/geometrijska-optika#korak-5
besedilo: »Pri $a = 5\,\mathrm{cm}$ je $\dfrac{1}{b} = \dfrac{1}{10} - \dfrac{1}{5} = -\dfrac{1}{10}$. Negativen $b$ pomeni navidezno sliko pred lečo; povečavo vzamemo kot $\dfrac{|b|}{a} = 2$.« -/
theorem korak_5 (b : ℝ) (h : 1 / 10 = 1 / 5 + 1 / b) :
    1 / b = 1 / 10 - 1 / 5 ∧ (1 / 10 - 1 / 5 : ℝ) = -(1 / 10) ∧ b < 0 ∧ |b| / 5 = 2 := by
  have e : 1 / b = -(1 / 10) := by linarith
  have e1 : b = -10 := by rw [one_div, inv_eq_iff_eq_inv] at e; rw [e]; norm_num
  refine ⟨by linarith, by norm_num, by rw [e1]; norm_num, by rw [e1]; norm_num⟩
example := korak_5 (-10) (by norm_num)

/-! ## Preveri se -/

/-- Mejni kot za steklo in zrak.
pomozno -/
theorem mejni_steklo {a : ℝ} (h0 : 0 ≤ a) (h9 : a ≤ 90) (h : Lom 1.50 1.00 a 90) :
    sin (st a) = 1.00 / 1.50 ∧ 41.8 < a ∧ a < 41.82 := by
  have e : sin (st a) = 1.00 / 1.50 := by have := h.1; rw [s90] at this; norm_num at this ⊢; linarith
  refine ⟨e, ?_, ?_⟩
  · refine (sin_raste_iff (by norm_num) (by norm_num) h0 h9).1 ?_
    rw [e]
    exact (sin_meja 41.8 0 (1.00 / 1.50) _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2
  · refine (sin_raste_iff h0 h9 (by norm_num) (by norm_num)).1 ?_
    rw [e]
    exact (sin_meja 41.82 (1.00 / 1.50) 1 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1
/-- pomozno -/
theorem steklo_prica : ∃ a, 0 ≤ a ∧ a ≤ 90 ∧ Lom 1.50 1.00 a 90 := by
  have h := lom_prica' 1.00 1.50 90 (by norm_num) (by norm_num) (by norm_num) le_rfl
  exact ⟨_, h.2.1, h.2.2, lom_obrni h (by norm_num) le_rfl⟩
/-- Kviz 2: 48,2° je kot od meje (cos x = 1/1,50, dopolnilni kot mejnega kota).
trditev: FIZ-SS-3/geometrijska-optika#kviz2-od-meje
besedilo: »Ta kot dobiš, če kot meriš od meje namesto od pravokotnice (uporabiš kosinus).« -/
theorem kviz2_od_meje (a : ℝ) (h0 : 0 ≤ a) (h9 : a ≤ 90) (h : Lom 1.50 1.00 a 90) :
    cos (st (90 - a)) = 1.00 / 1.50 ∧ |90 - a - 48.2| < 0.05 := by
  obtain ⟨e, h1, h2⟩ := mejni_steklo h0 h9 h
  exact ⟨by rw [← sin_kompl, e], by rw [abs_lt]; constructor <;> linarith⟩
example : ∃ a : ℝ, |90 - a - 48.2| < 0.05 := by
  obtain ⟨a, h0, h9, h⟩ := steklo_prica; exact ⟨a, (kviz2_od_meje a h0 h9 h).2⟩
/-- Kviz 2: arctan(1/1,50) je 33,7° (na desetinko), mejni kot pa določa sinus.
trditev: FIZ-SS-3/geometrijska-optika#kviz2-arctan
besedilo: »To je $\arctan\dfrac{1}{1{,}50}$. Mejni kot da sinus: $\sin\alpha_m = \dfrac{n_2}{n_1}$.« -/
theorem kviz2_arctan (a : ℝ) (h : Lom 1.50 1.00 a 90) :
    |arctan (1 / 1.50) * 180 / π - 33.7| < 0.05 ∧ sin (st a) = 1.00 / 1.50 := by
  have hp := pi_pos
  refine ⟨?_, (mejni_kot _ _ a (by norm_num)).1 h⟩
  have key : ∀ x : ℝ, 0 ≤ x → x < 90 → arctan (tan (st x)) = st x := fun x h0 h1 => by
    refine arctan_tan ?_ ?_ <;> unfold st
    · have : 0 ≤ x * π / 180 := by positivity
      linarith
    · nlinarith
  obtain ⟨a1, a2⟩ := sin_meja 33.65 0 0.55413 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨b1, b2⟩ := cos_meja 33.65 0.83243 1 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨c1, c2⟩ := sin_meja 33.75 0.55556 1 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨d1, d2⟩ := cos_meja 33.75 0 0.83148 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have l : tan (st 33.65) < 1 / 1.50 := by rw [tan_eq_sin_div_cos, div_lt_iff₀ (by linarith)]; norm_num; linarith
  have u : 1 / 1.50 < tan (st 33.75) := by rw [tan_eq_sin_div_cos, lt_div_iff₀ d1]; norm_num; linarith
  have l' := arctan_strictMono l; have u' := arctan_strictMono u
  rw [key _ (by norm_num) (by norm_num), st] at l' u'
  rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ hp, div_lt_iff₀ hp]
  constructor <;> linarith
example : ∃ a : ℝ, sin (st a) = 1.00 / 1.50 := by
  obtain ⟨a, -, -, h⟩ := steklo_prica; exact ⟨a, (kviz2_arctan a h).2⟩
/-- Kviz 2: popolni odboj je možen le pri n₂ < n₁: iz stekla v zrak (npr. pri 90°) lomljenega žarka ni, iz zraka v steklo
vedno je.
trditev: FIZ-SS-3/geometrijska-optika#kviz2-smer
besedilo: »Ravno obratno: popolni odboj je možen le pri prehodu v snov z manjšim lomnim količnikom, torej iz stekla v zrak.« -/
theorem kviz2_smer : (∀ n₁ n₂ x, 0 < n₁ → 0 < n₂ → 0 ≤ x → x ≤ 90 → (¬∃ y, Lom n₁ n₂ x y) → n₂ < n₁) ∧
    (¬∃ y, Lom 1.50 1.00 90 y) ∧ ∀ x, 0 ≤ x → x ≤ 90 → ∃ y, Lom 1.00 1.50 x y := by
  refine ⟨fun n₁ n₂ x h1 h2 h0 h9 => (popolni_odboj n₁ n₂ 0 x h1 h2 h0 h9).2, ?_, fun x h0 h9 =>
    ⟨_, lom_prica' 1.00 1.50 x (by norm_num) (by norm_num) h0 h9⟩⟩
  rintro ⟨y, hy, -⟩
  rw [s90] at hy; have := sin_le_one (st y); linarith
example := kviz2_smer.2.2 30 (by norm_num) (by norm_num)
/-- Kviz 2: sin αₘ = 0,667 (na tri decimalke), αₘ = 41,8° (na desetinko).
trditev: FIZ-SS-3/geometrijska-optika#kviz2-izid
besedilo: »$\sin\alpha_m = \dfrac{1{,}00}{1{,}50} \approx 0{,}667$, torej $\alpha_m \approx 41{,}8^\circ$.« -/
theorem kviz2_izid (a : ℝ) (h0 : 0 ≤ a) (h9 : a ≤ 90) (h : Lom 1.50 1.00 a 90) :
    sin (st a) = 1.00 / 1.50 ∧ |1.00 / 1.50 - (0.667 : ℝ)| < 0.0005 ∧ |a - 41.8| < 0.05 := by
  obtain ⟨e, h1, h2⟩ := mejni_steklo h0 h9 h
  exact ⟨e, by rw [abs_lt]; norm_num, by rw [abs_lt]; constructor <;> linarith⟩
example : ∃ a : ℝ, |a - 41.8| < 0.05 := by
  obtain ⟨a, h0, h9, h⟩ := steklo_prica; exact ⟨a, (kviz2_izid a h0 h9 h).2.2⟩
/-- Kviz 3: večji n = c₀/c pomeni manjšo hitrost; pri n₂ > n₁ je β < α.
trditev: FIZ-SS-3/geometrijska-optika#kviz3-izid
besedilo: »Večji $n$ pomeni manjšo hitrost svetlobe; iz $n_1 \sin\alpha = n_2 \sin\beta$ sledi pri $n_2 > n_1$ manjši $\beta$.« -/
theorem kviz3_izid (c₀ c₁ c₂ α β : ℝ) (h0 : 0 < c₀) (h1 : 0 < c₁) (h2 : 0 < c₂) (ha : 0 < α) (h9 : α ≤ 90)
    (hn : c₀ / c₁ < c₀ / c₂) (h : Lom (c₀ / c₁) (c₀ / c₂) α β) : c₂ < c₁ ∧ β < α :=
  ⟨(div_lt_div_iff_of_pos_left h0 h1 h2).1 hn, lom_smer h (by positivity) ha h9 hn⟩
example := kviz3_izid 2 2 1 90 30 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  ⟨by rw [s90, s30]; norm_num, by norm_num, by norm_num⟩
/-- Kviz 4: iz enačbe leče izrazimo 1/b.
trditev: FIZ-SS-3/geometrijska-optika#kviz4-korak1
besedilo: »Korak (1) je pravilen: iz enačbe leče izrazimo $\dfrac{1}{b}$.« -/
theorem kviz4_korak1 (f a b : ℝ) : 1 / f = 1 / a + 1 / b ↔ 1 / b = 1 / f - 1 / a := by
  constructor <;> intro h <;> linarith
/-- Kviz 4: odštevanje ulomkov.
trditev: FIZ-SS-3/geometrijska-optika#kviz4-korak2
besedilo: »Odštevanje je pravilno: $\dfrac{3}{30} - \dfrac{2}{30} = \dfrac{1}{30}$.« -/
theorem kviz4_korak2 : (1 / 10 - 1 / 15 : ℝ) = 3 / 30 - 2 / 30 ∧ (3 / 30 - 2 / 30 : ℝ) = 1 / 30 := by norm_num
/-- Kviz 4: 1/b = 1/30 natanko tedaj, ko je b = 30.
trditev: FIZ-SS-3/geometrijska-optika#kviz4-korak3
besedilo: »Iz $\dfrac{1}{b} = \dfrac{1}{30}$ res sledi $b = 30\,\mathrm{cm}$.« -/
theorem kviz4_korak3 (b : ℝ) : 1 / b = 1 / 30 ↔ b = 30 := by simp
/-- Kviz 4: povečava je b/a = 30/15 = 2, slika je dvakrat večja; obrnjeni ulomek da 0,5.
trditev: FIZ-SS-3/geometrijska-optika#kviz4-izid
besedilo: »Povečava je $\dfrac{b}{a} = \dfrac{30}{15} = 2$: slika je dvakrat večja. Ulomek je bil obrnjen.« -/
theorem kviz4_izid (P b y : ℝ) (hP : 0 < P) (h : Slika 10 15 P b y) :
    |y| / P = b / 15 ∧ b / 15 = 30 / 15 ∧ (30 / 15 : ℝ) = 2 ∧ |y| = 2 * P ∧ 15 / b = 0.5 := by
  obtain ⟨e, e2, -, -⟩ := vrstica_15 P b y hP h
  rw [e2, e]
  refine ⟨by norm_num, rfl, by norm_num, by rwa [div_eq_iff hP.ne'] at e2, by norm_num⟩
example := kviz4_izid 1 30 (-2) (by norm_num) zgled_petnajst
/-- Kviz 6: 20,0° dobiš z deljenjem kota 30/1,50; pravi lomni kot (iz sinusa) je manjši od 20°.
trditev: FIZ-SS-3/geometrijska-optika#kviz6-kot
besedilo: »Lomni kot ni sorazmeren vpadnemu: z $n$ deliš sinus kota, ne kota.« -/
theorem kviz6_kot (y : ℝ) (h : Lom 1.00 1.50 30 y) : (30 / 1.50 : ℝ) = 20.0 ∧ sin (st y) = sin (st 30) / 1.50 ∧ y < 20 := by
  have e : sin (st y) = sin (st 30) / 1.50 := by
    rw [(laser_obrazec _ _ _ _ (by norm_num)).1 h.1]; norm_num
  refine ⟨by norm_num, e, (sin_raste_iff h.2.1 h.2.2 (by norm_num) (by norm_num)).1 ?_⟩
  rw [e, s30]
  exact lt_trans (by norm_num) (sin_meja 20 0.34 1 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1
example := kviz6_kot _ (lom_prica' 1.00 1.50 30 (by norm_num) (by norm_num) (by norm_num) (by norm_num))
/-- Kviz 6: z zamenjanima količnikoma dobiš 48,6°; pri prehodu v steklo je β < α.
trditev: FIZ-SS-3/geometrijska-optika#kviz6-zamenjava
besedilo: »Količnika si zamenjal: pri prehodu v steklo se žarek lomi k pravokotnici, zato je $\beta < \alpha$.« -/
theorem kviz6_zamenjava (y z : ℝ) (h : Lom 1.00 1.50 30 y) (h' : Lom 1.50 1.00 30 z) : |z - 48.6| < 0.05 ∧ y < 30 := by
  obtain ⟨c, d⟩ := kot_meje 48.55 48.65 h' (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (sin_meja 48.55 0 0.75 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2 (by rw [s30]; norm_num)
    (sin_meja 48.65 0.75 1 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1 (by rw [s30]; norm_num)
  exact ⟨by rw [abs_lt]; constructor <;> linarith, lom_smer h (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩
example := kviz6_zamenjava _ _ (lom_prica' 1.00 1.50 30 (by norm_num) (by norm_num) (by norm_num) (by norm_num))
  (lom_prica 1.50 1.00 30 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by rw [s30]; norm_num))
/-- Kviz 6: sin β = 0,500/1,50 = 0,333 (na tri decimalke), β = 19,5° (na desetinko).
trditev: FIZ-SS-3/geometrijska-optika#kviz6-izid
besedilo: »$\sin\beta = \dfrac{n_1 \sin\alpha}{n_2} = \dfrac{1{,}00 \cdot 0{,}500}{1{,}50} \approx 0{,}333$, torej $\beta \approx 19{,}5^\circ$.« -/
theorem kviz6_izid (y : ℝ) (h : Lom 1.00 1.50 30 y) :
    sin (st y) = 1.00 * sin (st 30) / 1.50 ∧ 1.00 * sin (st 30) / 1.50 = 1.00 * 0.500 / 1.50 ∧
      |1.00 * 0.500 / 1.50 - (0.333 : ℝ)| < 0.0005 ∧ |y - 19.5| < 0.05 := by
  obtain ⟨c, d⟩ := kot_meje 19.45 19.55 h (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (sin_meja 19.45 0 (1 / 3) _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2 (by rw [s30]; norm_num)
    (sin_meja 19.55 (1 / 3) 1 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1 (by rw [s30]; norm_num)
  exact ⟨(laser_obrazec _ _ _ _ (by norm_num)).1 h.1, by rw [s30]; norm_num, by rw [abs_lt]; norm_num,
    by rw [abs_lt]; constructor <;> linarith⟩
example := kviz6_izid _ (lom_prica' 1.00 1.50 30 (by norm_num) (by norm_num) (by norm_num) (by norm_num))

/-- pomozno -/
theorem dia {b y : ℝ} (h : Slika 10 10.2 4.0 b y) : b = 510 ∧ y = -200 := by
  obtain ⟨e1, e2⟩ := leca_b (by norm_num) (by norm_num) (by norm_num) h (by norm_num)
  constructor
  · rw [e1]; norm_num
  · rw [e2]; norm_num
/-- pomozno -/
theorem dia_prica : Slika 10 10.2 4.0 510 (-200) := by constructor <;> norm_num
/-- Kviz 7: 510 cm je razdalja slike; višina sledi iz S/P = b/a.
trditev: FIZ-SS-3/geometrijska-optika#kviz7-razdalja
besedilo: »To je razdalja slike $b$. Višino slike dobiš iz povečave $\dfrac{S}{P} = \dfrac{b}{a}$.« -/
theorem kviz7_razdalja (b y : ℝ) (h : Slika 10 10.2 4.0 b y) : b = 510 ∧ |y| / 4.0 = b / 10.2 := by
  refine ⟨(dia h).1, ?_⟩
  rw [(dia h).1, (dia h).2]; norm_num
example := kviz7_razdalja _ _ dia_prica
/-- Kviz 7: 0,08 dobiš z obrnjeno povečavo 4,0·10,2/510; prava je b/a.
trditev: FIZ-SS-3/geometrijska-optika#kviz7-obrnjena
besedilo: »Povečavo si obrnil: $\dfrac{S}{P} = \dfrac{b}{a}$, ne $\dfrac{a}{b}$.« -/
theorem kviz7_obrnjena (b y : ℝ) (h : Slika 10 10.2 4.0 b y) :
    4.0 * (10.2 / b) = 0.08 ∧ |y| / 4.0 = b / 10.2 ∧ |y| / 4.0 ≠ 10.2 / b := by
  rw [(dia h).1, (dia h).2]; norm_num
example := kviz7_obrnjena _ _ dia_prica
/-- Kviz 7: 1,98 dobiš z napačnim predznakom 1/b = 1/f + 1/a; predmet je za goriščem, slika realna in daleč.
trditev: FIZ-SS-3/geometrijska-optika#kviz7-predznak
besedilo: »Predznak: $\dfrac{1}{b} = \dfrac{1}{f} - \dfrac{1}{a}$, ne $\dfrac{1}{f} + \dfrac{1}{a}$. Predmet je za goriščem, zato je slika realna in daleč za lečo.« -/
theorem kviz7_predznak (b y c : ℝ) (h : Slika 10 10.2 4.0 b y) (hc : 1 / c = 1 / 10 + 1 / 10.2) :
    |4.0 * (c / 10.2) - 1.98| < 0.005 ∧ 1 / b = 1 / 10 - 1 / 10.2 ∧ (10 : ℝ) < 10.2 ∧ 0 < b ∧ 50 * 10 < b := by
  have e : c = 510 / 101 := by rw [one_div, inv_eq_iff_eq_inv] at hc; rw [hc]; norm_num
  rw [e, (dia h).1]
  refine ⟨by rw [abs_lt]; norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩
example := kviz7_predznak _ _ (510 / 101) dia_prica (by norm_num)
/-- Kviz 7: b = 510 cm, S = 4,0·510/10,2 = 200 cm; splošno b = af/(a − f), S/P = f/(a − f), tu 50.
trditev: FIZ-SS-3/geometrijska-optika#kviz7-izid
besedilo: »$\dfrac{1}{b} = \dfrac{1}{10\,\mathrm{cm}} - \dfrac{1}{10{,}2\,\mathrm{cm}}$, $b = 510\,\mathrm{cm}$. $S = P \dfrac{b}{a} = 4{,}0\,\mathrm{cm} \cdot \dfrac{510}{10{,}2} = 200\,\mathrm{cm}$. Brez vmesnega zaokroževanja: $b = \dfrac{a f}{a - f} = 510\,\mathrm{cm}$, $\dfrac{S}{P} = \dfrac{f}{a - f} = 50$. Predmet je malo dlje od $f$, zato je slika daleč in zelo povečana.« -/
theorem kviz7_izid (f a P b y : ℝ) (hf : 0 < f) (hP : 0 < P) (hq : f < a) (h : Slika f a P b y) :
    1 / b = 1 / f - 1 / a ∧ b = a * f / (a - f) ∧ |y| / P = f / (a - f) ∧
      (f = 10 → a = 10.2 → P = 4.0 → b = 510 ∧ |y| = 4.0 * (510 / 10.2) ∧ |y| = 200 ∧ |y| / P = 50) := by
  have ha : 0 < a := hf.trans hq
  have h0 : 0 < a - f := by linarith
  obtain ⟨e1, e2⟩ := leca_b hf.ne' ha hP h hq.ne'
  have e3 := ((slika_iff _ _ _ _ _ hf.ne' ha.ne' hP.ne').1 h).2.1
  refine ⟨by linarith, e1, ?_, ?_⟩
  · rw [e2, abs_neg, abs_of_pos (by positivity)]; field_simp
  · rintro rfl rfl rfl
    rw [(dia h).1, (dia h).2]; norm_num
example := (kviz7_izid 10 10.2 4.0 510 (-200) (by norm_num) (by norm_num) (by norm_num) dia_prica).2.2.2 rfl rfl rfl

end Evklid.Lekcije.FIZ_SS_3.GeometrijskaOptika
