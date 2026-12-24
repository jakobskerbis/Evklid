/-
vir: content/lessons/FIZ-TEK-SS/geometrijska-optika.md
sha256: e666ddad25d608a4adb205dfb7ef8a6f494177270fa08e1e95689000663b596d
Model: koti so realna števila v stopinjah (`st x` = x·π/180), dolžine v metrih (mm je faktor), pri kvizu o bobnarju in v obrazcu lupe v
enoti lekcije (mm, cm). Lom (`Lom n₁ n₂ x y`): n₁ sin x° = n₂ sin y° in 0 ≤ y ≤ 90; lomljenega žarka ni, kadar takega y ni; mejni kot je
vpadni kot z lomnim kotom 90°. Lomni zakon je izpeljan iz enakih časov valovnih front. Slika tanke leče (`Slika f a P b y`) je presečišče
vzporednega in središčnega žarka iz vrha predmeta; y < 0 pomeni obrnjeno sliko, b < 0 navidezno, velikost slike je S = |y|. Za zrcalo velja
ista konstrukcija, prezrcaljena čez zrcalo (b merimo v smeri odbitih žarkov); gorišče krogelnega zrcala je limita presečišča odbitega žarka
z osjo. Kotna povečava daljnogleda je razmerje tangensov kotov. V Primeru 4 sta namesto tangensov vzeta kota (približek za majhne kote,
kot v lekciji); s tangensom bi bilo ε ≈ 19,8°. Za zaokrožene vrednosti so dokazane meje, ki ustrezajo zapisanim mestom.
Ni v Leanu: meritve kotov kot take (dokazano je, da se z lomnim zakonom ujemajo na zapisano desetinko), vrednosti lomnih količnikov,
risba tretjega žarka, prekrita polovica leče in svetlost slike, delovanje naprav (vlakno, fotoaparat, projektor, lupa, prizma, žaromet),
zgodovina, analogija z godbo, simulacija, odsek o vsakdanjem življenju razen diamanta.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_TEK_SS.GeometrijskaOptika

open Real Filter Topology


/-! ## Osnove (pomožno): meje za sinus in kosinus, slika leče -/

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
/-- Milimeter. -/
noncomputable def mm : ℝ := 1 / 1000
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

/-- pomozno -/
theorem mejni_iff (n₁ n₂ a : ℝ) (h1 : 0 < n₁) : Lom n₁ n₂ a 90 ↔ sin (st a) = n₂ / n₁ := by
  rw [Lom, s90, mul_one, eq_div_iff h1.ne', mul_comm]
  exact ⟨fun h => h.1, fun h => ⟨h, by norm_num, le_rfl⟩⟩
/-- Mejni kot med lo in hi iz mej za sinus.
pomozno -/
theorem mej {n₁ n₂ a : ℝ} (lo hi : ℝ) (h : Lom n₁ n₂ a 90) (h0 : 0 ≤ a) (h9 : a ≤ 90) (hn : 0 < n₁) (l0 : 0 ≤ lo) (k9 : hi ≤ 90)
    (hl : lo ≤ hi) (A : sin (st lo) < n₂ / n₁) (B : n₂ / n₁ < sin (st hi)) : lo < a ∧ a < hi := by
  rw [← (mejni_iff n₁ n₂ a hn).1 h] at A B
  exact ⟨(sin_raste_iff l0 (hl.trans k9) h0 h9).1 A, (sin_raste_iff h0 h9 (l0.trans hl) k9).1 B⟩
/-- Mejni kot, zapisan z arkus sinusom. -/
noncomputable def mk (n₁ n₂ : ℝ) : ℝ := arcsin (n₂ * sin (st 90) / n₁) * 180 / π
/-- pomozno -/
theorem mk_ok {n₁ n₂ : ℝ} (h2 : 0 < n₂) (h : n₂ ≤ n₁) : Lom n₁ n₂ (mk n₁ n₂) 90 ∧ 0 ≤ mk n₁ n₂ ∧ mk n₁ n₂ ≤ 90 := by
  have h := lom_prica' n₂ n₁ 90 h2 h (by norm_num) le_rfl
  exact ⟨lom_obrni h (by norm_num) le_rfl, h.2.1, h.2.2⟩
/-- pomozno -/
theorem popolni (n₁ n₂ a x : ℝ) (h1 : 0 < n₁) (h2 : 0 < n₂) (ha : 0 ≤ a) (h : Lom n₁ n₂ a 90) (hx : a < x) (h9 : x ≤ 90) :
    (¬∃ y, Lom n₁ n₂ x y) ∧ n₂ < n₁ := by
  have e := h.1
  rw [s90, mul_one] at e
  have := sin_raste ha hx h9
  refine ⟨fun ⟨y, hy⟩ => ?_, ?_⟩
  · have h3 := hy.1; have h4 := sin_le_one (st y); nlinarith
  · have h4 := sin_le_one (st x); nlinarith
/-- Lomljenega žarka ni natanko nad mejnim kotom.
pomozno -/
theorem popolni_iff (n₁ n₂ a x : ℝ) (h1 : 0 < n₁) (h2 : 0 < n₂) (ha : 0 ≤ a) (h : Lom n₁ n₂ a 90) (a9 : a ≤ 90) (hx0 : 0 ≤ x)
    (h9 : x ≤ 90) : (¬∃ y, Lom n₁ n₂ x y) ↔ a < x := by
  refine ⟨fun hh => ?_, fun hx => (popolni n₁ n₂ a x h1 h2 ha h hx h9).1⟩
  by_contra hc
  have e := h.1
  rw [s90, mul_one] at e
  refine hh ⟨_, lom_prica n₁ n₂ x h1.le h2 hx0 h9 ?_⟩
  rcases (not_lt.1 hc).lt_or_eq with h3 | h3
  · rw [← e]; exact mul_le_mul_of_nonneg_left (sin_raste hx0 h3 a9).le h1.le
  · rw [h3, e]
/-- Lomni zakon iz enakih časov valovnih front.
pomozno -/
theorem fronte {c₀ c₁ c₂ d t α β : ℝ} (h1 : 0 < c₁) (h2 : 0 < c₂) (hd : 0 < d) (e1 : d * sin α = c₁ * t)
    (e2 : d * sin β = c₂ * t) : c₀ / c₁ * sin α = c₀ / c₂ * sin β := by
  have a : sin α = c₁ * t / d := by rw [← e1]; field_simp
  have b : sin β = c₂ * t / d := by rw [← e2]; field_simp
  rw [a, b]; field_simp
/-- pomozno -/
theorem s20 : 0.34202 < sin (st 20) ∧ sin (st 20) < 0.34203 := sin_meja 20 _ _ _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- pomozno -/
theorem s40 : 0.64278 < sin (st 40) ∧ sin (st 40) < 0.64279 := sin_meja 40 _ _ _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- pomozno -/
theorem povecava {f a P b y : ℝ} (hf : f ≠ 0) (ha : 0 < a) (hP : 0 < P) (hb : 0 < b) (h : Slika f a P b y) : |y| / P = b / a := by
  rw [povecava_abs hf ha hP h, abs_of_pos hb]
/-- Realna slika je obrnjena.
pomozno -/
theorem obrnjena {f a P b y : ℝ} (hf : f ≠ 0) (ha : 0 < a) (hP : 0 < P) (hb : 0 < b) (h : Slika f a P b y) : y < 0 := by
  rw [((slika_iff _ _ _ _ _ hf ha.ne' hP.ne').1 h).2.2]
  have : 0 < P * (b / a) := by positivity
  linarith
/-- pomozno -/
theorem enacba {f a P b y : ℝ} (hf : f ≠ 0) (ha : 0 < a) (hP : 0 < P) (h : Slika f a P b y) : 1 / f = 1 / a + 1 / b ∧ b ≠ 0 :=
  ⟨((slika_iff _ _ _ _ _ hf ha.ne' hP.ne').1 h).2.1, ((slika_iff _ _ _ _ _ hf ha.ne' hP.ne').1 h).1⟩
/-- Zamenjana predmetna in slikovna razdalja.
pomozno -/
theorem zamenjana {f a P b y : ℝ} (hf : f ≠ 0) (ha : 0 < a) (hP : 0 < P) (h : Slika f a P b y) : Slika f b P a (-(P * (a / b))) := by
  obtain ⟨e, hb⟩ := enacba hf ha hP h
  exact (slika_iff _ _ _ _ _ hf hb hP.ne').2 ⟨ha.ne', by rw [e]; ring, rfl⟩
/-- Žarek, vzporeden z osjo, se odbije od krogelnega zrcala (polmer r, središče v izhodišču) v točki pod kotom θ; odbita smer je
zrcaljenje smeri (1, 0) čez normalo (cos θ, sin θ). Presečišče z osjo je za r/(2 cos θ) od središča, v limiti na polovici polmera.
pomozno -/
theorem zrcalo (r : ℝ) : (∀ θ t : ℝ, 0 < θ → θ < π / 2 →
      r * sin θ + t * (0 - 2 * (1 * cos θ + 0 * sin θ) * sin θ) = 0 →
      r * cos θ + t * (1 - 2 * (1 * cos θ + 0 * sin θ) * cos θ) = r / (2 * cos θ)) ∧
    Tendsto (fun θ => r - r / (2 * cos θ)) (𝓝[>] 0) (𝓝 (r / 2)) := by
  refine ⟨fun θ t h0 h1 h => ?_, ?_⟩
  · have hc : 0 < cos θ := cos_pos_of_mem_Ioo ⟨by linarith, h1⟩
    have hs : 0 < sin θ := sin_pos_of_pos_of_lt_pi h0 (by linarith [pi_pos])
    have ht : 2 * t * cos θ = r := by
      have : sin θ * (r - 2 * t * cos θ) = 0 := by linarith
      rcases mul_eq_zero.1 this with h2 | h2
      · exact absurd h2 hs.ne'
      · linarith
    rw [← ht]; field_simp; ring
  · have : ContinuousAt (fun θ => r - r / (2 * cos θ)) 0 := by
      refine continuousAt_const.sub (continuousAt_const.div (by fun_prop) (by simp))
    have h2 := this.tendsto
    simp only [cos_zero] at h2
    rw [show r - r / (2 * 1) = r / 2 by ring] at h2
    exact h2.mono_left nhdsWithin_le_nhds

/-! ## Razlaga 1 in 2: lom in popolni odboj -/

/-- Tabela: pri 30° da lomni zakon v steklu 19,5° (na desetinko), razmerje sinusov zapisanih kotov je 1,50.
trditev: FIZ-TEK-SS/geometrijska-optika#tabela-30
besedilo: »| $30^\circ$ | $19{,}5^\circ$ | $1{,}50$ |« -/
theorem tabela_30 (y : ℝ) (h : Lom 1.00 1.50 30 y) : |y - 19.5| < 0.05 ∧ |sin (st 30) / sin (st 19.5) - 1.50| < 0.005 := by
  obtain ⟨c, d⟩ := kot_meje 19.45 19.55 h (by norm_num) (by norm_num) (by norm_num) (by norm_num) (sin_meja 19.45 0 0.3331 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2 (by rw [s30]; norm_num)
    (sin_meja 19.55 0.3345 1 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1 (by rw [s30]; norm_num)
  obtain ⟨p, q⟩ := sin_meja 19.5 0.3338 0.3339 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨by rw [abs_lt]; constructor <;> linarith, ?_⟩
  rw [s30, abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ (by linarith), div_lt_iff₀ (by linarith)]
  constructor <;> linarith
example := tabela_30 _ (lom_prica' 1.00 1.50 30 (by norm_num) (by norm_num) (by norm_num) (by norm_num))
/-- Tabela: pri 50° je kot v steklu 30,7°.
trditev: FIZ-TEK-SS/geometrijska-optika#tabela-50
besedilo: »| $50^\circ$ | $30{,}7^\circ$ | $1{,}50$ |« -/
theorem tabela_50 (y : ℝ) (h : Lom 1.00 1.50 50 y) : |y - 30.7| < 0.05 ∧ |sin (st 50) / sin (st 30.7) - 1.50| < 0.005 := by
  obtain ⟨a, b⟩ := s50
  obtain ⟨c, d⟩ := kot_meje 30.65 30.75 h (by norm_num) (by norm_num) (by norm_num) (by norm_num) (sin_meja 30.65 0 0.5102 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2 (by linarith)
    (sin_meja 30.75 0.5111 1 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1 (by linarith)
  obtain ⟨p, q⟩ := sin_meja 30.7 0.5105 0.5106 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨by rw [abs_lt]; constructor <;> linarith, ?_⟩
  rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ (by linarith), div_lt_iff₀ (by linarith)]
  constructor <;> linarith
example := tabela_50 _ (lom_prica' 1.00 1.50 50 (by norm_num) (by norm_num) (by norm_num) (by norm_num))
/-- Tabela: pri 80° je kot v steklu 41,0°.
trditev: FIZ-TEK-SS/geometrijska-optika#tabela-80
besedilo: »| $80^\circ$ | $41{,}0^\circ$ | $1{,}50$ |« -/
theorem tabela_80 (y : ℝ) (h : Lom 1.00 1.50 80 y) : |y - 41.0| < 0.05 ∧ |sin (st 80) / sin (st 41.0) - 1.50| < 0.005 := by
  obtain ⟨a, b⟩ := s80
  obtain ⟨c, d⟩ := kot_meje 40.95 41.05 h (by norm_num) (by norm_num) (by norm_num) (by norm_num) (sin_meja 40.95 0 0.6555 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2 (by linarith)
    (sin_meja 41.05 0.6566 1 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1 (by linarith)
  obtain ⟨p, q⟩ := sin_meja 41.0 0.656 0.6561 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨by rw [abs_lt]; constructor <;> linarith, ?_⟩
  rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ (by linarith), div_lt_iff₀ (by linarith)]
  constructor <;> linarith
example := tabela_80 _ (lom_prica' 1.00 1.50 80 (by norm_num) (by norm_num) (by norm_num) (by norm_num))

/-- Razlaga: iz lomnega zakona je razmerje sinusov pri vsakem vpadnem kotu n₂/n₁, lomni kot pa ni k-kratnik vpadnega za noben k.
trditev: FIZ-TEK-SS/geometrijska-optika#razmerje-sinusov
besedilo: »Kota nista sorazmerna, razmerje njunih sinusov pa je stalno.« -/
theorem razmerje_sinusov : (∀ x y, 0 < x → x ≤ 90 → Lom 1.00 1.50 x y → sin (st x) / sin (st y) = 1.50) ∧
    ¬∃ k, ∀ x y, 0 < x → x ≤ 90 → Lom 1.00 1.50 x y → y = k * x := by
  constructor
  · intro x y h0 h9 h
    have hs : 0 < sin (st x) := by rw [← s0]; exact sin_raste le_rfl h0 h9
    have e := h.1
    have hb : sin (st y) ≠ 0 := fun h0 => by rw [h0, mul_zero] at e; linarith
    rw [div_eq_iff hb]; linarith
  · rintro ⟨k, hk⟩
    have L3 := lom_prica' 1.00 1.50 30 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    have L8 := lom_prica' 1.00 1.50 80 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    have a := (abs_lt.1 (tabela_30 _ L3).1).1
    have b := (abs_lt.1 (tabela_80 _ L8).1).2
    rw [hk _ _ (by norm_num) (by norm_num) L3] at a
    rw [hk _ _ (by norm_num) (by norm_num) L8] at b
    linarith
example := razmerje_sinusov.1 90 _ (by norm_num) (by norm_num) (lom_prica' 1.00 1.50 90 (by norm_num) (by norm_num) (by norm_num) (by norm_num))
/-- Razlaga: v istem času t valovna fronta v prvi snovi napreduje za c₁t = d sin α, v drugi za c₂t = d sin β; z n = c₀/c sledi zakon.
trditev: FIZ-TEK-SS/geometrijska-optika#lomni-zakon
besedilo: »Za mejo med poljubnima snovema velja lomni zakon, enačba $n_1 \sin\alpha = n_2 \sin\beta$.« -/
theorem lomni_zakon {c₀ c₁ c₂ d t α β n₁ n₂ : ℝ} (h1 : 0 < c₁) (h2 : 0 < c₂) (hd : 0 < d) (e1 : d * sin α = c₁ * t)
    (e2 : d * sin β = c₂ * t) (hn1 : n₁ = c₀ / c₁) (hn2 : n₂ = c₀ / c₂) : n₁ * sin α = n₂ * sin β := by
  rw [hn1, hn2]; exact fronte h1 h2 hd e1 e2
example := lomni_zakon (c₀ := 3) (c₁ := 2) (c₂ := 1) (d := 1) (t := 1 / 2) (α := π / 2) (β := π / 6) (by norm_num) (by norm_num) (by norm_num)
  (by rw [sin_pi_div_two]; norm_num) (by rw [sin_pi_div_six]) rfl rfl
/-- Premislek: kot v steklu pri vpadu iz zraka ne preseže 41,8° (doseže ga pri 90°); obrnjeni žarek izstopi vzdolž meje, nad tem kotom
smeri v zraku ni.
trditev: FIZ-TEK-SS/geometrijska-optika#premislek-najvecji
besedilo: »Približno $41{,}8^\circ$, ko $\alpha$ gre proti $90^\circ$. Pot svetlobe je obrnljiva, zato žarek iz stekla pod $41{,}8^\circ$ izstopi ravno vzdolž meje. Pod večjim kotom v zraku ni več smeri zanj: ves se odbije nazaj v steklo.« -/
theorem premislek_najvecji (m : ℝ) (h : Lom 1.00 1.50 90 m) : |m - 41.8| < 0.05 ∧ (∀ x y, 0 ≤ x → x ≤ 90 → Lom 1.00 1.50 x y → y ≤ m) ∧
    Lom 1.50 1.00 m 90 ∧ ∀ x, m < x → x ≤ 90 → ¬∃ y, Lom 1.50 1.00 x y := by
  have h' := lom_obrni h (by norm_num) le_rfl
  obtain ⟨c, d⟩ := mej 41.75 41.85 h' h.2.1 h.2.2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) ((sin_meja 41.75 0 0.666 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.trans (by norm_num))
    (lt_trans (by norm_num) (sin_meja 41.85 0.667 1 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1)
  refine ⟨by rw [abs_lt]; constructor <;> linarith, fun x y h0 h9 hy => ?_, h', fun x hx h9 => (popolni _ _ m x (by norm_num) (by norm_num) h.2.1 h' hx h9).1⟩
  by_contra hh
  have a := sin_raste h.2.1 (not_le.1 hh) hy.2.2
  have b := h.1; have c := hy.1; have d := sin_le_one (st x)
  rw [s90] at b; linarith
example := (premislek_najvecji _ (lom_prica' 1.00 1.50 90 (by norm_num) (by norm_num) (by norm_num) le_rfl)).2.1 90 _ (by norm_num) (by norm_num) (lom_prica' 1.00 1.50 90 (by norm_num) (by norm_num) (by norm_num) le_rfl)
example := (premislek_najvecji _ (lom_prica' 1.00 1.50 90 (by norm_num) (by norm_num) (by norm_num) le_rfl)).2.2.2 90 (by
  have := (abs_lt.1 (premislek_najvecji _ (lom_prica' 1.00 1.50 90 (by norm_num) (by norm_num) (by norm_num) le_rfl)).1).2; linarith) (by norm_num)
/-- Tabela nazaj: 20° v steklu da 30,9° v zraku.
trditev: FIZ-TEK-SS/geometrijska-optika#nazaj-20
besedilo: »$20^\circ$ | $30{,}9^\circ$ | lom« -/
theorem nazaj_20 (y : ℝ) (h : Lom 1.50 1.00 20 y) : |y - 30.9| < 0.05 := by
  obtain ⟨a, b⟩ := s20
  obtain ⟨c, d⟩ := kot_meje 30.85 30.95 h (by norm_num) (by norm_num) (by norm_num) (by norm_num) (sin_meja 30.85 0 0.513 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2 (by linarith)
    (sin_meja 30.95 0.5141 1 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1 (by linarith)
  rw [abs_lt]; constructor <;> linarith
example := nazaj_20 _ (lom_prica 1.50 1.00 20 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by linarith [s20.2]))
/-- Tabela nazaj: 40° v steklu da 74,6° v zraku.
trditev: FIZ-TEK-SS/geometrijska-optika#nazaj-40
besedilo: »$40^\circ$ | $74{,}6^\circ$ | lom« -/
theorem nazaj_40 (y : ℝ) (h : Lom 1.50 1.00 40 y) : |y - 74.6| < 0.05 := by
  obtain ⟨a, b⟩ := s40
  obtain ⟨c, d⟩ := kot_meje (u := 0.964) (v := 0.9642) 74.55 74.65 h (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (by rw [sin_kompl, show (90 - 74.55 : ℝ) = 15.45 by norm_num]; exact (cos_meja 15.45 0 0.964 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2) (by linarith)
    (by rw [sin_kompl, show (90 - 74.65 : ℝ) = 15.35 by norm_num]; exact (cos_meja 15.35 0.9642 1 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1) (by linarith)
  rw [abs_lt]; constructor <;> linarith
example := nazaj_40 _ (lom_prica 1.50 1.00 40 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by linarith [s40.2]))
/-- Razlaga: pri 0 < n₂ ≤ n₁ obstaja natanko en vpadni kot z lomnim kotom 90°.
trditev: FIZ-TEK-SS/geometrijska-optika#mejni-kot-obstaja
besedilo: »Kot, pri katerem lomljeni žarek leži na meji, je **mejni kot** $\alpha_m$.« -/
theorem mejni_kot_obstaja {n₁ n₂ : ℝ} (h2 : 0 < n₂) (h : n₂ ≤ n₁) : ∃! a, (0 ≤ a ∧ a ≤ 90) ∧ Lom n₁ n₂ a 90 := by
  obtain ⟨p, q, r⟩ := mk_ok h2 h
  refine ⟨mk n₁ n₂, ⟨⟨q, r⟩, p⟩, fun b ⟨⟨b0, b9⟩, hb⟩ => ?_⟩
  have h1 : 0 < n₁ := h2.trans_le h
  have e : sin (st b) = sin (st (mk n₁ n₂)) := by rw [(mejni_iff _ _ _ h1).1 hb, (mejni_iff _ _ _ h1).1 p]
  rcases lt_trichotomy b (mk n₁ n₂) with hh | hh | hh
  · exact absurd e (sin_raste b0 hh r).ne
  · exact hh
  · exact absurd e (sin_raste q hh b9).ne'
example := mejni_kot_obstaja (n₁ := 1.5) (n₂ := 1) (by norm_num) (by norm_num)
/-- Razlaga in obrazec v rešenem zgledu: lomni kot 90° pomeni sin αₘ = n₂/n₁.
trditev: FIZ-TEK-SS/geometrijska-optika#mejni-kot
besedilo: »$\sin\alpha_m = \frac{n_2}{n_1}$« -/
theorem mejni_kot {n₁ n₂ a : ℝ} (h1 : 0 < n₁) : Lom n₁ n₂ a 90 ↔ sin (st a) = n₂ / n₁ := mejni_iff n₁ n₂ a h1
example := mejni_kot (n₁ := 1.5) (n₂ := 1) (a := 41.8) (by norm_num)
/-- Razlaga: lomljenega žarka ni le pri n₂ < n₁, in tedaj se to res zgodi pri vseh kotih nad mejnim (npr. pri 90°).
trditev: FIZ-TEK-SS/geometrijska-optika#popolni-odboj
besedilo: »Popolni odboj je mogoč samo pri prehodu v snov z **manjšim** lomnim količnikom ($n_2 < n_1$).« -/
theorem popolni_odboj {n₁ n₂ : ℝ} (h1 : 0 < n₁) (h2 : 0 < n₂) : (∃ x, 0 ≤ x ∧ x ≤ 90 ∧ ¬∃ y, Lom n₁ n₂ x y) ↔ n₂ < n₁ := by
  constructor
  · rintro ⟨x, h0, h9, h⟩
    by_contra hh
    exact h ⟨_, lom_prica' n₁ n₂ x h1 (not_lt.1 hh) h0 h9⟩
  · intro h
    refine ⟨90, (by norm_num), le_rfl, fun ⟨y, hy⟩ => ?_⟩
    have a := hy.1; have b := sin_le_one (st y)
    rw [s90] at a; nlinarith
example := popolni_odboj (n₁ := 1.5) (n₂ := 1) (by norm_num) (by norm_num)

/-! ## Razlaga 3: leča -/

/-- Predmet v gorišču: žarka z vrha predmeta imata po leči enako strmino (vzporedna sta), zato slike pri nobenem b ni.
trditev: FIZ-TEK-SS/geometrijska-optika#lega-gorisce
besedilo: »(pri $a = f$ gredo žarki po leči vzporedno in slike ni)« -/
theorem lega_gorisce {f a P : ℝ} (hP : 0 < P) (h : a = f) : -(P / f) = -(P / a) ∧ ¬∃ b y, Slika f a P b y := by
  subst h
  refine ⟨rfl, fun ⟨b, y, h1, h2⟩ => ?_⟩
  linarith
example := lega_gorisce (f := 2) (a := 2) (P := 1) (by norm_num) rfl
/-- Tabela leg: a > 2f.
trditev: FIZ-TEK-SS/geometrijska-optika#lega-dalec
besedilo: »$a > 2f$ | realna, obrnjena, pomanjšana« -/
theorem lega_dalec {f a P b y : ℝ} (hf : 0 < f) (ha : 2 * f < a) (hP : 0 < P) (h : Slika f a P b y) : 0 < b ∧ y < 0 ∧ |y| < P := by
  have a0 : 0 < a := by linarith
  obtain ⟨p, q⟩ := (leca_lege hf a0 hP h).1 ha
  exact ⟨p, obrnjena hf.ne' a0 hP p h, q⟩
example := lega_dalec (by norm_num) (by norm_num) (by norm_num) zgled_dalec
/-- Tabela leg: a = 2f; slika je na razdalji 2f, obrnjena in enako velika.
trditev: FIZ-TEK-SS/geometrijska-optika#lega-dvakrat
besedilo: »$a = 2f$ | realna, obrnjena, enako velika« -/
theorem lega_dvakrat {f P b y : ℝ} (hf : 0 < f) (hP : 0 < P) (h : Slika f (2 * f) P b y) : 0 < b ∧ y = -P ∧ b = 2 * f := by
  obtain ⟨p, q⟩ := leca_b hf.ne' (by positivity) hP h (by linarith)
  have e : 2 * f - f = f := by ring
  rw [e] at p q
  have p' : b = 2 * f := by rw [p]; field_simp
  exact ⟨by rw [p']; positivity, by rw [q]; field_simp, p'⟩
example := lega_dvakrat (f := 1) (P := 1) (b := 2) (y := -1) (by norm_num) (by norm_num) (by constructor <;> norm_num)
/-- Tabela leg: f < a < 2f.
trditev: FIZ-TEK-SS/geometrijska-optika#lega-vmes
besedilo: »$f < a < 2f$ | realna, obrnjena, povečana« -/
theorem lega_vmes {f a P b y : ℝ} (hf : 0 < f) (h1 : f < a) (h2 : a < 2 * f) (hP : 0 < P) (h : Slika f a P b y) :
    0 < b ∧ y < 0 ∧ P < |y| := by
  have a0 : 0 < a := by linarith
  obtain ⟨p, q⟩ := (leca_lege hf a0 hP h).2.1 h1 h2
  exact ⟨p, obrnjena hf.ne' a0 hP p h, q⟩
example := lega_vmes (by norm_num) (by norm_num) (by norm_num) (by norm_num) zgled_risba
/-- Tabela leg: a < f.
trditev: FIZ-TEK-SS/geometrijska-optika#lega-blizu
besedilo: »$a < f$ | navidezna, pokončna, povečana« -/
theorem lega_blizu {f a P b y : ℝ} (ha : 0 < a) (haf : a < f) (hP : 0 < P) (h : Slika f a P b y) : b < 0 ∧ 0 < y ∧ P < y :=
  (leca_lege (ha.trans haf) ha hP h).2.2 haf
example := lega_blizu (by norm_num) (by norm_num) (by norm_num) zgled_blizu
/-- Enačba leče: značilna žarka se sekata na razdalji b natanko tedaj, ko velja enačba (višina slike je −P·b/a).
trditev: FIZ-TEK-SS/geometrijska-optika#enacba-lece
besedilo: »$$\frac{1}{f} = \frac{1}{a} + \frac{1}{b}$$« -/
theorem enacba_lece {f a P b : ℝ} (hf : f ≠ 0) (ha : a ≠ 0) (hP : P ≠ 0) (hb : b ≠ 0) :
    (∃ y, Slika f a P b y) ↔ 1 / f = 1 / a + 1 / b := by
  constructor
  · rintro ⟨y, h⟩; exact ((slika_iff _ _ _ _ _ hf ha hP).1 h).2.1
  · intro h; exact ⟨_, (slika_iff _ _ _ _ _ hf ha hP).2 ⟨hb, h, rfl⟩⟩
example := enacba_lece (f := 2) (a := 3) (P := 1) (b := 6) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- Povečava realne slike, predznak navidezne slike in razpršilna leča: vzporedni žarek za lečo se oddaljuje od osi, njegov podaljšek
pred lečo gre skozi gorišče na x = f < 0.
trditev: FIZ-TEK-SS/geometrijska-optika#povecava-in-predznaki
besedilo: »Povečava je razmerje velikosti slike $S$ in predmeta $P$: $M = \frac{S}{P} = \frac{b}{a}$. Navidezna slika ima $b < 0$. **Razpršilna leča** vzporedne žarke razprši, kot da bi prihajali iz gorišča pred njo, in ima $f < 0$.« -/
theorem povecava_in_predznaki {f a P b y : ℝ} (hf : f ≠ 0) (ha : 0 < a) (hP : 0 < P) (h : Slika f a P b y) :
    (0 < b → |y| / P = b / a) ∧ (0 < f → a < f → b < 0) ∧
      (f < 0 → P - P / f * f = 0 ∧ StrictMono fun x => P - P / f * x) := by
  refine ⟨fun hb => povecava hf ha hP hb h, fun f0 haf => ((leca_lege f0 ha hP h).2.2 haf).1, fun f0 => ⟨by field_simp; ring, ?_⟩⟩
  intro u v huv
  have : P / f < 0 := div_neg_of_pos_of_neg hP f0
  show P - P / f * u < P - P / f * v
  nlinarith
example := (povecava_in_predznaki (by norm_num) (by norm_num) (by norm_num) zgled_risba).1 (by norm_num)
example := (povecava_in_predznaki (by norm_num) (by norm_num) (by norm_num) zgled_blizu).2.1 (by norm_num) (by norm_num)
example := (povecava_in_predznaki (f := -1) (a := 1) (P := 1) (b := -1 / 2) (y := 1 / 2) (by norm_num) (by norm_num) (by norm_num) (by constructor <;> norm_num)).2.2 (by norm_num)
/-- Vbočeno krogelno zrcalo: odbiti vzporedni žarek pri kotu θ seka os na razdalji r/(2 cos θ) od središča, torej r − r/(2 cos θ) od
temena; za žarke blizu osi (θ → 0) je to r/2.
trditev: FIZ-TEK-SS/geometrijska-optika#zrcalo-gorisce
besedilo: »Gorišče je za žarke blizu osi na polovici krivinskega polmera, $f = \frac{r}{2}$« -/
theorem zrcalo_gorisce {r : ℝ} : (∀ θ t : ℝ, 0 < θ → θ < π / 2 →
      r * sin θ + t * (0 - 2 * (1 * cos θ + 0 * sin θ) * sin θ) = 0 →
      r * cos θ + t * (1 - 2 * (1 * cos θ + 0 * sin θ) * cos θ) = r / (2 * cos θ)) ∧
    Tendsto (fun θ => r - r / (2 * cos θ)) (𝓝[>] 0) (𝓝 (r / 2)) := zrcalo r
example := (zrcalo_gorisce (r := (√2))).1 (π / 4) 1 (by positivity) (by linarith [pi_pos])
  (by rw [sin_pi_div_four, cos_pi_div_four]; ring_nf)
/-- Izbočeno zrcalo (f < 0): slika je pri vsaki legi predmeta navidezna, pokončna in pomanjšana.
trditev: FIZ-TEK-SS/geometrijska-optika#zrcalo-izboceno
besedilo: »Izbočeno zrcalo ima $f < 0$ in vedno da pomanjšano navidezno sliko« -/
theorem zrcalo_izboceno {f a P b y : ℝ} (hf : f < 0) (ha : 0 < a) (hP : 0 < P) (h : Slika f a P b y) : b < 0 ∧ 0 < y ∧ |y| < P := by
  obtain ⟨p, q⟩ := slika_lin hf.ne ha.ne' hP.ne' h
  have d : 0 < a - f := by linarith
  have y0 : 0 < y := by
    by_contra hh; push Not at hh
    nlinarith [mul_pos hP (neg_pos.2 hf), mul_nonneg (neg_nonneg.2 hh) d.le]
  have b0 : b < 0 := by
    by_contra hh; push Not at hh
    nlinarith [mul_pos ha (neg_pos.2 hf), mul_nonneg hh d.le]
  refine ⟨b0, y0, ?_⟩
  rw [abs_of_pos y0]
  by_contra hh; push Not at hh
  nlinarith [mul_pos hP ha, mul_nonneg (sub_nonneg.2 hh) d.le]
example := zrcalo_izboceno (f := -1) (a := 1) (P := 1) (b := -1 / 2) (y := 1 / 2) (by norm_num) (by norm_num) (by norm_num) (by constructor <;> norm_num)
/-- Lupa: predmet je tik pod goriščem (a → f). Tangens kota, pod katerim vidimo sliko, je P/a; brez lupe na razdalji 25 cm je P/25. Razmerje
gre proti 25/f.
trditev: FIZ-TEK-SS/geometrijska-optika#lupa-povecava
besedilo: »Povečava je približno $\frac{25\,\mathrm{cm}}{f}$« -/
theorem lupa_povecava {f P : ℝ} (hf : 0 < f) (hP : 0 < P) :
    (∀ a b y, 0 < a → a < f → Slika f a P b y → y / |b| / (P / 25) = 25 / a) ∧ Tendsto (fun a => 25 / a) (𝓝[<] f) (𝓝 (25 / f)) := by
  refine ⟨fun a b y ha haf h => ?_, ?_⟩
  · have b0 := (lupa ha haf hP h).1
    have e := ((slika_iff _ _ _ _ _ hf.ne' ha.ne' hP.ne').1 h).2.2
    rw [abs_of_neg b0, e]
    have := b0.ne
    field_simp
  · exact (tendsto_const_nhds.div tendsto_id hf.ne').mono_left nhdsWithin_le_nhds
example := (lupa_povecava (f := 10) (P := 1) (by norm_num) (by norm_num)).1 5 (-10) 2 (by norm_num) (by norm_num) zgled_blizu
/-- Keplerjev daljnogled: oddaljeni predmet pod kotom ε₀ da v gorišču objektiva sliko višine f_ob·tan ε₀, ki jo skozi okular vidimo pod
kotom ε z isto višino f_ok·tan ε.
trditev: FIZ-TEK-SS/geometrijska-optika#daljnogled
besedilo: »$$M = \frac{f_\mathrm{ob}}{f_\mathrm{ok}}$$« -/
theorem daljnogled {f₁ f₂ u e₀ e : ℝ} (h2 : 0 < f₂) (h0 : tan e₀ ≠ 0) (h : u = f₁ * tan e₀) (h' : u = f₂ * tan e) :
    tan e / tan e₀ = f₁ / f₂ := by
  rw [div_eq_div_iff h0 h2.ne']; linarith
example := daljnogled (f₁ := 1) (f₂ := 1) (e₀ := π / 4) (e := π / 4) (by norm_num) (by rw [tan_pi_div_four]; norm_num) rfl rfl
/-- Obrnljivost: slika je ostra tudi pri zamenjanih razdaljah.
trditev: FIZ-TEK-SS/geometrijska-optika#obrnljivost
besedilo: »če je slika ostra pri razdaljah $a$ in $b$, je ostra tudi, ko ju zamenjaš.« -/
theorem obrnljivost {f a P b y : ℝ} (hf : f ≠ 0) (ha : 0 < a) (hP : 0 < P) (h : Slika f a P b y) : ∃ y', Slika f b P a y' :=
  ⟨_, zamenjana hf ha hP h⟩
example := obrnljivost (by norm_num) (by norm_num) (by norm_num) zgled_risba

/-! ## Rešena zgleda 1 in 2: kabel, fotograf -/

/-- pomozno -/
theorem jedro {a : ℝ} (h0 : 0 ≤ a) (h9 : a ≤ 90) (h : Lom 1.49 1.40 a 90) : 69.95 < a ∧ a < 70.05 :=
  mej 69.95 70.05 h h0 h9 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (by rw [sin_kompl, show (90 - 69.95 : ℝ) = 20.05 by norm_num]; exact (cos_meja 20.05 0 0.9395 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.trans (by norm_num))
    (by rw [sin_kompl, show (90 - 70.05 : ℝ) = 19.95 by norm_num]; exact lt_trans (by norm_num) (cos_meja 19.95 0.9397 1 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1)
/-- Primer 1: mejni kot na meji jedro–plašč.
trditev: FIZ-TEK-SS/geometrijska-optika#kabel-mejni
besedilo: »$\sin\alpha_m = \frac{1{,}40}{1{,}49} \approx 0{,}940$, torej $\alpha_m \approx 70{,}0^\circ$.« -/
theorem kabel_mejni {a : ℝ} (h0 : 0 ≤ a) (h9 : a ≤ 90) (h : Lom 1.49 1.40 a 90) :
    sin (st a) = 1.40 / 1.49 ∧ |1.40 / 1.49 - (0.940 : ℝ)| < 0.0005 ∧ |a - 70.0| < 0.05 := by
  obtain ⟨c, d⟩ := jedro h0 h9 h
  exact ⟨(mejni_iff _ _ _ (by norm_num)).1 h, by rw [abs_lt]; norm_num, by rw [abs_lt]; constructor <;> linarith⟩
example := kabel_mejni (((mk_ok (n₁ := 1.49) (n₂ := 1.40) (by norm_num) (by norm_num)).2.1)) (((mk_ok (n₁ := 1.49) (n₂ := 1.40) (by norm_num) (by norm_num)).2.2))
  (((mk_ok (n₁ := 1.49) (n₂ := 1.40) (by norm_num) (by norm_num)).1))
/-- Primer 1: 75° je nad mejnim kotom, zato lomljenega žarka v plašč ni.
trditev: FIZ-TEK-SS/geometrijska-optika#kabel-odboj
besedilo: »Ker je $75^\circ > 70{,}0^\circ$, se svetloba popolnoma odbije.« -/
theorem kabel_odboj {a : ℝ} (h0 : 0 ≤ a) (h9 : a ≤ 90) (h : Lom 1.49 1.40 a 90) : a < 75 ∧ (75 : ℝ) > 70.0 ∧ ¬∃ y, Lom 1.49 1.40 75 y := by
  have d := (jedro h0 h9 h).2
  exact ⟨by linarith, (by norm_num), (popolni _ _ a 75 (by norm_num) (by norm_num) h0 h (by linarith) (by norm_num)).1⟩
example := kabel_odboj (((mk_ok (n₁ := 1.49) (n₂ := 1.40) (by norm_num) (by norm_num)).2.1)) (((mk_ok (n₁ := 1.49) (n₂ := 1.40) (by norm_num) (by norm_num)).2.2))
  (((mk_ok (n₁ := 1.49) (n₂ := 1.40) (by norm_num) (by norm_num)).1))

/-- Primer 2: iz enačbe leče in povečave.
trditev: FIZ-TEK-SS/geometrijska-optika#foto-obrazca
besedilo: »$\frac{1}{b} = \frac{1}{f} - \frac{1}{a}$, $S = P\,\frac{b}{a}$« -/
theorem foto_obrazca {f a P b y S : ℝ} (hf : f ≠ 0) (ha : 0 < a) (hP : 0 < P) (hb : 0 < b) (h : Slika f a P b y) (hS : S = |y|) :
    1 / b = 1 / f - 1 / a ∧ S = P * (b / a) := by
  exact ⟨by linarith [(enacba hf ha hP h).1], by rw [← povecava hf ha hP hb h, hS]; field_simp⟩
example := foto_obrazca (S := 3) (by norm_num) (by norm_num) (by norm_num) (by norm_num) zgled_risba (by norm_num)
/-- pomozno -/
theorem foto_b {b y : ℝ} (h : Slika (200 * mm) 20 1.8 b y) : b = 20 / 99 ∧ y = -(1.8 / 99) := by
  obtain ⟨e1, e2⟩ := leca_b (by norm_num [mm]) (by norm_num) (by norm_num) h (by norm_num [mm])
  exact ⟨by rw [e1]; norm_num [mm], by rw [e2]; norm_num [mm]⟩
/-- pomozno -/
theorem foto_prica : Slika (200 * mm) 20 1.8 (20 / 99) (-(1.8 / 99)) := by constructor <;> norm_num [mm]
/-- Primer 2: 1/b = 4,95 m⁻¹ (natančno).
trditev: FIZ-TEK-SS/geometrijska-optika#foto-obratna
besedilo: »Iz enačbe leče: $\frac{1}{b} = \frac{1}{0{,}200\,\mathrm{m}} - \frac{1}{20\,\mathrm{m}} = 4{,}95\,\mathrm{m^{-1}}$.« -/
theorem foto_obratna {b y : ℝ} (h : Slika (200 * mm) 20 1.8 b y) : 1 / b = 1 / 0.200 - 1 / 20 ∧ 1 / b = 4.95 := by
  rw [(foto_b h).1]; norm_num
example := foto_obratna foto_prica
/-- Primer 2: b = 0,2020 m = 202,0 mm, zaokroženo na zapisana mesta; za goriščem je manj kot 2,1 mm.
trditev: FIZ-TEK-SS/geometrijska-optika#foto-razdalja
besedilo: »$b \approx 0{,}2020\,\mathrm{m} = 202{,}0\,\mathrm{mm}$. Predmet je daleč, zato je slika tik za goriščem.« -/
theorem foto_razdalja {b y : ℝ} (h : Slika (200 * mm) 20 1.8 b y) : |b - 0.2020| < 0.00005 ∧ (0.2020 : ℝ) = 202.0 * mm ∧
    200 * mm < b ∧ b - 200 * mm < 2.1 * mm := by
  rw [(foto_b h).1]; refine ⟨by rw [abs_lt]; norm_num, ?_, ?_, ?_⟩ <;> norm_num [mm]
example := foto_razdalja foto_prica
/-- Primer 2: velikost slike, 18,2 mm (zaokroženo) iz zaokrožene in iz natančne razdalje.
trditev: FIZ-TEK-SS/geometrijska-optika#foto-velikost
besedilo: »$S = 1{,}8\,\mathrm{m} \cdot \frac{0{,}2020\,\mathrm{m}}{20\,\mathrm{m}} \approx 0{,}0182\,\mathrm{m} = 18{,}2\,\mathrm{mm}$.« -/
theorem foto_velikost {b y : ℝ} (h : Slika (200 * mm) 20 1.8 b y) : |1.8 * (0.2020 / 20) - (0.0182 : ℝ)| < 0.00005 ∧
    |(|y|) - 0.0182| < 0.00005 ∧ (0.0182 : ℝ) = 18.2 * mm := by
  rw [(foto_b h).2, abs_neg, abs_of_pos (by norm_num : (0 : ℝ) < 1.8 / 99)]
  exact ⟨by rw [abs_lt]; norm_num, by rw [abs_lt]; norm_num, by norm_num [mm]⟩
example := foto_velikost foto_prica
/-- Primer 2, odgovor: 202 mm, 18,2 mm, manj od 24 mm.
trditev: FIZ-TEK-SS/geometrijska-optika#foto-odgovor
besedilo: »slika nastane $202\,\mathrm{mm}$ za objektivom, visoka je približno $18{,}2\,\mathrm{mm}$ in zato cela pride na tipalo.« -/
theorem foto_odgovor {b y : ℝ} (h : Slika (200 * mm) 20 1.8 b y) : |b - 202 * mm| < 0.5 * mm ∧ |(|y|) - 18.2 * mm| < 0.05 * mm ∧
    |y| < 24 * mm := by
  rw [(foto_b h).2, abs_neg, abs_of_pos (by norm_num : (0 : ℝ) < 1.8 / 99), (foto_b h).1]
  exact ⟨by rw [abs_lt]; norm_num [mm], by rw [abs_lt]; norm_num [mm], by norm_num [mm]⟩
example := foto_odgovor foto_prica

/-! ## Rešena zgleda 3 in 4: projektor, daljnogled -/

/-- Primer 3: povečava in nato goriščna razdalja.
trditev: FIZ-TEK-SS/geometrijska-optika#projektor-obrazca
besedilo: »$M = \frac{S}{P} = \frac{b}{a}$, nato $\frac{1}{f} = \frac{1}{a} + \frac{1}{b}$« -/
theorem projektor_obrazca {f a P b y S : ℝ} (hf : f ≠ 0) (ha : 0 < a) (hP : 0 < P) (hb : 0 < b) (h : Slika f a P b y) (hS : S = |y|) :
    S / P = b / a ∧ 1 / f = 1 / a + 1 / b := ⟨by rw [hS]; exact povecava hf ha hP hb h, (enacba hf ha hP h).1⟩
example := projektor_obrazca (S := 3) (by norm_num) (by norm_num) (by norm_num) (by norm_num) zgled_risba (by norm_num)
/-- pomozno -/
theorem proj_a {f a y : ℝ} (hf : f ≠ 0) (ha : 0 < a) (h : Slika f a 0.040 6.0 y) (hS : 2.0 = |y|) : 6.0 / a = 50 ∧ a = 0.12 ∧ 1 / f = 8.5 := by
  obtain ⟨p, q⟩ := projektor_obrazca hf ha (by norm_num) (by norm_num) h hS
  have p' : 6.0 / a = 50 := by rw [← p]; norm_num
  have e : a = 0.12 := by rw [div_eq_iff ha.ne'] at p'; linarith
  exact ⟨p', e, by rw [q, e]; norm_num⟩
/-- pomozno -/
theorem proj_prica : Slika (2 / 17) 0.12 0.040 6.0 (-2) := by constructor <;> norm_num
/-- Primer 3: povečava M = b/a = S/P.
trditev: FIZ-TEK-SS/geometrijska-optika#projektor-povecava
besedilo: »Povečava: $M = \frac{2{,}0}{0{,}040} = 50$.« -/
theorem projektor_povecava {f a y : ℝ} (hf : f ≠ 0) (ha : 0 < a) (h : Slika f a 0.040 6.0 y) (hS : 2.0 = |y|) :
    6.0 / a = 2.0 / 0.040 ∧ (2.0 / 0.040 : ℝ) = 50 := ⟨by rw [(proj_a hf ha h hS).1]; norm_num, (by norm_num)⟩
example := projektor_povecava (by norm_num) (by norm_num) proj_prica (by norm_num)
/-- Primer 3: predmetna razdalja a = b/M.
trditev: FIZ-TEK-SS/geometrijska-optika#projektor-razdalja
besedilo: »Predmetna razdalja: $a = \frac{b}{M} = \frac{6{,}0\,\mathrm{m}}{50} = 0{,}12\,\mathrm{m}$.« -/
theorem projektor_razdalja {f a y : ℝ} (hf : f ≠ 0) (ha : 0 < a) (h : Slika f a 0.040 6.0 y) (hS : 2.0 = |y|) :
    a = 6.0 / (|y| / 0.040) ∧ a = 6.0 / 50 ∧ a = 0.12 := by
  obtain ⟨-, e, -⟩ := proj_a hf ha h hS
  exact ⟨by rw [e, ← hS]; norm_num, by rw [e]; norm_num, e⟩
example := projektor_razdalja (by norm_num) (by norm_num) proj_prica (by norm_num)
/-- Primer 3: 1/f = 8,5 m⁻¹ (natančno).
trditev: FIZ-TEK-SS/geometrijska-optika#projektor-lomnost
besedilo: »$\frac{1}{f} = \frac{1}{0{,}12\,\mathrm{m}} + \frac{1}{6{,}0\,\mathrm{m}} = 8{,}5\,\mathrm{m^{-1}}$.« -/
theorem projektor_lomnost {f a y : ℝ} (hf : f ≠ 0) (ha : 0 < a) (h : Slika f a 0.040 6.0 y) (hS : 2.0 = |y|) :
    1 / f = 1 / 0.12 + 1 / 6.0 ∧ 1 / f = 8.5 := by
  obtain ⟨-, -, e⟩ := proj_a hf ha h hS
  exact ⟨by rw [e]; norm_num, e⟩
example := projektor_lomnost (by norm_num) (by norm_num) proj_prica (by norm_num)
/-- Primer 3: f = 1/8,5, na tri decimalke 0,118 m.
trditev: FIZ-TEK-SS/geometrijska-optika#projektor-gorisce
besedilo: »$f = \frac{1}{8{,}5}\,\mathrm{m} \approx 0{,}118\,\mathrm{m}$.« -/
theorem projektor_gorisce {f a y : ℝ} (hf : f ≠ 0) (ha : 0 < a) (h : Slika f a 0.040 6.0 y) (hS : 2.0 = |y|) :
    f = 1 / 8.5 ∧ |f - 0.118| < 0.0005 := by
  obtain ⟨-, -, e⟩ := proj_a hf ha h hS
  have e' : f = 1 / 8.5 := by rw [← e, one_div_one_div]
  exact ⟨e', by rw [e', abs_lt]; norm_num⟩
example := projektor_gorisce (by norm_num) (by norm_num) proj_prica (by norm_num)
/-- Primer 3: pri stalni razdalji a + b = 6,12 m in isti goriščni razdalji sta ostri natanko dve legi: a = 0,12 in a = 6,0.
trditev: FIZ-TEK-SS/geometrijska-optika#projektor-druga-lega
besedilo: »Druga lega: enačba leče ostane izpolnjena, če razdalji $a$ in $b$ zamenjaš, ker je pot svetlobe obrnljiva. Zaslon in platno sta $0{,}12\,\mathrm{m} + 6{,}0\,\mathrm{m} = 6{,}12\,\mathrm{m}$ narazen. Slika je zato ostra tudi, ko je objektiv $6{,}0\,\mathrm{m}$ od zaslona in $0{,}12\,\mathrm{m}$ pred platnom.« -/
theorem projektor_druga_lega {a b : ℝ} (ha : 0 < a) (hb : 0 < b) : (0.12 + 6.0 : ℝ) = 6.12 ∧
    (a + b = 6.12 ∧ 1 / a + 1 / b = 1 / 0.12 + 1 / 6.0 ↔ a = 0.12 ∧ b = 6.0 ∨ a = 6.0 ∧ b = 0.12) := by
  refine ⟨(by norm_num), ⟨fun ⟨s, h⟩ => ?_, ?_⟩⟩
  · have e : b = 6.12 - a := by linarith
    have h2 : (a - 0.12) * (a - 6.0) = 0 := by
      have h3 : a + b = 8.5 * (a * b) := by
        have : 1 / a + 1 / b = 8.5 := by rw [h]; norm_num
        field_simp at this; linarith
      rw [s, e] at h3; nlinarith
    rcases mul_eq_zero.1 h2 with h3 | h3
    · exact Or.inl ⟨by linarith, by linarith⟩
    · exact Or.inr ⟨by linarith, by linarith⟩
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> norm_num
example := projektor_druga_lega (a := 6) (b := 0.12) (by norm_num) (by norm_num)
/-- Primer 3: v drugi legi je slika široka P·(0,12/6,0) = 0,080 cm.
trditev: FIZ-TEK-SS/geometrijska-optika#projektor-druga-sirina
besedilo: »V tej legi je povečava obrnjena, $\frac{0{,}12\,\mathrm{m}}{6{,}0\,\mathrm{m}} = \frac{1}{50}$. Slika je široka $\frac{4{,}0\,\mathrm{cm}}{50} = 0{,}080\,\mathrm{cm}$.« -/
theorem projektor_druga_sirina {f y : ℝ} (hf : f ≠ 0) (h : Slika f 6.0 4.0 0.12 y) : (0.12 / 6.0 : ℝ) = 1 / 50 ∧ |y| = 4.0 / 50 ∧
    (4.0 / 50 : ℝ) = 0.080 := by
  have := povecava hf (by norm_num) (by norm_num) (by norm_num) h
  rw [div_eq_iff (by norm_num)] at this
  exact ⟨(by norm_num), by rw [this]; norm_num, (by norm_num)⟩
example := projektor_druga_sirina (f := 2 / 17) (y := -0.08) (by norm_num) (by constructor <;> norm_num)
/-- Primer 3, odgovor: 11,8 cm, lomnost 8,5, slika v drugi legi 0,80 mm.
trditev: FIZ-TEK-SS/geometrijska-optika#projektor-odgovor
besedilo: »objektiv mora imeti goriščno razdaljo približno $11{,}8\,\mathrm{cm}$ (lomnost $8{,}5$ dioptrije). Druga ostra lega je $12\,\mathrm{cm}$ pred platnom, slika je tam široka le $0{,}80\,\mathrm{mm}$.« -/
theorem projektor_odgovor {f a y y' : ℝ} (hf : f ≠ 0) (ha : 0 < a) (h : Slika f a 0.040 6.0 y) (hS : 2.0 = |y|)
    (h' : Slika f 6.0 0.040 0.12 y') : |f - 0.118| < 0.0005 ∧ 1 / f = 8.5 ∧ |y'| = 0.80 * mm := by
  refine ⟨(projektor_gorisce hf ha h hS).2, (proj_a hf ha h hS).2.2, ?_⟩
  have := povecava hf (by norm_num) (by norm_num) (by norm_num) h'
  rw [div_eq_iff (by norm_num)] at this
  rw [this]; norm_num [mm]
example := projektor_odgovor (y' := -0.0008) (by norm_num) (by norm_num) proj_prica (by norm_num) (by constructor <;> norm_num)
/-- Primer 4: povečava iz skupne višine vmesne slike; vmesna slika je f_ob za objektivom in f_ok pred okularjem. Za majhna kota (tangens
≈ kot) velja ε = M ε₀.
trditev: FIZ-TEK-SS/geometrijska-optika#daljnogled-obrazci
besedilo: »$M = \frac{f_\mathrm{ob}}{f_\mathrm{ok}}$, $\varepsilon = M \varepsilon_0$, $L = f_\mathrm{ob} + f_\mathrm{ok}$« -/
theorem daljnogled_obrazci {f₁ f₂ u e₀ e x L : ℝ} (h2 : 0 < f₂) (h0 : e₀ ≠ 0) (h : u = f₁ * e₀) (h' : u = f₂ * e) (hx : x = f₁)
    (hL : L - x = f₂) : e / e₀ = f₁ / f₂ ∧ e = f₁ / f₂ * e₀ ∧ L = f₁ + f₂ := by
  have : e / e₀ = f₁ / f₂ := by rw [div_eq_div_iff h0 h2.ne']; linarith
  exact ⟨this, by rw [← this]; field_simp, by linarith⟩
example := daljnogled_obrazci (f₁ := 2) (f₂ := 1) (u := 2) (e₀ := 1) (e := 2) (x := 2) (L := 3) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- Primer 4: povečava 30.
trditev: FIZ-TEK-SS/geometrijska-optika#opera-povecava
besedilo: »Kotna povečava: $M = \frac{60\,\mathrm{cm}}{2{,}0\,\mathrm{cm}} = 30$.« -/
theorem opera_povecava {u e₀ e : ℝ} (h0 : e₀ ≠ 0) (h : u = 60 * e₀) (h' : u = 2.0 * e) : e / e₀ = 60 / 2.0 ∧ (60 / 2.0 : ℝ) = 30 :=
  ⟨by rw [div_eq_div_iff h0 (by norm_num)]; linarith, (by norm_num)⟩
example := opera_povecava (u := 60) (e₀ := 1) (e := 30) (by norm_num) (by norm_num) (by norm_num)
/-- Primer 4: 0,012 rad je 0,69° (na dve decimalki).
trditev: FIZ-TEK-SS/geometrijska-optika#opera-kot
besedilo: »Brez daljnogleda vidiš violino pod kotom $\varepsilon_0 = \frac{0{,}60\,\mathrm{m}}{50\,\mathrm{m}} = 0{,}012$ (v radianih), to je približno $0{,}69^\circ$.« -/
theorem opera_kot : (0.60 / 50 : ℝ) = 0.012 ∧ |0.012 * 180 / π - 0.69| < 0.005 := by
  refine ⟨(by norm_num), ?_⟩
  rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ pi_pos, div_lt_iff₀ pi_pos]
  constructor <;> linarith [pi_gt_d4, pi_lt_d4]
/-- Primer 4: ε = 0,36 rad ≈ 20,6° (kota namesto tangensov; s tangensom ≈ 19,8°) in L = 62 cm.
trditev: FIZ-TEK-SS/geometrijska-optika#opera-odgovor
besedilo: »$\varepsilon = 30 \cdot 0{,}012 = 0{,}36$ radiana (približek za majhne kote), kar je približno $20{,}6^\circ$. Cev je dolga $L = 60\,\mathrm{cm} + 2{,}0\,\mathrm{cm} = 62\,\mathrm{cm}$.« -/
theorem opera_odgovor {u e x L : ℝ} (h : u = 60 * 0.012) (h' : u = 2.0 * e) (hx : x = 60) (hL : L - x = 2.0) :
    e = 30 * 0.012 ∧ e = 0.36 ∧ |e * 180 / π - 20.6| < 0.05 ∧ L = 60 + 2.0 ∧ L = 62 := by
  have e1 : e = 0.36 := by linarith
  refine ⟨by linarith, e1, ?_, by linarith, by linarith⟩
  rw [e1, abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ pi_pos, div_lt_iff₀ pi_pos]
  constructor <;> linarith [pi_gt_d4, pi_lt_d4]
example := opera_odgovor (u := 0.72) (e := 0.36) (x := 60) (L := 62) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Pogoste napake in povzetek -/

/-- Pogosta napaka: iz zraka v steklo bi bil sinus mejnega kota 1,50; lomljenega žarka ni natanko pri kotih nad mejnim in le pri n₂ < n₁.
trditev: FIZ-TEK-SS/geometrijska-optika#napaka-zrak-steklo
besedilo: »Iz lomnega zakona bi dobil $\sin\alpha_m > 1$, kar nima rešitve. Popolni odboj nastane le iz snovi z večjim $n$ v snov z manjšim, in to pri kotih, **večjih** od mejnega.« -/
theorem napaka_zrak_steklo {n₁ n₂ x : ℝ} (h1 : 0 < n₁) (h2 : 0 < n₂) (h0 : 0 ≤ x) (h9 : x ≤ 90) :
    ((1.50 : ℝ) / 1.00 > 1 ∧ ¬∃ a, Lom 1.00 1.50 a 90) ∧ ((¬∃ y, Lom n₁ n₂ x y) → n₂ < n₁ ∧ mk n₁ n₂ < x) := by
  refine ⟨⟨(by norm_num), fun ⟨a, h⟩ => ?_⟩, fun h => ?_⟩
  · have := (mejni_iff _ _ _ (by norm_num)).1 h
    have h3 := sin_le_one (st a)
    rw [this] at h3; norm_num at h3
  · have hn := (popolni_odboj h1 h2).1 ⟨x, h0, h9, h⟩
    obtain ⟨p, q, r⟩ := mk_ok h2 hn.le
    exact ⟨hn, (popolni_iff n₁ n₂ _ x h1 h2 q p r h0 h9).1 h⟩
example := (napaka_zrak_steklo (n₁ := 2) (n₂ := 1) (x := 60) (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2
  (popolni 2 1 30 60 (by norm_num) (by norm_num) (by norm_num) ⟨by rw [s30, s90]; norm_num, (by norm_num), le_rfl⟩ (by norm_num) (by norm_num)).1
/-- Pogosta napaka: slike nikoli ni natanko v gorišču, proti njemu gre le, ko gre a čez vse meje; b > f velja natanko pri a > f.
trditev: FIZ-TEK-SS/geometrijska-optika#napaka-gorisce
besedilo: »To velja le za zelo oddaljen predmet. Za bližnji predmet ($a > f$) je $b > f$« -/
theorem napaka_gorisce {f P : ℝ} (hf : 0 < f) (hP : 0 < P) :
    (∀ a b y, 0 < a → Slika f a P b y → b ≠ f ∧ (f < b ↔ f < a) ∧ b * (a - f) = a * f) ∧
      Tendsto (fun a => a * f / (a - f)) atTop (𝓝 f) := by
  refine ⟨fun a b y ha h => ?_, ?_⟩
  · have e := (slika_lin hf.ne' ha.ne' hP.ne' h).1
    have k : (b - f) * (a - f) = f * f := by linarith
    have ff := mul_pos hf hf
    refine ⟨fun hh => ?_, ⟨fun hb => ?_, fun hb => ?_⟩, e⟩
    · rw [hh, sub_self, zero_mul] at k; linarith
    · by_contra hh; nlinarith [mul_nonneg (sub_nonneg.2 hb.le) (sub_nonneg.2 (not_lt.1 hh))]
    · by_contra hh; nlinarith [mul_nonneg (sub_nonneg.2 hb.le) (sub_nonneg.2 (not_lt.1 hh))]
  · have h1 : Tendsto (fun a => f + f * f / (a - f)) atTop (𝓝 (f + 0)) :=
      tendsto_const_nhds.add (tendsto_const_nhds.div_atTop (tendsto_atTop_add_const_right _ (-f) tendsto_id))
    rw [add_zero] at h1
    refine h1.congr' ?_
    filter_upwards [eventually_gt_atTop f] with a ha
    have : a - f ≠ 0 := by linarith
    field_simp; ring
example := (napaka_gorisce (f := 2) (P := 1.5) (by norm_num) (by norm_num)).1 3 6 (-3) (by norm_num) zgled_risba
/-- Pogosta napaka: iz enačbe leče nikoli ne sledi f = a + b (pri a, b > 0 je f manjši od obeh), b = a − f pa v splošnem ne velja.
trditev: FIZ-TEK-SS/geometrijska-optika#napaka-obratne
besedilo: »Iz $\frac{1}{f} = \frac{1}{a} + \frac{1}{b}$ ne sledi $f = a + b$ in tudi ne $b = a - f$.« -/
theorem napaka_obratne : (∀ f a b : ℝ, 0 < f → 0 < a → 0 < b → 1 / f = 1 / a + 1 / b → f < a ∧ f < b ∧ f ≠ a + b) ∧
    ¬∀ f a b : ℝ, 0 < f → 0 < a → 0 < b → 1 / f = 1 / a + 1 / b → b = a - f := by
  constructor
  · intro f a b hf ha hb h
    have h1 : f < a := (one_div_lt_one_div ha hf).1 (by rw [h]; have : 0 < 1 / b := by positivity
                                                        linarith)
    have h2 : f < b := (one_div_lt_one_div hb hf).1 (by rw [h]; have : 0 < 1 / a := by positivity
                                                        linarith)
    exact ⟨h1, h2, by linarith⟩
  · intro h
    have := h 1 2 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    norm_num at this
example := napaka_obratne.1 1 2 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- Povzetek: lomni zakon iz hitrosti; v snovi z večjim n je lomni kot manjši od vpadnega.
trditev: FIZ-TEK-SS/geometrijska-optika#povzetek-lom
besedilo: »Lomni zakon: $n_1\sin\alpha = n_2\sin\beta$; v snovi z večjim $n$ žarek zavije proti pravokotnici.« -/
theorem povzetek_lom {c₀ c₁ c₂ d t α β : ℝ} (h1 : 0 < c₁) (h2 : 0 < c₂) (hd : 0 < d) (e1 : d * sin α = c₁ * t)
    (e2 : d * sin β = c₂ * t) : c₀ / c₁ * sin α = c₀ / c₂ * sin β ∧
      ∀ n₁ n₂ x y, 0 < n₁ → n₁ < n₂ → 0 < x → x ≤ 90 → Lom n₁ n₂ x y → y < x :=
  ⟨fronte h1 h2 hd e1 e2, fun _ _ _ _ a b c d h => lom_smer h a c d b⟩
example := (povzetek_lom (c₀ := 3) (c₁ := 2) (c₂ := 1) (d := 1) (t := 1 / 2) (α := π / 2) (β := π / 6) (by norm_num) (by norm_num) (by norm_num)
  (by rw [sin_pi_div_two]; norm_num) (by rw [sin_pi_div_six])).2 1 2 90 30 (by norm_num) (by norm_num) (by norm_num) (by norm_num) ⟨by rw [s90, s30]; norm_num, (by norm_num), (by norm_num)⟩
/-- Povzetek: popolni odboj natanko pri kotih nad mejnim, samo pri n₂ < n₁.
trditev: FIZ-TEK-SS/geometrijska-optika#povzetek-popolni
besedilo: »Popolni odboj: iz snovi z večjim $n$ v snov z manjšim, pri kotu nad mejnim, $\sin\alpha_m = \frac{n_2}{n_1}$.« -/
theorem povzetek_popolni {n₁ n₂ a x : ℝ} (h1 : 0 < n₁) (h2 : 0 < n₂) (h0 : 0 ≤ a) (h9 : a ≤ 90) (h : Lom n₁ n₂ a 90) (hx0 : 0 ≤ x)
    (hx : x ≤ 90) : ((¬∃ y, Lom n₁ n₂ x y) ↔ a < x) ∧ (a < x → n₂ < n₁) ∧ sin (st a) = n₂ / n₁ :=
  ⟨popolni_iff n₁ n₂ a x h1 h2 h0 h h9 hx0 hx, fun hh => (popolni n₁ n₂ a x h1 h2 h0 h hh hx).2, (mejni_iff _ _ _ h1).1 h⟩
example := (povzetek_popolni (n₁ := 2) (n₂ := 1) (a := 30) (x := 60) (by norm_num) (by norm_num) (by norm_num) (by norm_num) ⟨by rw [s30, s90]; norm_num, (by norm_num), le_rfl⟩ (by norm_num) (by norm_num)).2.1 (by norm_num)
/-- Povzetek: enačba, povečava in gorišče zrcala.
trditev: FIZ-TEK-SS/geometrijska-optika#povzetek-enacba
besedilo: »Enačba leče in zrcala: $\frac{1}{f} = \frac{1}{a} + \frac{1}{b}$; povečava $\frac{S}{P} = \frac{b}{a}$; za zrcalo $f = \frac{r}{2}$.« -/
theorem povzetek_enacba {f a P b y : ℝ} (hf : f ≠ 0) (ha : 0 < a) (hP : 0 < P) (hb : 0 < b) (h : Slika f a P b y) (r : ℝ) :
    1 / f = 1 / a + 1 / b ∧ |y| / P = b / a ∧ Tendsto (fun θ => r - r / (2 * cos θ)) (𝓝[>] 0) (𝓝 (r / 2)) :=
  ⟨(enacba hf ha hP h).1, povecava hf ha hP hb h, (zrcalo r).2⟩
example := povzetek_enacba (by norm_num) (by norm_num) (by norm_num) (by norm_num) zgled_risba 1
/-- Povzetek: tri lege predmeta.
trditev: FIZ-TEK-SS/geometrijska-optika#povzetek-lege
besedilo: »$a > 2f$: pomanjšana realna slika; $f < a < 2f$: povečana realna; $a < f$: navidezna pokončna.« -/
theorem povzetek_lege {f a P b y : ℝ} (hf : 0 < f) (ha : 0 < a) (hP : 0 < P) (h : Slika f a P b y) :
    (2 * f < a → |y| < P ∧ 0 < b) ∧ (f < a ∧ a < 2 * f → P < |y| ∧ 0 < b) ∧ (a < f → b < 0 ∧ 0 < y) := by
  obtain ⟨p, q, r⟩ := leca_lege hf ha hP h
  exact ⟨fun k => (p k).symm, fun k => (q k.1 k.2).symm, fun k => ⟨(r k).1, (r k).2.1⟩⟩
example := (povzetek_lege (by norm_num) (by norm_num) (by norm_num) zgled_dalec).1 (by norm_num)
example := (povzetek_lege (by norm_num) (by norm_num) (by norm_num) zgled_risba).2.1 (by norm_num)
example := (povzetek_lege (by norm_num) (by norm_num) (by norm_num) zgled_blizu).2.2 (by norm_num)
/-- Povzetek: daljnogled; vmesna slika je v goriščih obeh leč.
trditev: FIZ-TEK-SS/geometrijska-optika#povzetek-daljnogled
besedilo: »Keplerjev daljnogled: $M = \frac{f_\mathrm{ob}}{f_\mathrm{ok}}$, dolžina $f_\mathrm{ob} + f_\mathrm{ok}$.« -/
theorem povzetek_daljnogled {f₁ f₂ u e₀ e x L : ℝ} (h2 : 0 < f₂) (h0 : tan e₀ ≠ 0) (h : u = f₁ * tan e₀) (h' : u = f₂ * tan e)
    (hx : x = f₁) (hL : L - x = f₂) : tan e / tan e₀ = f₁ / f₂ ∧ L = f₁ + f₂ := ⟨daljnogled h2 h0 h h', by linarith⟩
example := povzetek_daljnogled (f₁ := 1) (f₂ := 1) (e₀ := π / 4) (e := π / 4) (x := 1) (L := 2) (by norm_num) (by rw [tan_pi_div_four]; norm_num) rfl rfl
  rfl (by norm_num)

/-! ## Vsakdanje življenje in Preveri se -/

/-- pomozno -/
theorem dia {a : ℝ} (h0 : 0 ≤ a) (h9 : a ≤ 90) (h : Lom 2.42 1.00 a 90) : 24.35 < a ∧ a < 24.45 :=
  mej 24.35 24.45 h h0 h9 (by norm_num) (by norm_num) (by norm_num) (by norm_num) ((sin_meja 24.35 0 0.413 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.trans (by norm_num)) (lt_trans (by norm_num) (sin_meja 24.45 0.4135 1 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1)
/-- pomozno -/
theorem steklo {a : ℝ} (h0 : 0 ≤ a) (h9 : a ≤ 90) (h : Lom 1.50 1.00 a 90) : 41.75 < a ∧ a < 41.85 :=
  mej 41.75 41.85 h h0 h9 (by norm_num) (by norm_num) (by norm_num) (by norm_num) ((sin_meja 41.75 0 0.666 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.trans (by norm_num)) (lt_trans (by norm_num) (sin_meja 41.85 0.667 1 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1)
/-- Diamant: mejni kot na meji z zrakom je okoli 24°.
trditev: FIZ-TEK-SS/geometrijska-optika#diamant
besedilo: »diamant ima $n = 2{,}42$ in mejni kot le okoli $24^\circ$.« -/
theorem diamant {a : ℝ} (h0 : 0 ≤ a) (h9 : a ≤ 90) (h : Lom 2.42 1.00 a 90) : |a - 24| < 0.5 := by
  obtain ⟨c, d⟩ := dia h0 h9 h; rw [abs_lt]; constructor <;> linarith
example := diamant (((mk_ok (n₁ := 2.42) (n₂ := 1.00) (by norm_num) (by norm_num)).2.1)) (((mk_ok (n₁ := 2.42) (n₂ := 1.00) (by norm_num) (by norm_num)).2.2)) (((mk_ok (n₁ := 2.42) (n₂ := 1.00) (by norm_num) (by norm_num)).1))
/-- Kviz: pri isti leči je velikost slike odvisna od lege: bližje (še pred goriščem) je slika večja.
trditev: FIZ-TEK-SS/geometrijska-optika#kviz-velikost
besedilo: »velikost slike je odvisna od lege predmeta: $\frac{S}{P} = \frac{b}{a}$.« -/
theorem kviz_velikost {f a a' P b b' y y' : ℝ} (hf : 0 < f) (h1 : f < a') (h2 : a' < a) (hP : 0 < P) (h : Slika f a P b y)
    (h' : Slika f a' P b' y') : |y| / P = b / a ∧ |y'| / P = b' / a' ∧ |y| < |y'| := by
  have a0' : 0 < a' := hf.trans h1
  have a0 : 0 < a := a0'.trans h2
  have q1 : 0 < a' - f := by linarith
  have q2 : 0 < a - f := by linarith
  obtain ⟨e1, e2⟩ := leca_b hf.ne' a0 hP h (by linarith)
  obtain ⟨e3, e4⟩ := leca_b hf.ne' a0' hP h' (by linarith)
  refine ⟨povecava hf.ne' a0 hP (by rw [e1]; positivity) h, povecava hf.ne' a0' hP (by rw [e3]; positivity) h', ?_⟩
  rw [e2, e4, abs_neg, abs_neg, abs_of_pos (by positivity), abs_of_pos (by positivity)]; gcongr
example := kviz_velikost (a' := 15) (b' := 30) (y' := -2) (by norm_num) (by norm_num) (by norm_num) (by norm_num) zgled_dalec (by constructor <;> norm_num)
/-- Kviz: pri a = 3f je b = 1,5f in slika pol manjša, pri a = 1,5f je b = 3f in slika dvakrat večja.
trditev: FIZ-TEK-SS/geometrijska-optika#kviz-legi
besedilo: »Pri A je $a = 3f$, slika je pomanjšana na $b = 1{,}5f$. Pri B je $a = 1{,}5f$, slika je povečana na $b = 3f$. Slika se je oddaljila in povečala.« -/
theorem kviz_legi {f P b y b' y' : ℝ} (hf : 0 < f) (hP : 0 < P) (h : Slika f (3 * f) P b y) (h' : Slika f (1.5 * f) P b' y') :
    (b = 1.5 * f ∧ |y| = P / 2 ∧ |y| < P) ∧ (b' = 3 * f ∧ |y'| = 2 * P ∧ P < |y'|) ∧ b < b' ∧ |y| < |y'| := by
  obtain ⟨e1, e2⟩ := leca_b hf.ne' (by positivity) hP h (by linarith)
  obtain ⟨e3, e4⟩ := leca_b hf.ne' (by positivity) hP h' (by linarith)
  have g1 : b = 1.5 * f := by rw [e1, div_eq_iff (by linarith)]; ring
  have g3 : b' = 3 * f := by rw [e3, div_eq_iff (by linarith)]; ring
  have g2 : |y| = P / 2 := by
    have : y = -(P / 2) := by rw [e2, neg_inj, div_eq_iff (by linarith)]; ring
    rw [this, abs_neg, abs_of_pos (by positivity)]
  have g4 : |y'| = 2 * P := by
    have : y' = -(2 * P) := by rw [e4, neg_inj, div_eq_iff (by linarith)]; ring
    rw [this, abs_neg, abs_of_pos (by positivity)]
  rw [g1, g2, g3, g4]
  refine ⟨⟨rfl, rfl, by linarith⟩, ⟨rfl, rfl, by linarith⟩, by linarith, by linarith⟩
example := kviz_legi (f := 1) (P := 1) (b := 1.5) (y := -1 / 2) (b' := 3) (y' := -2) (by norm_num) (by norm_num) (by constructor <;> norm_num) (by constructor <;> norm_num)
/-- Kviz: na meji z zrakom (n₂ = 1) ima snov z večjim lomnim količnikom manjši mejni kot; štiri vrednosti na desetinko.
trditev: FIZ-TEK-SS/geometrijska-optika#kviz-mejni
besedilo: »Iz $\sin\alpha_m = \frac{1}{n}$ sledi: večji lomni količnik, manjši mejni kot. Mejni koti so po vrsti $24{,}4^\circ$; $34{,}4^\circ$; $41{,}8^\circ$ in $48{,}8^\circ$.« -/
theorem kviz_mejni {d s g v : ℝ} (hd : (0 ≤ d ∧ d ≤ 90) ∧ Lom 2.42 1.00 d 90) (hs : (0 ≤ s ∧ s ≤ 90) ∧ Lom 1.77 1.00 s 90)
    (hg : (0 ≤ g ∧ g ≤ 90) ∧ Lom 1.50 1.00 g 90) (hv : (0 ≤ v ∧ v ≤ 90) ∧ Lom 1.33 1.00 v 90) :
    (∀ n n' a a' : ℝ, 0 < n → n < n' → 0 ≤ a → a ≤ 90 → 0 ≤ a' → a' ≤ 90 → Lom n 1 a 90 → Lom n' 1 a' 90 →
      sin (st a) = 1 / n ∧ a' < a) ∧ |d - 24.4| < 0.05 ∧ |s - 34.4| < 0.05 ∧ |g - 41.8| < 0.05 ∧ |v - 48.8| < 0.05 := by
  obtain ⟨d1, d2⟩ := dia hd.1.1 hd.1.2 hd.2
  obtain ⟨g1, g2⟩ := steklo hg.1.1 hg.1.2 hg.2
  obtain ⟨s1, s2⟩ := mej 34.35 34.45 hs.2 hs.1.1 hs.1.2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) ((sin_meja 34.35 0 0.5645 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.trans (by norm_num))
    (lt_trans (by norm_num) (sin_meja 34.45 0.5655 1 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1)
  obtain ⟨v1, v2⟩ := mej 48.75 48.85 hv.2 hv.1.1 hv.1.2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (sin_meja 48.75 0 (1.00 / 1.33) _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2
    (lt_trans (by norm_num) (sin_meja 48.85 0.7525 1 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1)
  refine ⟨fun n n' a a' hn hnn a0 a9 a0' a9' h h' => ?_, ?_, ?_, ?_, ?_⟩
  · have e := (mejni_iff _ _ _ hn).1 h
    have e' := (mejni_iff _ _ _ (hn.trans hnn)).1 h'
    exact ⟨e, (sin_raste_iff a0' a9' a0 a9).1 (by rw [e, e']; exact one_div_lt_one_div_of_lt hn hnn)⟩
  all_goals rw [abs_lt]; constructor <;> linarith
/-- pomozno -/
theorem mk_ok' {n : ℝ} (h : 1.00 ≤ n) : (0 ≤ mk n 1.00 ∧ mk n 1.00 ≤ 90) ∧ Lom n 1.00 (mk n 1.00) 90 := by
  obtain ⟨p, q, r⟩ := mk_ok (n₁ := n) (n₂ := 1.00) (by norm_num) h
  exact ⟨⟨q, r⟩, p⟩
example := (kviz_mejni (mk_ok' (by norm_num)) (mk_ok' (by norm_num)) (mk_ok' (by norm_num)) (mk_ok' (by norm_num))).1 1 2 90 30 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) ⟨rfl, (by norm_num), (by norm_num)⟩
  ⟨by rw [s30, s90]; norm_num, (by norm_num), le_rfl⟩
/-- pomozno -/
theorem bobnar {b y P : ℝ} (hP : 0 < P) (h : Slika 50 2500 P b y) : 1 / b = 1 / 50 - 1 / 2500 ∧ b = 2500 / 49 := by
  refine ⟨by linarith [(enacba (by norm_num) (by norm_num) hP h).1], ?_⟩
  rw [(leca_b (by norm_num) (by norm_num) hP h (by norm_num)).1]; norm_num
/-- pomozno -/
theorem bobnar_prica : Slika 50 2500 1 (2500 / 49) (-1 / 49) := by constructor <;> norm_num
/-- Kviz: vsota obratnih vrednosti da 49,02 mm, kar ni slikovna razdalja; velja razlika.
trditev: FIZ-TEK-SS/geometrijska-optika#kviz-sestel
besedilo: »Recipročni vrednosti si seštel. Velja $\frac{1}{b} = \frac{1}{f} - \frac{1}{a}$.« -/
theorem kviz_sestel {b y P : ℝ} (hP : 0 < P) (h : Slika 50 2500 P b y) : 1 / b = 1 / 50 - 1 / 2500 ∧
    |1 / (1 / 50 + 1 / 2500) - (49.02 : ℝ)| < 0.005 ∧ b ≠ 1 / (1 / 50 + 1 / 2500) := by
  obtain ⟨p, q⟩ := bobnar hP h
  exact ⟨p, by rw [abs_lt]; norm_num, by rw [q]; norm_num⟩
example := kviz_sestel (by norm_num) bobnar_prica
/-- Kviz: slika je v gorišču le v limiti; pri 2500 mm je dlje od 50 mm, a za manj kot 1,1 mm.
trditev: FIZ-TEK-SS/geometrijska-optika#kviz-gorisce
besedilo: »V gorišču je slika le za zelo oddaljen predmet. Pri $2{,}5\,\mathrm{m}$ je malo dlje.« -/
theorem kviz_gorisce {b y P : ℝ} (hP : 0 < P) (h : Slika 50 2500 P b y) : Tendsto (fun a : ℝ => a * 50 / (a - 50)) atTop (𝓝 50) ∧
    50 < b ∧ b < 51.1 := by
  refine ⟨(napaka_gorisce (f := 50) (P := 1) (by norm_num) (by norm_num)).2, ?_, ?_⟩ <;> rw [(bobnar hP h).2] <;> norm_num
example := kviz_gorisce (by norm_num) bobnar_prica
/-- Kviz: razlika razdalj 2500 − 50 = 2450 ni slikovna razdalja.
trditev: FIZ-TEK-SS/geometrijska-optika#kviz-razlika
besedilo: »Odštel si razdalji, $b = a - f$. Enačba leče povezuje recipročne vrednosti.« -/
theorem kviz_razlika {b y P : ℝ} (hP : 0 < P) (h : Slika 50 2500 P b y) : (2500 - 50 : ℝ) = 2450 ∧ b ≠ 2500 - 50 ∧
    1 / (50 : ℝ) = 1 / 2500 + 1 / b := by
  obtain ⟨p, q⟩ := bobnar hP h
  exact ⟨(by norm_num), by rw [q]; norm_num, by linarith⟩
example := kviz_razlika (by norm_num) bobnar_prica
/-- Kviz: b = 51,02 mm na dve decimalki.
trditev: FIZ-TEK-SS/geometrijska-optika#kviz-bobnar
besedilo: »$\frac{1}{b} = \frac{1}{50\,\mathrm{mm}} - \frac{1}{2500\,\mathrm{mm}}$, zato $b \approx 51{,}02\,\mathrm{mm}$.« -/
theorem kviz_bobnar {b y P : ℝ} (hP : 0 < P) (h : Slika 50 2500 P b y) : 1 / b = 1 / 50 - 1 / 2500 ∧ |b - 51.02| < 0.005 := by
  obtain ⟨p, q⟩ := bobnar hP h
  exact ⟨p, by rw [q, abs_lt]; norm_num⟩
example := kviz_bobnar (by norm_num) bobnar_prica
/-- Kviz, korak 1: popolni odboj zahteva manjši lomni količnik druge snovi; iz stekla (1,50) v zrak (1,00) je mogoč.
trditev: FIZ-TEK-SS/geometrijska-optika#kviz-korak-1
besedilo: »popolni odboj nastane le pri prehodu v snov z manjšim lomnim količnikom, kar zrak je.« -/
theorem kviz_korak_1 {n₁ n₂ : ℝ} (h1 : 0 < n₁) (h2 : 0 < n₂) : ((∃ x, 0 ≤ x ∧ x ≤ 90 ∧ ¬∃ y, Lom n₁ n₂ x y) ↔ n₂ < n₁) ∧
    ∃ x, 0 ≤ x ∧ x ≤ 90 ∧ ¬∃ y, Lom 1.50 1.00 x y := ⟨popolni_odboj h1 h2, (popolni_odboj (by norm_num) (by norm_num)).2 (by norm_num)⟩
example := kviz_korak_1 (n₁ := 1.5) (n₂ := 1) (by norm_num) (by norm_num)
/-- Kviz, korak 2: mejni kot stekla proti zraku; pri manjšem lomnem količniku v števcu je količnik pod 1.
trditev: FIZ-TEK-SS/geometrijska-optika#kviz-korak-2
besedilo: »v števcu je manjši lomni količnik, zato je sinus manjši od 1.« -/
theorem kviz_korak_2 {a : ℝ} (h0 : 0 ≤ a) (h9 : a ≤ 90) (h : Lom 1.50 1.00 a 90) : sin (st a) = 1.00 / 1.50 ∧ |a - 41.8| < 0.05 ∧
    ∀ n₁ n₂ : ℝ, 0 < n₂ → n₂ < n₁ → n₂ / n₁ < 1 := by
  obtain ⟨c, d⟩ := steklo h0 h9 h
  exact ⟨(mejni_iff _ _ _ (by norm_num)).1 h, by rw [abs_lt]; constructor <;> linarith, fun _ _ p q => (div_lt_one (p.trans q)).2 q⟩
example := (kviz_korak_2 (((mk_ok (n₁ := 1.50) (n₂ := 1.00) (by norm_num) (by norm_num)).2.1)) (((mk_ok (n₁ := 1.50) (n₂ := 1.00) (by norm_num) (by norm_num)).2.2)) (((mk_ok (n₁ := 1.50) (n₂ := 1.00) (by norm_num) (by norm_num)).1))).2.2 2 1 (by norm_num) (by norm_num)
/-- Kviz: pri 30° (pod mejnim kotom) se žarek lomi v zrak pod 48,6°.
trditev: FIZ-TEK-SS/geometrijska-optika#kviz-trideset
besedilo: »Popolni odboj nastane pri kotih, **večjih** od mejnega. Pri $30^\circ$ se žarek lomi v zrak pod kotom $48{,}6^\circ$.« -/
theorem kviz_trideset {a : ℝ} (h0 : 0 ≤ a) (h9 : a ≤ 90) (h : Lom 1.50 1.00 a 90) :
    (∀ x, 0 ≤ x → x ≤ 90 → ((¬∃ y, Lom 1.50 1.00 x y) ↔ a < x)) ∧ 30 < a ∧ (∃ y, Lom 1.50 1.00 30 y) ∧
      ∀ y, Lom 1.50 1.00 30 y → |y - 48.6| < 0.05 := by
  refine ⟨fun x x0 x9 => popolni_iff _ _ a x (by norm_num) (by norm_num) h0 h h9 x0 x9, by linarith [(steklo h0 h9 h).1],
    ⟨_, lom_prica 1.50 1.00 30 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by rw [s30]; norm_num)⟩, fun y hy => ?_⟩
  obtain ⟨c, d⟩ := kot_meje 48.55 48.65 hy (by norm_num) (by norm_num) (by norm_num) (by norm_num) (sin_meja 48.55 0 0.7498 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2 (by rw [s30]; norm_num)
    (sin_meja 48.65 0.7502 1 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1 (by rw [s30]; norm_num)
  rw [abs_lt]; constructor <;> linarith
example := (kviz_trideset (((mk_ok (n₁ := 1.50) (n₂ := 1.00) (by norm_num) (by norm_num)).2.1)) (((mk_ok (n₁ := 1.50) (n₂ := 1.00) (by norm_num) (by norm_num)).2.2))
  ((mk_ok (n₁ := 1.50) (n₂ := 1.00) (by norm_num) (by norm_num)).1)).2.2.2 _ (lom_prica 1.50 1.00 30 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by rw [s30]; norm_num))
example := (kviz_trideset (((mk_ok (n₁ := 1.50) (n₂ := 1.00) (by norm_num) (by norm_num)).2.1)) (((mk_ok (n₁ := 1.50) (n₂ := 1.00) (by norm_num) (by norm_num)).2.2))
  ((mk_ok (n₁ := 1.50) (n₂ := 1.00) (by norm_num) (by norm_num)).1)).1 30 (by norm_num) (by norm_num)

end Evklid.Lekcije.FIZ_TEK_SS.GeometrijskaOptika
