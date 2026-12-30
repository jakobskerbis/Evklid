/-
vir: content/lessons/FIZ-SS-1/trenje.md
sha256: 26165a9191e1635223da674bf57e450a1057ab6cfa1d95ffaa270e14dd95ad54
Model: količine so realna števila v osnovnih enotah SI, enota je faktor (N = kg = 1, cm = 1/100 m, km = 1000 m, h = 3600 s),
g₀ = 9,81 m/s² (pri loncu 9,8 m/s², kot piše v lekciji). Kot v stopinjah je `st θ` = θ·π/180. Zakona sta privzeta: največje
lepenje je k_l·F_p, trenje pri drsenju k_tr·F_p, k je odvisen le od para snovi. Klanec z naklonom α, 0 ≤ α < 90°: teža je
vektor (0, −m·g), komponenti sta njeni pravokotni projekciji (`skal`) na smer klanca navzdol (cos α, −sin α) in na smer v podlago
(−sin α, −cos α). Pravokotno na klanec se telo ne pospešuje, zato je F_p enaka pravokotni komponenti. Telo miruje
(`miruje`), če potrebno lepenje m·g·sin α ne presega k_l·F_p, sicer zdrsne. Upor sredstva: pri hitrem gibanju c·v² (c > 0),
drugod poljubna naraščajoča funkcija hitrosti. »≈«, »približno« in »okoli« so meje napake polovice zadnjega zapisanega mesta.
Ni v Leanu: zakona lepenja in trenja, neodvisnost trenja od hitrosti in stične ploskve (poskus s tetrapakom, mikroskopski vrhovi),
vrednosti koeficientov, da je navadno k_tr < k_l, odvisnost upora od oblike in sredstva, končni hitrosti padalca (merjeno),
ustreznost modela za pacienta v postelji, koraki v vprašanju o Maji (napačen račun v besedilu vprašanja), simulacija, risbe,
zgodbe in navodila.
-/
module

public import Mathlib

public section

set_option linter.unusedSimpArgs false
set_option linter.unreachableTactic false
set_option linter.unusedTactic false
set_option linter.unnecessarySeqFocus false

namespace Evklid.Lekcije.FIZ_SS_1.Trenje

open Real

/-- newton -/
noncomputable def N : ℝ := 1
/-- kilogram -/
noncomputable def kg : ℝ := 1
/-- centimeter -/
noncomputable def cm : ℝ := 1 / 100
/-- kilometer -/
noncomputable def km : ℝ := 1000
/-- ura -/
noncomputable def h : ℝ := 3600
/-- težni pospešek 9,81 m/s² -/
noncomputable def g₀ : ℝ := 9.81 * (N / kg)
/-- Kot θ stopinj v radianih. -/
noncomputable def st (θ : ℝ) : ℝ := θ * π / 180

/-- Skalarni produkt v ravnini (vodoravna os, navpična os navzgor). -/
def skal (u v : ℝ × ℝ) : ℝ := u.1 * v.1 + u.2 * v.2
/-- Teža telesa z maso M kot vektor. -/
def teza (M g : ℝ) : ℝ × ℝ := (0, -(M * g))
/-- Enotski vektor vzdolž klanca navzdol. -/
noncomputable def navzdol (α : ℝ) : ℝ × ℝ := (cos α, -sin α)
/-- Enotski vektor pravokotno v klanec. -/
noncomputable def vKlanec (α : ℝ) : ℝ × ℝ := (-sin α, -cos α)
/-- Telo na klancu miruje: potrebno lepenje ne presega največjega. -/
def miruje (k M g α : ℝ) : Prop := skal (teza M g) (navzdol α) ≤ k * skal (teza M g) (vKlanec α)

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

/-- Pomožna trditev: spodnja in zgornja meja za `sin θ°` (`0 ≤ θ ≤ 57`); pogoja na meje preveri `norm_num`.
pomozno -/
theorem sin_meja (θ lo hi : ℝ) (h0 : 0 ≤ θ) (h1 : θ ≤ 57)
    (hlo : lo ≤ ((θ * 3.1415926536 / 180) - (θ * 3.1415926536 / 180) ^ 3 / 6 +
      (θ * 3.1415926536 / 180) ^ 5 / 120 - (θ * 3.1415926536 / 180) ^ 7 / 5040 +
      (θ * 3.1415926536 / 180) ^ 9 / 362880) -
      (θ / 180 * (1 / 10 ^ 10) + (θ * 3.1415926536 / 180) ^ 10 * (11 / 36288000)))
    (hhi : ((θ * 3.1415926536 / 180) - (θ * 3.1415926536 / 180) ^ 3 / 6 +
      (θ * 3.1415926536 / 180) ^ 5 / 120 - (θ * 3.1415926536 / 180) ^ 7 / 5040 +
      (θ * 3.1415926536 / 180) ^ 9 / 362880) +
      (θ / 180 * (1 / 10 ^ 10) + (θ * 3.1415926536 / 180) ^ 10 * (11 / 36288000)) ≤ hi) :
    lo ≤ Real.sin (θ * π / 180) ∧ Real.sin (θ * π / 180) ≤ hi := by
  have h := sin_stopinj θ _ rfl h0 h1
  rw [abs_le] at h
  constructor <;> linarith [h.1, h.2]

/-- Pomožna trditev: spodnja in zgornja meja za `cos θ°` (`0 ≤ θ ≤ 57`); pogoja na meje preveri `norm_num`.
pomozno -/
theorem cos_meja (θ lo hi : ℝ) (h0 : 0 ≤ θ) (h1 : θ ≤ 57)
    (hlo : lo ≤ (1 - (θ * 3.1415926536 / 180) ^ 2 / 2 + (θ * 3.1415926536 / 180) ^ 4 / 24 -
      (θ * 3.1415926536 / 180) ^ 6 / 720 + (θ * 3.1415926536 / 180) ^ 8 / 40320) -
      (θ / 180 * (1 / 10 ^ 10) + (θ * 3.1415926536 / 180) ^ 10 * (11 / 36288000)))
    (hhi : (1 - (θ * 3.1415926536 / 180) ^ 2 / 2 + (θ * 3.1415926536 / 180) ^ 4 / 24 -
      (θ * 3.1415926536 / 180) ^ 6 / 720 + (θ * 3.1415926536 / 180) ^ 8 / 40320) +
      (θ / 180 * (1 / 10 ^ 10) + (θ * 3.1415926536 / 180) ^ 10 * (11 / 36288000)) ≤ hi) :
    lo ≤ Real.cos (θ * π / 180) ∧ Real.cos (θ * π / 180) ≤ hi := by
  have h := cos_stopinj θ _ rfl h0 h1
  rw [abs_le] at h
  constructor <;> linarith [h.1, h.2]


/-- Komponenti teže sta projekciji.
pomozno -/
theorem projekciji (M g α : ℝ) : skal (teza M g) (navzdol α) = M * g * sin α ∧
    skal (teza M g) (vKlanec α) = M * g * cos α := by
  unfold skal teza navzdol vKlanec; constructor <;> ring

/-- Na klancu z naklonom med 0 in π/2 je mirovanje enakovredno pogoju tan α ≤ k; masa se pokrajša.
pomozno -/
theorem miruje_iff (k M g α : ℝ) (hM : 0 < M) (hg : 0 < g) (h₀ : 0 ≤ α) (h₁ : α < π / 2) :
    miruje k M g α ↔ tan α ≤ k := by
  have hc : 0 < cos α := cos_pos_of_mem_Ioo ⟨by linarith, h₁⟩
  unfold miruje
  rw [(projekciji M g α).1, (projekciji M g α).2, tan_eq_sin_div_cos, div_le_iff₀ hc,
    show k * (M * g * cos α) = M * g * (k * cos α) by ring, mul_le_mul_iff_right₀ (mul_pos hM hg)]

/-- Naklon v stopinjah med 0 in 90 leži med 0 in π/2.
pomozno -/
theorem st_meje (θ : ℝ) (h₀ : 0 ≤ θ) (h₁ : θ < 90) : 0 ≤ st θ ∧ st θ < π / 2 := by
  have := pi_pos
  unfold st; constructor
  · positivity
  · nlinarith

/-- Točne vrednosti pri 30°.
pomozno -/
theorem trideset : sin (st 30) = 1 / 2 ∧ cos (st 30) = √3 / 2 ∧ 1.73205 < √3 ∧ √3 < 1.73206 := by
  have e : st 30 = π / 6 := by unfold st; ring
  rw [e]
  refine ⟨sin_pi_div_six, cos_pi_div_six, ?_, ?_⟩
  · rw [lt_sqrt (by norm_num)]; norm_num
  · rw [sqrt_lt' (by norm_num)]; norm_num

/-- Meji za tangens 30°.
pomozno -/
theorem tan30 : 0.5773 < tan (st 30) ∧ tan (st 30) < 0.5774 := by
  obtain ⟨a, b, c, d⟩ := trideset
  rw [tan_eq_sin_div_cos, a, b, lt_div_iff₀ (by linarith), div_lt_iff₀ (by linarith)]
  constructor <;> linarith

/-- Meji za sin 20°.
pomozno -/
theorem s20 : 0.342020 ≤ sin (st 20) ∧ sin (st 20) ≤ 0.342021 :=
  sin_meja 20 _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Meji za cos 20°.
pomozno -/
theorem c20 : 0.939692 ≤ cos (st 20) ∧ cos (st 20) ≤ 0.939693 :=
  cos_meja 20 _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Meji za sin 35°.
pomozno -/
theorem s35 : 0.573576 ≤ sin (st 35) ∧ sin (st 35) ≤ 0.573577 :=
  sin_meja 35 _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Meji za cos 35°.
pomozno -/
theorem c35 : 0.819152 ≤ cos (st 35) ∧ cos (st 35) ≤ 0.819153 :=
  cos_meja 35 _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Meji za sin 25°.
pomozno -/
theorem s25 : 0.422618 ≤ sin (st 25) ∧ sin (st 25) ≤ 0.422619 :=
  sin_meja 25 _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Meji za cos 25°.
pomozno -/
theorem c25 : 0.906307 ≤ cos (st 25) ∧ cos (st 25) ≤ 0.906308 :=
  cos_meja 25 _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Meji za sin 40°.
pomozno -/
theorem s40 : 0.642787 ≤ sin (st 40) ∧ sin (st 40) ≤ 0.642788 :=
  sin_meja 40 _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Meji za cos 40°.
pomozno -/
theorem c40 : 0.766044 ≤ cos (st 40) ∧ cos (st 40) ≤ 0.766045 :=
  cos_meja 40 _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Meji za sin 26.55°.
pomozno -/
theorem s2655 : 0.446978 ≤ sin (st 26.55) ∧ sin (st 26.55) ≤ 0.446979 :=
  sin_meja 26.55 _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Meji za cos 26.55°.
pomozno -/
theorem c2655 : 0.894544 ≤ cos (st 26.55) ∧ cos (st 26.55) ≤ 0.894545 :=
  cos_meja 26.55 _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Meji za sin 26.65°.
pomozno -/
theorem s2665 : 0.448539 ≤ sin (st 26.65) ∧ sin (st 26.65) ≤ 0.448540 :=
  sin_meja 26.65 _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Meji za cos 26.65°.
pomozno -/
theorem c2665 : 0.893763 ≤ cos (st 26.65) ∧ cos (st 26.65) ≤ 0.893764 :=
  cos_meja 26.65 _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Meji za sin 30.95°.
pomozno -/
theorem s3095 : 0.514289 ≤ sin (st 30.95) ∧ sin (st 30.95) ≤ 0.514290 :=
  sin_meja 30.95 _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Meji za cos 30.95°.
pomozno -/
theorem c3095 : 0.857616 ≤ cos (st 30.95) ∧ cos (st 30.95) ≤ 0.857617 :=
  cos_meja 30.95 _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Meji za sin 31.05°.
pomozno -/
theorem s3105 : 0.515785 ≤ sin (st 31.05) ∧ sin (st 31.05) ≤ 0.515786 :=
  sin_meja 31.05 _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Meji za cos 31.05°.
pomozno -/
theorem c3105 : 0.856717 ≤ cos (st 31.05) ∧ cos (st 31.05) ≤ 0.856718 :=
  cos_meja 31.05 _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Meji za sin 34.5°.
pomozno -/
theorem s345 : 0.566406 ≤ sin (st 34.5) ∧ sin (st 34.5) ≤ 0.566407 :=
  sin_meja 34.5 _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Meji za cos 34.5°.
pomozno -/
theorem c345 : 0.824126 ≤ cos (st 34.5) ∧ cos (st 34.5) ≤ 0.824127 :=
  cos_meja 34.5 _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Meji za sin 35.5°.
pomozno -/
theorem s355 : 0.580702 ≤ sin (st 35.5) ∧ sin (st 35.5) ≤ 0.580703 :=
  sin_meja 35.5 _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Meji za cos 35.5°.
pomozno -/
theorem c355 : 0.814115 ≤ cos (st 35.5) ∧ cos (st 35.5) ≤ 0.814116 :=
  cos_meja 35.5 _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Meja za tan 26.55°.
pomozno -/
theorem t2655 : tan (st 26.55) < 0.5 := by
  rw [tan_eq_sin_div_cos, div_lt_iff₀ (by linarith [c2655.1])]
  linarith [c2655.1, c2655.2, s2655.1, s2655.2]

/-- Meja za tan 26.65°.
pomozno -/
theorem t2665 : 0.5 < tan (st 26.65) := by
  rw [tan_eq_sin_div_cos, lt_div_iff₀ (by linarith [c2665.1])]
  linarith [c2665.1, c2665.2, s2665.1, s2665.2]

/-- Meja za tan 30.95°.
pomozno -/
theorem t3095 : tan (st 30.95) < 0.6 := by
  rw [tan_eq_sin_div_cos, div_lt_iff₀ (by linarith [c3095.1])]
  linarith [c3095.1, c3095.2, s3095.1, s3095.2]

/-- Meja za tan 31.05°.
pomozno -/
theorem t3105 : 0.6 < tan (st 31.05) := by
  rw [tan_eq_sin_div_cos, lt_div_iff₀ (by linarith [c3105.1])]
  linarith [c3105.1, c3105.2, s3105.1, s3105.2]

/-- Meja za tan 34.5°.
pomozno -/
theorem t345 : tan (st 34.5) < 0.7 := by
  rw [tan_eq_sin_div_cos, div_lt_iff₀ (by linarith [c345.1])]
  linarith [c345.1, c345.2, s345.1, s345.2]

/-- Meja za tan 35.5°.
pomozno -/
theorem t355 : 0.7 < tan (st 35.5) := by
  rw [tan_eq_sin_div_cos, lt_div_iff₀ (by linarith [c355.1])]
  linarith [c355.1, c355.2, s355.1, s355.2]

/-- Meji za tan 25°.
pomozno -/
theorem t25 : 0.4663 < tan (st 25) ∧ tan (st 25) < 0.4665 := by
  rw [tan_eq_sin_div_cos, lt_div_iff₀ (by linarith [c25.1]), div_lt_iff₀ (by linarith [c25.1])]
  constructor <;> linarith [c25.1, c25.2, s25.1, s25.2]

/-- Meji za tan 40°.
pomozno -/
theorem t40 : 0.8390 < tan (st 40) ∧ tan (st 40) < 0.8392 := by
  rw [tan_eq_sin_div_cos, lt_div_iff₀ (by linarith [c40.1]), div_lt_iff₀ (by linarith [c40.1])]
  constructor <;> linarith [c40.1, c40.2, s40.1, s40.2]


/-- Meji za arkus tangens v stopinjah iz tangensov.
pomozno -/
theorem arktan_meja (θ₁ θ₂ y : ℝ) (h₀ : 0 ≤ θ₁) (h₁ : θ₁ < 90) (h₂ : 0 ≤ θ₂) (h₃ : θ₂ < 90)
    (a : tan (st θ₁) < y) (b : y < tan (st θ₂)) : θ₁ < arctan y * 180 / π ∧ arctan y * 180 / π < θ₂ := by
  have hp := pi_pos
  have k₁ := st_meje θ₁ h₀ h₁
  have k₂ := st_meje θ₂ h₂ h₃
  have a' := arctan_strictMono a
  have b' := arctan_strictMono b
  rw [arctan_tan (by linarith [k₁.1]) k₁.2] at a'
  rw [arctan_tan (by linarith [k₂.1]) k₂.2] at b'
  unfold st at a' b'
  rw [lt_div_iff₀ hp, div_lt_iff₀ hp]
  constructor <;> linarith

/-- Naklon deske z vodoravno kateto d > 0 in višino v > 0: arg (d + v·i) leži med 0 in 90°, tangens je v/d.
pomozno -/
theorem naklon (d v α : ℝ) (hd : 0 < d) (hv : 0 < v) (hα : α = Complex.arg ⟨d, v⟩) :
    0 ≤ α ∧ α < π / 2 ∧ tan α = v / d := by
  refine ⟨by rw [hα]; exact Complex.arg_nonneg_iff.mpr hv.le, ?_, by rw [hα, Complex.tan_arg]⟩
  rw [hα]; exact (Complex.abs_arg_lt_pi_div_two_iff.mpr (Or.inl hd)).trans_le' (le_abs_self _)

/-- Mejni kot je arkus tangens koeficienta.
pomozno -/
theorem mejni_arktan (α k : ℝ) (h₀ : 0 ≤ α) (h₁ : α < π / 2) (h : tan α = k) : α = arctan k := by
  rw [← h, arctan_tan (by linarith) h₁]

/-! ## Razlaga -/

/-- Lonec z maso 1, 2, 3 kg: pritisna sila M·9,8 ter k_l·F_p in k_tr·F_p za k_l = 0,40 in k_tr = 0,30, zaokroženo na desetinke.
trditev: FIZ-SS-1/trenje#tabela-lonec
besedilo: »| $9{,}8$ | $3{,}9$ | $2{,}9$ | | $19{,}6$ | $7{,}8$ | $5{,}9$ | | $29{,}4$ | $11{,}8$ | $8{,}8$ |« -/
theorem tabela_lonec : ∀ v ∈ ([(1, 9.8, 3.9, 2.9), (2, 19.6, 7.8, 5.9), (3, 29.4, 11.8, 8.8)] : List (ℝ × ℝ × ℝ × ℝ)),
    v.1 * 9.8 = v.2.1 ∧ |0.4 * v.2.1 - v.2.2.1| < 0.05 ∧ |0.3 * v.2.1 - v.2.2.2| < 0.05 := by
  intro v hv
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hv
  rcases hv with rfl | rfl | rfl <;> norm_num [abs_lt]

example := tabela_lonec (1, 9.8, 3.9, 2.9) (by simp)

/-- Opažanje: pri dvojni pritisni sili se podvojita obe sili (zakon), razmerja v tabeli so okoli 0,40 in 0,30, za premik je
potrebna v vsaki vrstici večja sila.
trditev: FIZ-SS-1/trenje#opazanje
besedilo: »Ko se pritisna sila podvoji, se podvojita tudi obe sili. Razmerje je stalno: v srednjem stolpcu $\dfrac{3{,}9}{9{,}8} \approx 0{,}40$ v vsaki vrstici, v desnem okoli $0{,}30$. Drugi vzorec: za premik potrebujemo vedno več sile kot za drsenje.« -/
theorem opazanje : (∀ kl kt Fp : ℝ, kl * (2 * Fp) = 2 * (kl * Fp) ∧ kt * (2 * Fp) = 2 * (kt * Fp)) ∧
    ∀ v ∈ ([(9.8, 3.9, 2.9), (19.6, 7.8, 5.9), (29.4, 11.8, 8.8)] : List (ℝ × ℝ × ℝ)),
      |v.2.1 / v.1 - 0.4| < 0.005 ∧ |v.2.2 / v.1 - 0.3| < 0.005 ∧ v.2.2 < v.2.1 := by
  refine ⟨fun kl kt Fp => ⟨by ring, by ring⟩, ?_⟩
  intro v hv
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hv
  rcases hv with rfl | rfl | rfl <;> norm_num [abs_lt]

example := opazanje.2 (9.8, 3.9, 2.9) (by simp)

/-- Graf za lonec z maso 2 kg: meja lepenja in trenje med drsenjem; do meje je sila pulta (ravnovesje) enaka vlečni sili.
trditev: FIZ-SS-1/trenje#graf-lonec
besedilo: »Na sliki je lonec z maso $2\,\mathrm{kg}$: do $7{,}84\,\mathrm{N}$ (v tabeli zaokroženo na $7{,}8\,\mathrm{N}$) je vodoravna sila pulta enaka tvoji, nato pade na $5{,}88\,\mathrm{N}$ (v tabeli $5{,}9\,\mathrm{N}$) in ostane tam« -/
theorem graf_lonec (F Fl : ℝ) (mir : F - Fl = 0) (hF : Fl ≤ 0.4 * (2 * kg * 9.8)) :
    0.4 * (2 * kg * 9.8) = 7.84 * N ∧ |7.84 * N - 7.8 * N| < 0.05 * N ∧ Fl = F ∧ F ≤ 7.84 * N ∧
    0.3 * (2 * kg * 9.8) = 5.88 * N ∧ |5.88 * N - 5.9 * N| < 0.05 * N := by
  norm_num [N, kg, cm, km, h, g₀, abs_lt] at *
  constructor <;> linarith

example := graf_lonec 6 6 (by norm_num) (by norm_num [N, kg, cm, km, h, g₀])

/-- Premisli: lonec (3 kg) miruje pri vlečni sili 6 N; 11,8 N je zaokrožena meja.
trditev: FIZ-SS-1/trenje#lonec-miruje
besedilo: »Prav s $6\,\mathrm{N}$, ne z $11{,}8\,\mathrm{N}$. Lonec miruje, zato mora biti rezultanta nič: pult vrača natanko toliko, kolikor vlečeš. $11{,}8\,\mathrm{N}$ je le meja, do katere zmore.« -/
theorem lonec_miruje (Fl : ℝ) (mir : 6 * N - Fl = 0) : Fl = 6 * N ∧ Fl ≠ 11.8 * N ∧
    |0.4 * (3 * kg * 9.8) - 11.8 * N| < 0.05 * N ∧ Fl ≤ 0.4 * (3 * kg * 9.8) := by
  have e : Fl = 6 := by norm_num [N, kg, cm, km, h, g₀] at mir; linarith
  subst e; norm_num [N, kg, cm, km, h, g₀, abs_lt]

example := lonec_miruje 6 (by norm_num [N, kg, cm, km, h, g₀])

/-- Koeficient lepenja je stalno razmerje največjega lepenja in pritisne sile; zato je sila k_l·F_p.
trditev: FIZ-SS-1/trenje#lepenje-max
besedilo: »$$F_\mathrm{l,max} = k_\mathrm{l}\,F_\mathrm{p}$$« -/
theorem lepenje_max (k F Fp : ℝ) (hp : Fp ≠ 0) : F / Fp = k ↔ F = k * Fp := div_eq_iff hp

example := lepenje_max 0.4 7.84 19.6 (by norm_num)

/-- Koeficient trenja je stalno razmerje sile trenja in pritisne sile.
trditev: FIZ-SS-1/trenje#trenje
besedilo: »$$F_\mathrm{tr} = k_\mathrm{tr}\,F_\mathrm{p}$$« -/
theorem trenje (k F Fp : ℝ) (hp : Fp ≠ 0) : F / Fp = k ↔ F = k * Fp := div_eq_iff hp

example := trenje 0.3 5.88 19.6 (by norm_num)

/-- Pri k_tr < k_l je za premik potrebna večja sila kot za drsenje (F_p > 0), in obratno.
trditev: FIZ-SS-1/trenje#premakniti
besedilo: »$k_\mathrm{tr} < k_\mathrm{l}$, zato »premakniti« zahteva več kot »vleči naprej«« -/
theorem premakniti (kt kl Fp : ℝ) (hp : 0 < Fp) : kt < kl ↔ kt * Fp < kl * Fp := (mul_lt_mul_iff_left₀ hp).symm

example := premakniti 0.3 0.4 19.6 (by norm_num)

/-- Deska z naklonom α (0 do 90°): kot med smerjo teže (navpično navzdol) in pravokotnico v desko je α, projekcija nanjo ima kosinus.
trditev: FIZ-SS-1/trenje#kot-naklon
besedilo: »Kot med težo in pravokotnico na desko je prav naklon $\alpha$, zato ob kotu leži pravokotna komponenta (kosinus):« -/
theorem kot_naklon (M g α : ℝ) (h₀ : 0 ≤ α) (h₁ : α ≤ π / 2) :
    InnerProductGeometry.angle (!₂[0, -1] : EuclideanSpace ℝ (Fin 2)) !₂[-sin α, -cos α] = α ∧
    skal (teza M g) (vKlanec α) = M * g * cos α := by
  refine ⟨?_, (projekciji M g α).2⟩
  have hp := pi_pos
  have n₁ : ‖(!₂[0, -1] : EuclideanSpace ℝ (Fin 2))‖ = 1 := by simp [EuclideanSpace.norm_eq]
  have n₂ : ‖(!₂[-sin α, -cos α] : EuclideanSpace ℝ (Fin 2))‖ = 1 := by simp [EuclideanSpace.norm_eq]
  have i : inner ℝ (!₂[0, -1] : EuclideanSpace ℝ (Fin 2)) !₂[-sin α, -cos α] = cos α := by
    simp [PiLp.inner_apply]
  rw [InnerProductGeometry.angle, n₁, n₂, i]
  simpa using arccos_cos h₀ (by linarith)

example := kot_naklon 0.1 9.81 (π / 6) (by positivity) (by linarith [pi_pos])

/-- Dinamična komponenta: projekcija teže na smer klanca navzdol.
trditev: FIZ-SS-1/trenje#dinamicna
besedilo: »**dinamična komponenta** vzdolž deske navzdol, $F_\parallel = F_\mathrm{g}\sin\alpha$, ki solničko vleče po deski;« -/
theorem dinamicna (M g α Fg : ℝ) (hF : Fg = M * g) : skal (teza M g) (navzdol α) = Fg * sin α := by
  rw [hF]; exact (projekciji M g α).1

example := dinamicna 2 9.81 1 19.62 (by norm_num)

/-- Statična komponenta in pritisna sila (pravokotno na klanec ravnovesje); na klancu je manjša od teže.
trditev: FIZ-SS-1/trenje#staticna
besedilo: »**statična komponenta** pravokotno na desko, $F_\perp = F_\mathrm{g}\cos\alpha$, ki jo pritiska ob desko. Zato je na klancu $F_\mathrm{p} = F_\mathrm{g}\cos\alpha$, manj kot na vodoravni podlagi.« -/
theorem staticna (M g α Fg Fp : ℝ) (hF : Fg = M * g) (hM : 0 < M) (hg : 0 < g) (h₀ : 0 < α) (h₁ : α < π / 2)
    (mir : Fp - skal (teza M g) (vKlanec α) = 0) :
    skal (teza M g) (vKlanec α) = Fg * cos α ∧ Fp = Fg * cos α ∧ Fp < Fg := by
  have : 0 < Fg := by rw [hF]; positivity
  rw [(projekciji M g α).2, ← hF] at mir ⊢
  have hc : cos α < 1 := by
    rw [← cos_zero]
    exact cos_lt_cos_of_nonneg_of_le_pi_div_two le_rfl h₁.le h₀
  exact ⟨rfl, by linarith, by nlinarith⟩

example := staticna 2 9.81 (π / 6) 19.62 (19.62 * cos (π / 6)) (by norm_num) (by norm_num) (by norm_num) (by positivity)
  (by linarith [pi_pos]) (by rw [(projekciji _ _ _).2]; ring)

/-- Slika: naklon 30°; klada miruje natanko tedaj, ko je k ≥ tan 30° ≈ 0,58.
trditev: FIZ-SS-1/trenje#naklon-30
besedilo: »Ker je $\sin 30^\circ = 0{,}5$, je puščica $F_\parallel$ pol tako dolga kot $F_\mathrm{g}$; $F_\perp$ je $\cos 30^\circ \approx 0{,}87$ teže. Klada miruje, zato pritisna sila uravnoteži $F_\perp$, lepenje pa $F_\parallel$. To zmore le, če je $k_\mathrm{l} \ge \tan 30^\circ \approx 0{,}58$« -/
theorem naklon_30 (k M g : ℝ) (hM : 0 < M) (hg : 0 < g) : sin (st 30) = 0.5 ∧
    skal (teza M g) (navzdol (st 30)) = M * g / 2 ∧ |skal (teza M g) (vKlanec (st 30)) - 0.87 * (M * g)| < 0.005 * (M * g) ∧
    (miruje k M g (st 30) ↔ k ≥ tan (st 30)) ∧ |tan (st 30) - 0.58| < 0.005 := by
  obtain ⟨a, b, c, d⟩ := trideset
  obtain ⟨t₁, t₂⟩ := tan30
  have m := st_meje 30 (by norm_num) (by norm_num)
  have hp : 0 < M * g := mul_pos hM hg
  refine ⟨by rw [a]; norm_num, by rw [(projekciji M g _).1, a]; ring, ?_, miruje_iff k M g _ hM hg m.1 m.2, ?_⟩
  · rw [(projekciji M g _).2, b, abs_lt]; constructor <;> nlinarith
  · rw [abs_lt]; constructor <;> linarith

example := naklon_30 0.6 0.1 9.81 (by norm_num) (by norm_num)

/-- Meja lepenja na klancu: komponenta je enaka največjemu lepenju natanko pri tan α = k; masa in g se pokrajšata.
trditev: FIZ-SS-1/trenje#pogoj-meje
besedilo: »Na meji velja $m\,g\sin\alpha = k_\mathrm{l}\,m\,g\cos\alpha$. Masa in $g$ sta na obeh straneh, zato se pokrajšata. Enačbo delimo s $\cos\alpha$ in upoštevamo $\dfrac{\sin\alpha}{\cos\alpha} = \tan\alpha$. Ostane **mejni kot** $\alpha_\mathrm{m}$:« -/
theorem pogoj_meje (k M g α : ℝ) (hM : M ≠ 0) (hg : g ≠ 0) (h₀ : 0 ≤ α) (h₁ : α < π / 2) :
    (M * g * sin α = k * (M * g * cos α) ↔ sin α = k * cos α) ∧ (sin α = k * cos α ↔ sin α / cos α = k) ∧
    sin α / cos α = tan α := by
  have hc : cos α ≠ 0 := (cos_pos_of_mem_Ioo ⟨by linarith [pi_pos], h₁⟩).ne'
  refine ⟨?_, (div_eq_iff hc).symm, (tan_eq_sin_div_cos α).symm⟩
  rw [show k * (M * g * cos α) = M * g * (k * cos α) by ring]
  exact mul_right_inj' (mul_ne_zero hM hg)

example := pogoj_meje 0.5 1 9.81 (π / 6) (by norm_num) (by norm_num) (by positivity) (by linarith [pi_pos])

/-- Mejni kot: enakost sil na meji je pogoj tan α_m = k_l; do tega kota telo miruje, nad njim zdrsne.
trditev: FIZ-SS-1/trenje#mejni-kot
besedilo: »$$\tan\alpha_\mathrm{m} = k_\mathrm{l}$$« -/
theorem mejni_kot (k M g αm : ℝ) (hM : 0 < M) (hg : 0 < g) (h₀ : 0 ≤ αm) (h₁ : αm < π / 2)
    (meja : skal (teza M g) (navzdol αm) = k * skal (teza M g) (vKlanec αm)) :
    tan αm = k ∧ ∀ α, 0 ≤ α → α < π / 2 → (miruje k M g α ↔ α ≤ αm) := by
  have e : tan αm = k := by
    rw [(projekciji M g αm).1, (projekciji M g αm).2] at meja
    obtain ⟨a, b, c⟩ := pogoj_meje k M g αm hM.ne' hg.ne' h₀ h₁
    rw [← c]; exact b.mp (a.mp meja)
  refine ⟨e, fun α a b => ?_⟩
  rw [miruje_iff k M g α hM hg a b, ← e]
  exact strictMonoOn_tan.le_iff_le ⟨by linarith, b⟩ ⟨by linarith, h₁⟩

example := (mejni_kot (tan (π / 4)) 1 9.81 (π / 4) (by norm_num) (by norm_num) (by positivity) (by linarith [pi_pos])
  (by rw [(projekciji _ _ _).1, (projekciji _ _ _).2]; simp)).2 0 le_rfl (by positivity)

/-- Deska: naklon trikotnika z vodoravno kateto d in navpično h je arctan (h/d); na meji je k_l = h/d.
trditev: FIZ-SS-1/trenje#deska
besedilo: »Na deski je $\tan\alpha = \dfrac{h}{d}$, zato iz tvoje meritve dobiš kar koeficient lepenja: $k_\mathrm{l} = \dfrac{h}{d}$.« -/
theorem deska (d v k α : ℝ) (hd : 0 < d) (hv : 0 < v) (hα : α = Complex.arg ⟨d, v⟩) (meja : tan α = k) :
    0 ≤ α ∧ α < π / 2 ∧ tan α = v / d ∧ k = v / d := by
  obtain ⟨a, b, e⟩ := naklon d v α hd hv hα
  exact ⟨a, b, e, by rw [← meja, e]⟩

example := deska 36 18 _ _ (by norm_num) (by norm_num) rfl rfl

/-- Graf sil: komponenta z naklonom raste, največje lepenje pada, sekata se pri tan α = k; levo telo miruje, desno zdrsne.
Za k = 0,5 je presečišče pri 26,6°.
trditev: FIZ-SS-1/trenje#graf-sil
besedilo: »Polna modra krivulja je $F_\parallel = m\,g\sin\alpha$, ki z naklonom raste. Črtkana oranžna je največje lepenje $k_\mathrm{l}\,m\,g\cos\alpha$, ki z naklonom pada. Kjer se sekata, je mejni kot: levo od njega telo miruje, desno zdrsne. Na sliki je $m = 1\,\mathrm{kg}$ in $k_\mathrm{l} = 0{,}5$, presečišče je pri $26{,}6^\circ$« -/
theorem graf_sil (k M g : ℝ) (hk : 0 < k) (hM : 0 < M) (hg : 0 < g) :
    StrictMonoOn (fun α => M * g * sin α) (Set.Icc 0 (π / 2)) ∧
    StrictAntiOn (fun α => k * (M * g * cos α)) (Set.Icc 0 (π / 2)) ∧
    (∀ α, 0 ≤ α → α < π / 2 → (miruje k M g α ↔ α ≤ arctan k)) ∧ |arctan 0.5 * 180 / π - 26.6| < 0.05 := by
  have hp := pi_pos
  have hmg : 0 < M * g := mul_pos hM hg
  refine ⟨fun a ha b hb hab => ?_, fun a ha b hb hab => ?_, fun α a b => ?_, ?_⟩
  · exact mul_lt_mul_of_pos_left (strictMonoOn_sin ⟨by linarith [ha.1], ha.2⟩ ⟨by linarith [hb.1], hb.2⟩ hab) hmg
  · have := cos_lt_cos_of_nonneg_of_le_pi_div_two ha.1 hb.2 hab
    exact mul_lt_mul_of_pos_left (mul_lt_mul_of_pos_left this hmg) hk
  · rw [miruje_iff k M g α hM hg a b, ← arctan_le_arctan_iff, arctan_tan (by linarith) b]
  · have := arktan_meja 26.55 26.65 0.5 (by norm_num) (by norm_num) (by norm_num) (by norm_num) t2655 t2665
    rw [abs_lt]; constructor <;> linarith

example := (graf_sil 0.5 1 9.81 (by norm_num) (by norm_num) (by norm_num)).2.2.1 0 le_rfl (by positivity)

/-- Premisli: trikratna masa; obe sili sta trikrat večji, pogoj mirovanja pa je pri vsakem naklonu isti.
trditev: FIZ-SS-1/trenje#solnicka-polna
besedilo: »Pri enakem. Polna je težja, zato jo močneje vleče navzdol, a tudi močneje pritiska ob desko in lepenje je enako večje. Masa se v pogoju pokrajša, ostane le $\tan\alpha_\mathrm{m} = k_\mathrm{l}$.« -/
theorem solnicka_polna (k M g α : ℝ) (hM : 0 < M) (hg : 0 < g) (h₀ : 0 ≤ α) (h₁ : α < π / 2) :
    skal (teza (3 * M) g) (navzdol α) = 3 * skal (teza M g) (navzdol α) ∧
    k * skal (teza (3 * M) g) (vKlanec α) = 3 * (k * skal (teza M g) (vKlanec α)) ∧
    (miruje k (3 * M) g α ↔ miruje k M g α) ∧ (miruje k M g α ↔ tan α ≤ k) := by
  have a := miruje_iff k M g α hM hg h₀ h₁
  have b := miruje_iff k (3 * M) g α (by positivity) hg h₀ h₁
  refine ⟨?_, ?_, by rw [a, b], a⟩ <;> simp only [(projekciji _ _ _).1, (projekciji _ _ _).2] <;> ring

example := solnicka_polna 0.5 0.1 9.81 (π / 6) (by norm_num) (by norm_num) (by positivity) (by linarith [pi_pos])

/-- V modelu klade: sili sta sorazmerni z maso, meja je za vse mase ista; pri 30° miruje vsak s k ≥ 0,58; pri večjem naklonu
je potreben večji koeficient.
trditev: FIZ-SS-1/trenje#pravilo-30
besedilo: »sta vlečenje navzdol in največje lepenje oba sorazmerna z maso. O zdrsu odločata le naklon in koeficient lepenja med perilom in rjuho. Pravilo $30^\circ$ zato velja za lahke in težke paciente enako. Tina zdaj ve tudi, zakaj meja pomaga: pri $30^\circ$ je $\tan 30^\circ \approx 0{,}58$, zato v tem modelu ne zdrsne nihče, pri komer je $k_\mathrm{l}$ med perilom in rjuho vsaj $0{,}58$. Pri strmejšem vzglavju mora biti oprijem večji.« -/
theorem pravilo_30 (k M M' g : ℝ) (hM : 0 < M) (hM' : 0 < M') (hg : 0 < g) :
    (∀ c α, skal (teza (c * M) g) (navzdol α) = c * skal (teza M g) (navzdol α) ∧
      k * skal (teza (c * M) g) (vKlanec α) = c * (k * skal (teza M g) (vKlanec α))) ∧
    (∀ α, 0 ≤ α → α < π / 2 → (miruje k M g α ↔ miruje k M' g α)) ∧ |tan (st 30) - 0.58| < 0.005 ∧
    (0.58 ≤ k → miruje k M g (st 30)) ∧ ∀ α, st 30 < α → α < π / 2 → tan (st 30) < tan α := by
  have hp := pi_pos
  have m := st_meje 30 (by norm_num) (by norm_num)
  obtain ⟨t₁, t₂⟩ := tan30
  refine ⟨fun c α => ?_, fun α a b => ?_, ?_, fun hk => ?_, fun α a b => ?_⟩
  · constructor <;> simp only [(projekciji _ _ _).1, (projekciji _ _ _).2] <;> ring
  · rw [miruje_iff k M g α hM hg a b, miruje_iff k M' g α hM' hg a b]
  · rw [abs_lt]; constructor <;> linarith
  · exact (miruje_iff k M g _ hM hg m.1 m.2).mpr (by linarith)
  · exact strictMonoOn_tan ⟨by linarith [m.1], m.2⟩ ⟨by linarith [m.1], b⟩ a

example := (pravilo_30 0.6 50 90 9.81 (by norm_num) (by norm_num) (by norm_num)).2.2.2.1 (by norm_num)
example := (pravilo_30 0.6 50 90 9.81 (by norm_num) (by norm_num) (by norm_num)).2.1 0 le_rfl (by positivity)
example := (pravilo_30 0.6 50 90 9.81 (by norm_num) (by norm_num) (by norm_num)).2.2.2.2 (π / 4)
  (by unfold st; linarith [pi_pos]) (by linarith [pi_pos])

/-- Drsenje po klancu: sili vzdolž klanca s predznakoma (navzdol pozitivno), 2. Newtonov zakon F_r = M·a.
trditev: FIZ-SS-1/trenje#drsenje
besedilo: »Rezultanta vzdolž klanca je $F_\mathrm{r} = F_\parallel - F_\mathrm{tr}$, pospešek pa po 2. Newtonovem zakonu $a = \dfrac{F_\mathrm{r}}{m}$.« -/
theorem drsenje (Fr Fd Ftr M a : ℝ) (hM : M ≠ 0) (hR : Fr = Fd + (-Ftr)) (newton : Fr = M * a) : Fr = Fd - Ftr ∧ a = Fr / M :=
  ⟨by rw [hR]; ring, by rw [newton]; field_simp⟩

example := drsenje 3 9.8 6.8 2 1.5 (by norm_num) (by norm_num) (by norm_num)

/-- Upor pri hitrem gibanju, sorazmeren s kvadratom hitrosti: v mirovanju ga ni, raste s hitrostjo, dvojna hitrost da štirikratnega.
trditev: FIZ-SS-1/trenje#upor-hitrost
besedilo: »pri hitrem gibanju v zraku približno s kvadratom hitrosti, zato dvojna hitrost da približno štirikrat večji upor« -/
theorem upor_hitrost (c : ℝ) (hc : 0 < c) : c * (0 : ℝ) ^ 2 = 0 ∧ (∀ v w, 0 ≤ v → v < w → c * v ^ 2 < c * w ^ 2) ∧
    ∀ v, c * (2 * v) ^ 2 = 4 * (c * v ^ 2) :=
  ⟨by simp, fun v w hv h => mul_lt_mul_of_pos_left (pow_lt_pow_left₀ h hv (by norm_num)) hc, fun v => by ring⟩

example := (upor_hitrost 0.25 (by norm_num)).2.1 1 2 (by norm_num) (by norm_num)

/-- Padanje: upor Fu je naraščajoča funkcija hitrosti; rezultanta in pospešek (2. Newtonov zakon) se z v manjšata in sta nič
natanko tedaj, ko je upor enak teži.
trditev: FIZ-SS-1/trenje#koncna-hitrost
besedilo: »Ko hitrost raste, raste tudi upor. Rezultanta $F_\mathrm{g} - F_\mathrm{u}$ se manjša, z njo pa tudi pospešek. Ko upor postane enako velik kot teža, je rezultanta nič.« -/
theorem koncna_hitrost (Fu a : ℝ → ℝ) (Fg M : ℝ) (hM : 0 < M) (hF : StrictMonoOn Fu (Set.Ici 0))
    (newton : ∀ v, Fg - Fu v = M * a v) : ∀ v w, 0 ≤ v → v < w →
    Fu v < Fu w ∧ Fg - Fu w < Fg - Fu v ∧ a w < a v ∧ (Fu w = Fg ↔ Fg - Fu w = 0) := by
  intro v w hv h
  have e := hF (Set.mem_Ici.mpr hv) (Set.mem_Ici.mpr (hv.trans h.le)) h
  refine ⟨e, by linarith, ?_, by constructor <;> intro h <;> linarith⟩
  have h₁ := newton v
  have h₂ := newton w
  exact lt_of_mul_lt_mul_left (by linarith : M * a w < M * a v) hM.le

example := koncna_hitrost (fun v => v) (fun v => 10 - v) 10 1 (by norm_num) (fun _ _ _ _ h => h) (fun v => by ring) 1 2
  (by norm_num) (by norm_num)

/-- Pretvorba končne hitrosti (natančno 198 km/h).
trditev: FIZ-SS-1/trenje#padalec-kmh
besedilo: »$55\,\mathrm{m/s}$ (približno $200\,\mathrm{km/h}$« -/
theorem padalec_kmh : (55 : ℝ) = 198 * (km / h) ∧ |55 - 200 * (km / h)| < 5 * (km / h) := by norm_num [N, kg, cm, km, h, g₀, abs_lt]

/-- Odprto padalo: upor c·v² z večjim c je pri isti hitrosti večji od teže; rezultanta (navzdol pozitivna) je negativna, pospešek
kaže navzgor; nova končna hitrost w je manjša.
trditev: FIZ-SS-1/trenje#odprto-padalo
besedilo: »Upor je zdaj večji od teže, rezultanta kaže navzgor in padalec se upočasnjuje. Ko se upor spet izenači s težo, pada z novo, majhno končno hitrostjo« -/
theorem odprto_padalo (c c' v w Fg M a : ℝ) (hM : 0 < M) (hc : 0 < c) (hcc : c < c') (hv : 0 < v)
    (stara : c * v ^ 2 = Fg) (nova : c' * w ^ 2 = Fg) (newton : Fg - c' * v ^ 2 = M * a) :
    Fg < c' * v ^ 2 ∧ Fg - c' * v ^ 2 < 0 ∧ a < 0 ∧ w < v := by
  have h2 : 0 < v ^ 2 := by positivity
  have e : Fg < c' * v ^ 2 := by rw [← stara]; exact mul_lt_mul_of_pos_right hcc h2
  refine ⟨e, by linarith, ?_, ?_⟩
  · by_contra h
    have := mul_nonneg hM.le (not_lt.mp h)
    linarith
  · by_contra h
    have : v ^ 2 ≤ w ^ 2 := pow_le_pow_left₀ hv.le (not_lt.mp h) 2
    nlinarith

example := odprto_padalo 1 4 2 1 4 1 (-12) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

/-! ## Primer 1: deska po pultu -/

/-- Primer 1, obrazec: navpično ravnovesje na vodoravni podlagi in zakon trenja (razmerje k).
trditev: FIZ-SS-1/trenje#pult-obrazec
besedilo: »$F_\mathrm{p} = m\,g$ (vodoravna podlaga), $F_\mathrm{tr} = k_\mathrm{tr}\,F_\mathrm{p}$« -/
theorem pult_obrazec (M g k Fp Ftr : ℝ) (hp : Fp ≠ 0) (mir : Fp - M * g = 0) (zakon : Ftr / Fp = k) :
    Fp = M * g ∧ Ftr = k * Fp := ⟨by linarith, (trenje k Ftr Fp hp).mp zakon⟩

example := pult_obrazec 2 10 0.3 20 6 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 1, 1. korak (natančno 11,772 N).
trditev: FIZ-SS-1/trenje#pult-1
besedilo: »Na vodoravnem pultu je pritisna sila enaka teži: $F_\mathrm{p} = 1{,}2\,\mathrm{kg} \cdot 9{,}81\,\mathrm{m/s^2} \approx 11{,}8\,\mathrm{N}$.« -/
theorem pult_1 (Fp : ℝ) (mir : Fp - 1.2 * kg * g₀ = 0) : Fp = 1.2 * kg * g₀ ∧ |Fp - 11.8 * N| < 0.05 * N := by
  have e : Fp = 1.2 * kg * g₀ := by linarith
  refine ⟨e, ?_⟩
  rw [e]; norm_num [N, kg, cm, km, h, g₀, abs_lt]

example := pult_1 11.772 (by norm_num [N, kg, cm, km, h, g₀])

/-- Primer 1, 2. korak.
trditev: FIZ-SS-1/trenje#pult-2
besedilo: »Deska drsi, zato računamo s koeficientom trenja: $F_\mathrm{tr} = 0{,}25 \cdot 11{,}772\,\mathrm{N} \approx 2{,}9\,\mathrm{N}$.« -/
theorem pult_2 : 1.2 * kg * g₀ = 11.772 * N ∧ |0.25 * (11.772 * N) - 2.9 * N| < 0.05 * N := by norm_num [N, kg, cm, km, h, g₀, abs_lt]

/-- Primer 1, odgovor iz podatkov naloge.
trditev: FIZ-SS-1/trenje#pult-3
besedilo: »sila trenja je okoli $2{,}9\,\mathrm{N}$« -/
theorem pult_3 (Fp Ftr : ℝ) (mir : Fp - 1.2 * kg * g₀ = 0) (zakon : Ftr = 0.25 * Fp) : |Ftr - 2.9 * N| < 0.05 * N := by
  have e : Fp = 1.2 * kg * g₀ := by linarith
  rw [zakon, e]; norm_num [N, kg, cm, km, h, g₀, abs_lt]

example := pult_3 11.772 2.943 (by norm_num [N, kg, cm, km, h, g₀]) (by norm_num)

/-! ## Primer 2: negovalni voziček -/

/-- Primer 2, obrazec: za mirovanje mora biti lepenje enako sili F, na voljo pa je največ k_l·F_p; taka sila lepenja obstaja
natanko tedaj, ko je F ≤ F_l,max, in je tedaj enaka F.
trditev: FIZ-SS-1/trenje#vozicek-obrazec
besedilo: »$F_\mathrm{l,max} = k_\mathrm{l}\,F_\mathrm{p}$; telo miruje, če je $F \le F_\mathrm{l,max}$, takrat $F_\mathrm{l} = F$« -/
theorem vozicek_obrazec (k Fp F : ℝ) : ((∃ Fl, F - Fl = 0 ∧ Fl ≤ k * Fp) ↔ F ≤ k * Fp) ∧
    ∀ Fl, F - Fl = 0 → Fl = F := by
  refine ⟨⟨fun ⟨Fl, a, b⟩ => by linarith, fun h => ⟨F, by ring, h⟩⟩, fun Fl a => by linarith⟩

example := (vozicek_obrazec 0.6 392.4 150).2 150 (by norm_num)

/-- Primer 2, 1. korak.
trditev: FIZ-SS-1/trenje#vozicek-1
besedilo: »Na vodoravnih tleh je pritisna sila enaka teži: $F_\mathrm{p} = 40\,\mathrm{kg} \cdot 9{,}81\,\mathrm{m/s^2} = 392{,}4\,\mathrm{N}$.« -/
theorem vozicek_1 (Fp : ℝ) (mir : Fp - 40 * kg * g₀ = 0) : Fp = 40 * kg * g₀ ∧ 40 * kg * g₀ = 392.4 * N := by
  refine ⟨by linarith, by norm_num [N, kg, cm, km, h, g₀]⟩

example := vozicek_1 392.4 (by norm_num [N, kg, cm, km, h, g₀])

/-- Primer 2, 2. korak.
trditev: FIZ-SS-1/trenje#vozicek-2
besedilo: »Meja lepenja: $F_\mathrm{l,max} = 0{,}60 \cdot 392{,}4\,\mathrm{N} \approx 235\,\mathrm{N}$.« -/
theorem vozicek_2 : |0.6 * (392.4 * N) - 235 * N| < 0.5 * N := by norm_num [N, kg, cm, km, h, g₀, abs_lt]

/-- Primer 2, 3. korak: lepenje lahko uravnovesi potisk.
trditev: FIZ-SS-1/trenje#vozicek-3
besedilo: »Potisk $150\,\mathrm{N}$ je manjši od meje, zato voziček ostane na mestu.« -/
theorem vozicek_3 : 150 * N < 0.6 * (392.4 * N) ∧ ∃ Fl, 150 * N - Fl = 0 ∧ Fl ≤ 0.6 * (40 * kg * g₀) :=
  ⟨by norm_num [N, kg, cm, km, h, g₀], 150 * N, by ring, by norm_num [N, kg, cm, km, h, g₀]⟩

/-- Primer 2, 4. korak.
trditev: FIZ-SS-1/trenje#vozicek-4
besedilo: »Voziček miruje, zato je rezultanta nič: sila lepenja je $150\,\mathrm{N}$, ne $235\,\mathrm{N}$.« -/
theorem vozicek_4 (Fl : ℝ) (mir : 150 * N - Fl = 0) : Fl = 150 * N ∧ Fl ≠ 235 * N := by
  have e : Fl = 150 := by norm_num [N, kg, cm, km, h, g₀] at mir; linarith
  subst e; norm_num [N, kg, cm, km, h, g₀]

example := vozicek_4 150 (by norm_num [N, kg, cm, km, h, g₀])

/-- Primer 2, odgovor: sila F premakne voziček (lepenje je ne more uravnovesiti) natanko tedaj, ko presega 235,44 N.
trditev: FIZ-SS-1/trenje#vozicek-5
besedilo: »ne premakne se; tla ga zadržujejo s $150\,\mathrm{N}$. Premaknila bi ga šele sila, večja od okoli $235\,\mathrm{N}$.« -/
theorem vozicek_5 (F : ℝ) : (∃ Fl, 150 * N - Fl = 0 ∧ Fl ≤ 0.6 * (40 * kg * g₀)) ∧
    ((¬ ∃ Fl, F - Fl = 0 ∧ Fl ≤ 0.6 * (40 * kg * g₀)) ↔ 0.6 * (40 * kg * g₀) < F) ∧
    |0.6 * (40 * kg * g₀) - 235 * N| < 0.5 * N := by
  refine ⟨vozicek_3.2, ?_, by norm_num [N, kg, cm, km, h, g₀, abs_lt]⟩
  rw [(vozicek_obrazec 0.6 (40 * kg * g₀) F).1, not_le]

/-! ## Primer 3: koeficient iz domačega poskusa -/

/-- Primer 3, obrazec: naklon α deske z vodoravno razdaljo d in višino v; na meji sta sili enaki.
trditev: FIZ-SS-1/trenje#poskus-obrazec
besedilo: »$\tan\alpha_\mathrm{m} = k_\mathrm{l}$, na deski $\tan\alpha = \dfrac{h}{d}$« -/
theorem poskus_obrazec (M g k d v α : ℝ) (hM : 0 < M) (hg : 0 < g) (hd : 0 < d) (hv : 0 < v) (hα : α = Complex.arg ⟨d, v⟩)
    (meja : skal (teza M g) (navzdol α) = k * skal (teza M g) (vKlanec α)) : tan α = k ∧ tan α = v / d := by
  obtain ⟨h₀, h₁, e⟩ := naklon d v α hd hv hα
  exact ⟨(mejni_kot k M g α hM hg h₀ h₁ meja).1, e⟩

example := poskus_obrazec 1 10 1 1 1 _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) rfl (by
  rw [(projekciji _ _ _).1, (projekciji _ _ _).2, Complex.sin_arg, Complex.cos_arg (by simp [Complex.ext_iff])]; ring)

/-- Primer 3, 1. korak.
trditev: FIZ-SS-1/trenje#poskus-1
besedilo: »Na meji velja $k_\mathrm{l} = \tan\alpha_\mathrm{m}$.« -/
theorem poskus_1 (M g k α : ℝ) (hM : M ≠ 0) (hg : g ≠ 0) (h₀ : 0 ≤ α) (h₁ : α < π / 2)
    (meja : M * g * sin α = k * (M * g * cos α)) : k = tan α := by
  obtain ⟨a, b, c⟩ := pogoj_meje k M g α hM hg h₀ h₁
  rw [← c]; exact (b.mp (a.mp meja)).symm

example := poskus_1 1 9.81 (tan (π / 4)) (π / 4) (by norm_num) (by norm_num) (by positivity) (by linarith [pi_pos]) (by simp)

/-- Primer 3, 2. korak: izmerki v centimetrih, enote se pokrajšajo.
trditev: FIZ-SS-1/trenje#poskus-2
besedilo: »Tangens odčitamo iz deske, enote se pokrajšajo: $\tan\alpha_\mathrm{m} = \dfrac{18}{36} = 0{,}5$, torej $k_\mathrm{l} = 0{,}50$.« -/
theorem poskus_2 (α k : ℝ) (hα : α = Complex.arg ⟨36 * cm, 18 * cm⟩) (meja : tan α = k) :
    tan α = 18 / 36 ∧ (18 : ℝ) / 36 = 0.5 ∧ k = 0.5 := by
  have e : tan α = 18 / 36 := by rw [hα, Complex.tan_arg]; norm_num [N, kg, cm, km, h, g₀]
  exact ⟨e, by norm_num, by rw [← meja, e]; norm_num⟩

example := poskus_2 _ _ rfl rfl

/-- Primer 3, 3. korak.
trditev: FIZ-SS-1/trenje#poskus-3
besedilo: »Kot: $\alpha_\mathrm{m} \approx 26{,}6^\circ$ (tipka $\tan^{-1}$ na računalu).« -/
theorem poskus_3 (α : ℝ) (h₀ : 0 ≤ α) (h₁ : α < π / 2) (meja : tan α = 0.5) : |α * 180 / π - 26.6| < 0.05 := by
  rw [mejni_arktan α 0.5 h₀ h₁ meja]
  have := arktan_meja 26.55 26.65 0.5 (by norm_num) (by norm_num) (by norm_num) (by norm_num) t2655 t2665
  rw [abs_lt]; constructor <;> linarith

example := poskus_3 (arctan 0.5) (arctan_nonneg.mpr (by norm_num)) (arctan_lt_pi_div_two _) (tan_arctan _)

/-- Primer 3, 4. korak: višina v s krpo (natančno 25,2 cm) in kot.
trditev: FIZ-SS-1/trenje#poskus-4
besedilo: »S krpo je meja pri $\tan\alpha_\mathrm{m}' = 0{,}70$. Ker je $d$ enak, iz $\dfrac{h'}{d} = 0{,}70$ sledi $h' = 0{,}70 \cdot 36\,\mathrm{cm} \approx 25\,\mathrm{cm}$ (kot okoli $35^\circ$).« -/
theorem poskus_4 (α v : ℝ) (hv : 0 < v) (hα : α = Complex.arg ⟨36 * cm, v⟩) (meja : tan α = 0.7) :
    v / (36 * cm) = 0.7 ∧ v = 0.7 * (36 * cm) ∧ |v - 25 * cm| < 0.5 * cm ∧ |α * 180 / π - 35| < 0.5 := by
  have e : v / (36 * cm) = 0.7 := by rw [← meja, hα, Complex.tan_arg]
  have e' : v = 0.7 * (36 * cm) := by norm_num [N, kg, cm, km, h, g₀] at e ⊢; linarith
  have hd : 0 < 36 * cm := by norm_num [N, kg, cm, km, h, g₀]
  obtain ⟨h₀, h₁, -⟩ := naklon _ v α hd hv hα
  refine ⟨e, e', by rw [e']; norm_num [N, kg, cm, km, h, g₀, abs_lt], ?_⟩
  rw [mejni_arktan α 0.7 h₀ h₁ meja]
  have := arktan_meja 34.5 35.5 0.7 (by norm_num) (by norm_num) (by norm_num) (by norm_num) t345 t355
  rw [abs_lt]; constructor <;> linarith

example := poskus_4 _ 0.252 (by norm_num) rfl (by rw [Complex.tan_arg]; norm_num [N, kg, cm, km, h, g₀])

/-- Primer 3, odgovor.
trditev: FIZ-SS-1/trenje#poskus-5
besedilo: »Odgovor: $k_\mathrm{l} = 0{,}50$ (zdrs pri okoli $27^\circ$); s krpo mora biti konec dvignjen okoli $25\,\mathrm{cm}$, preden solnička zdrsne.« -/
theorem poskus_5 (α k v : ℝ) (h₀ : 0 ≤ α) (h₁ : α < π / 2) (hα : tan α = 18 * cm / (36 * cm)) (meja : tan α = k)
    (krpa : v / (36 * cm) = 0.7) : k = 0.5 ∧ |α * 180 / π - 27| < 0.5 ∧ |v - 25 * cm| < 0.5 * cm := by
  have e : tan α = 0.5 := by rw [hα]; norm_num [N, kg, cm, km, h, g₀]
  have e' : v = 0.7 * (36 * cm) := by norm_num [N, kg, cm, km, h, g₀] at krpa ⊢; linarith
  have := abs_lt.mp (poskus_3 α h₀ h₁ e)
  refine ⟨by rw [← meja, e], by rw [abs_lt]; constructor <;> linarith, by rw [e']; norm_num [N, kg, cm, km, h, g₀, abs_lt]⟩

example := poskus_5 (arctan 0.5) 0.5 0.252 (arctan_nonneg.mpr (by norm_num)) (arctan_lt_pi_div_two _)
  (by rw [tan_arctan]; norm_num [N, kg, cm, km, h, g₀]) (tan_arctan _) (by norm_num [N, kg, cm, km, h, g₀])

/-! ## Primer 4: skodelica na pladnju -/

/-- Primer 4, obrazec: projekciji teže, ravnovesje pravokotno na klanec, zakon trenja, 2. Newtonov zakon vzdolž klanca.
trditev: FIZ-SS-1/trenje#skodelica-obrazec
besedilo: »$F_\parallel = m\,g\sin\alpha$, $F_\mathrm{p} = m\,g\cos\alpha$, $F_\mathrm{tr} = k_\mathrm{tr}\,F_\mathrm{p}$, $a = \dfrac{F_\parallel - F_\mathrm{tr}}{m}$« -/
theorem skodelica_obrazec (M g α k Fp Ftr a : ℝ) (hM : M ≠ 0) (mir : Fp - skal (teza M g) (vKlanec α) = 0)
    (zakon : Ftr = k * Fp) (newton : skal (teza M g) (navzdol α) - Ftr = M * a) :
    skal (teza M g) (navzdol α) = M * g * sin α ∧ Fp = M * g * cos α ∧ Ftr = k * Fp ∧
    a = (skal (teza M g) (navzdol α) - Ftr) / M ∧ a = g * (sin α - k * cos α) := by
  have e : Fp = M * g * cos α := by rw [← (projekciji M g α).2]; linarith
  have ha : a = (skal (teza M g) (navzdol α) - Ftr) / M := by rw [newton]; field_simp
  refine ⟨(projekciji M g α).1, e, zakon, ha, ?_⟩
  rw [ha, zakon, e, (projekciji M g α).1]; field_simp

example := skodelica_obrazec 1 10 0 0.3 10 3 (-3) (by norm_num) (by rw [(projekciji _ _ _).2]; simp) (by norm_num)
  (by rw [(projekciji _ _ _).1]; norm_num)

/-- Primer 4, 1. korak (natančno 2,4525 N).
trditev: FIZ-SS-1/trenje#skodelica-1
besedilo: »Teža: $F_\mathrm{g} = 0{,}25\,\mathrm{kg} \cdot 9{,}81\,\mathrm{m/s^2} \approx 2{,}45\,\mathrm{N}$.« -/
theorem skodelica_1 : 0.25 * kg * g₀ = 2.4525 * N ∧ |0.25 * kg * g₀ - 2.45 * N| < 0.005 * N := by norm_num [N, kg, cm, km, h, g₀, abs_lt]

/-- Primer 4, 2. korak.
trditev: FIZ-SS-1/trenje#skodelica-2
besedilo: »Dinamična komponenta: $F_\parallel = 2{,}4525\,\mathrm{N} \cdot \sin 35^\circ \approx 1{,}41\,\mathrm{N}$.« -/
theorem skodelica_2 : skal (teza (0.25 * kg) g₀) (navzdol (st 35)) = 2.4525 * N * sin (st 35) ∧
    |2.4525 * N * sin (st 35) - 1.41 * N| < 0.005 * N := by
  refine ⟨by rw [(projekciji _ _ _).1, skodelica_1.1], ?_⟩
  rw [abs_lt]; norm_num [N, kg, cm, km, h, g₀]; constructor <;> linarith [s35.1, s35.2]

/-- Primer 4, 3. korak.
trditev: FIZ-SS-1/trenje#skodelica-3
besedilo: »Pritisna sila je po velikosti enaka statični komponenti: $F_\mathrm{p} = 2{,}4525\,\mathrm{N} \cdot \cos 35^\circ \approx 2{,}01\,\mathrm{N}$.« -/
theorem skodelica_3 (Fp : ℝ) (mir : Fp - skal (teza (0.25 * kg) g₀) (vKlanec (st 35)) = 0) :
    Fp = 2.4525 * N * cos (st 35) ∧ |Fp - 2.01 * N| < 0.005 * N := by
  have e : Fp = 2.4525 * N * cos (st 35) := by rw [← skodelica_1.1, ← (projekciji _ _ _).2]; linarith
  refine ⟨e, ?_⟩
  rw [e, abs_lt]; norm_num [N, kg, cm, km, h, g₀]; constructor <;> linarith [c35.1, c35.2]

example := skodelica_3 _ (sub_self _)

/-- Primer 4, 4. korak: tudi z nezaokroženo pritisno silo.
trditev: FIZ-SS-1/trenje#skodelica-4
besedilo: »Trenje: $F_\mathrm{tr} = 0{,}40 \cdot 2{,}009\,\mathrm{N} \approx 0{,}80\,\mathrm{N}$.« -/
theorem skodelica_4 : |0.4 * (2.009 * N) - 0.8 * N| < 0.005 * N ∧ |0.4 * (2.4525 * N * cos (st 35)) - 0.8 * N| < 0.005 * N := by
  constructor
  · norm_num [N, kg, cm, km, h, g₀, abs_lt]
  · rw [abs_lt]; norm_num [N, kg, cm, km, h, g₀]; constructor <;> linarith [c35.1, c35.2]

/-- Primer 4, izid iz podatkov naloge (natančno a ≈ 2,412) in račun z zaokroženimi silami.
trditev: FIZ-SS-1/trenje#skodelica-5
besedilo: »$F_\mathrm{r} \approx 1{,}407\,\mathrm{N} - 0{,}804\,\mathrm{N} \approx 0{,}60\,\mathrm{N}$ in $a \approx \dfrac{0{,}60\,\mathrm{N}}{0{,}25\,\mathrm{kg}} \approx 2{,}4\,\mathrm{m/s^2}$ navzdol po pladnju.« -/
theorem skodelica_5 (Fp Ftr Fr a : ℝ) (mir : Fp - skal (teza (0.25 * kg) g₀) (vKlanec (st 35)) = 0) (zakon : Ftr = 0.4 * Fp)
    (hR : Fr = skal (teza (0.25 * kg) g₀) (navzdol (st 35)) - Ftr) (newton : Fr = 0.25 * kg * a) :
    |skal (teza (0.25 * kg) g₀) (navzdol (st 35)) - 1.407 * N| < 0.0005 * N ∧ |Ftr - 0.804 * N| < 0.0005 * N ∧
    |1.407 * N - 0.804 * N - 0.6 * N| < 0.005 * N ∧ |Fr - 0.6 * N| < 0.005 * N ∧ 0.6 * N / (0.25 * kg) = 2.4 ∧
    |a - 2.4| < 0.05 ∧ 0 < a := by
  have e := (skodelica_3 Fp mir).1
  rw [zakon, e, skodelica_2.1] at hR
  have ha : a = 4 * Fr := by norm_num [N, kg, cm, km, h, g₀] at newton; linarith
  rw [zakon, e, skodelica_2.1, ha, hR]
  simp only [abs_lt]
  norm_num [N, kg, cm, km, h, g₀]
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ?_⟩ <;> linarith [c35.1, c35.2, s35.1, s35.2]

example := skodelica_5 _ _ _ ((skal (teza (0.25 * kg) g₀) (navzdol (st 35)) -
  0.4 * skal (teza (0.25 * kg) g₀) (vKlanec (st 35))) / (0.25 * kg)) (sub_self _) rfl rfl (by norm_num [N, kg, cm, km, h, g₀]; ring)

/-! ## Pogoste napake -/

/-- Napaka 1: k_l·F_p je le meja; voziček miruje pri 150 N, zato je lepenje 150 N in manjše od meje.
trditev: FIZ-SS-1/trenje#napaka-lepenje
besedilo: »To je le največja vrednost. Ko voziček potiskaš s $150\,\mathrm{N}$ in miruje, je lepenje $150\,\mathrm{N}$« -/
theorem napaka_lepenje (Fl : ℝ) (mir : 150 * N - Fl = 0) : Fl = 150 * N ∧ Fl < 0.6 * (40 * kg * g₀) := by
  have e : Fl = 150 := by norm_num [N, kg, cm, km, h, g₀] at mir; linarith
  subst e; norm_num [N, kg, cm, km, h, g₀]

example := napaka_lepenje 150 (by norm_num [N, kg, cm, km, h, g₀])

/-- Napaka 3: na klancu (0 < α < 90°) je F_p manjša od teže, trenje z m·g je zato preveliko (k > 0).
trditev: FIZ-SS-1/trenje#napaka-pritisna
besedilo: »Na nagnjeni deski je $F_\mathrm{p} = m\,g\cos\alpha$, kar je manj od $m\,g$. Kdor vzame $m\,g$, dobi preveliko trenje.« -/
theorem napaka_pritisna (M g α k Fp : ℝ) (hM : 0 < M) (hg : 0 < g) (hk : 0 < k) (h₀ : 0 < α) (h₁ : α < π / 2)
    (mir : Fp - skal (teza M g) (vKlanec α) = 0) : Fp = M * g * cos α ∧ Fp < M * g ∧ k * Fp < k * (M * g) := by
  obtain ⟨-, b, c⟩ := staticna M g α _ Fp rfl hM hg h₀ h₁ mir
  exact ⟨b, c, mul_lt_mul_of_pos_left c hk⟩

example := napaka_pritisna 2 9.81 (π / 6) 0.4 _ (by norm_num) (by norm_num) (by norm_num) (by positivity)
  (by linarith [pi_pos]) (sub_self _)

/-- Napaka 4: telesi z masama M₁ in M₂ in istim k_l imata isti mejni kot arctan k_l.
trditev: FIZ-SS-1/trenje#napaka-tezje
besedilo: »Mejni kot je odvisen samo od $k_\mathrm{l}$, saj se masa pokrajša. Težja in lažja solnička zdrsneta pri istem naklonu.« -/
theorem napaka_tezje (k M₁ M₂ g α₁ α₂ : ℝ) (h₁ : 0 < M₁) (h₂ : 0 < M₂) (hg : 0 < g) (a₁ : 0 ≤ α₁) (b₁ : α₁ < π / 2)
    (a₂ : 0 ≤ α₂) (b₂ : α₂ < π / 2) (m₁ : skal (teza M₁ g) (navzdol α₁) = k * skal (teza M₁ g) (vKlanec α₁))
    (m₂ : skal (teza M₂ g) (navzdol α₂) = k * skal (teza M₂ g) (vKlanec α₂)) : α₁ = arctan k ∧ α₁ = α₂ := by
  have e₁ := mejni_arktan α₁ k a₁ b₁ (mejni_kot k M₁ g α₁ h₁ hg a₁ b₁ m₁).1
  have e₂ := mejni_arktan α₂ k a₂ b₂ (mejni_kot k M₂ g α₂ h₂ hg a₂ b₂ m₂).1
  exact ⟨e₁, by rw [e₁, e₂]⟩

example := napaka_tezje (tan (π / 4)) 1 3 9.81 (π / 4) (π / 4) (by norm_num) (by norm_num) (by norm_num) (by positivity)
  (by linarith [pi_pos]) (by positivity) (by linarith [pi_pos])
  (by rw [(projekciji _ _ _).1, (projekciji _ _ _).2]; simp) (by rw [(projekciji _ _ _).1, (projekciji _ _ _).2]; simp)

/-- Napaka 5: razmerje dveh sil v newtonih nima enote; sila 0,3·F_p je 0,3 N le pri F_p = 1 N.
trditev: FIZ-SS-1/trenje#napaka-koeficient
besedilo: »$k_\mathrm{tr} = 0{,}3$ ni $0{,}3\,\mathrm{N}$. Koeficient nima enote; silo dobiš šele, ko ga pomnožiš s pritisno silo v newtonih.« -/
theorem napaka_koeficient (Ft Fp : ℝ) (hp : Fp ≠ 0) : Ft * N / (Fp * N) = Ft / Fp ∧
    (Ft * N / (Fp * N) = 0.3 ↔ Ft * N = 0.3 * (Fp * N)) ∧ (0.3 * (Fp * N) = 0.3 * N ↔ Fp = 1) := by
  norm_num [N, kg, cm, km, h, g₀]
  exact div_eq_iff hp

example := napaka_koeficient 6 20 (by norm_num)

/-! ## Povzetek -/

/-- Povzetek: ravnovesje pravokotno na podlago; vodoravna podlaga je klanec z naklonom 0.
trditev: FIZ-SS-1/trenje#povzetek-pritisna
besedilo: »Pritisna sila $F_\mathrm{p}$ stiska telo in podlago; na vodoravni podlagi je $F_\mathrm{p} = m\,g$, na klancu $F_\mathrm{p} = m\,g\cos\alpha$.« -/
theorem povzetek_pritisna (M g α Fp : ℝ) (mir : Fp - skal (teza M g) (vKlanec α) = 0) :
    (α = 0 → Fp = M * g) ∧ Fp = M * g * cos α := by
  have e : Fp = M * g * cos α := by rw [← (projekciji M g α).2]; linarith
  refine ⟨fun h => by rw [e, h]; simp, e⟩

example := (povzetek_pritisna 2 9.81 0 _ (sub_self _)).1 rfl

/-- Povzetek: telo miruje pod silo F, lepenje je največ k_l·F_p; največja sila, ki jo lepenje uravnovesi, je k_l·F_p.
trditev: FIZ-SS-1/trenje#povzetek-lepenje
besedilo: »Lepenje: dokler telo miruje, je sila lepenja enaka sili, ki ga hoče premakniti, največ $F_\mathrm{l,max} = k_\mathrm{l}\,F_\mathrm{p}$.« -/
theorem povzetek_lepenje (F Fl k Fp : ℝ) (mir : F - Fl = 0) (meja : Fl ≤ k * Fp) :
    Fl = F ∧ F ≤ k * Fp ∧ IsGreatest {F' | ∃ x, F' - x = 0 ∧ x ≤ k * Fp} (k * Fp) := by
  refine ⟨by linarith, by linarith, ⟨k * Fp, by ring, le_rfl⟩, ?_⟩
  rintro F' ⟨x, a, b⟩; linarith

example := povzetek_lepenje 150 150 0.6 392.4 (by norm_num) (by norm_num)

/-- Povzetek: komponenti teže; skupaj sestavita težo (Pitagorov izrek).
trditev: FIZ-SS-1/trenje#povzetek-komponenti
besedilo: »Na klancu: dinamična komponenta $F_\parallel = m\,g\sin\alpha$, statična $F_\perp = m\,g\cos\alpha$.« -/
theorem povzetek_komponenti (M g α : ℝ) : skal (teza M g) (navzdol α) = M * g * sin α ∧
    skal (teza M g) (vKlanec α) = M * g * cos α ∧ (M * g * sin α) ^ 2 + (M * g * cos α) ^ 2 = (M * g) ^ 2 := by
  refine ⟨(projekciji M g α).1, (projekciji M g α).2, ?_⟩
  have := sin_sq_add_cos_sq α
  linear_combination (M * g) ^ 2 * this

/-- Povzetek: zdrs pri tan α > k_l in mejni kot arctan k_l, za vsako maso (k_l ≥ 0).
trditev: FIZ-SS-1/trenje#povzetek-zdrs
besedilo: »Telo na klancu zdrsne, ko je $\tan\alpha > k_\mathrm{l}$; mejni kot $\tan\alpha_\mathrm{m} = k_\mathrm{l}$ ni odvisen od mase.« -/
theorem povzetek_zdrs (k g : ℝ) (hk : 0 ≤ k) (hg : 0 < g) : ∃ αm, 0 ≤ αm ∧ αm < π / 2 ∧ tan αm = k ∧
    ∀ M α, 0 < M → 0 ≤ α → α < π / 2 → ((¬ miruje k M g α ↔ tan α > k) ∧ (¬ miruje k M g α ↔ αm < α)) := by
  refine ⟨arctan k, arctan_nonneg.mpr hk, arctan_lt_pi_div_two k, tan_arctan k, fun M α hM a b => ?_⟩
  rw [miruje_iff k M g α hM hg a b, not_le]
  refine ⟨Iff.rfl, ?_⟩
  rw [← arctan_lt_arctan_iff, arctan_tan (by linarith [pi_pos]) b]

example := povzetek_zdrs 0.5 9.81 (by norm_num) (by norm_num)

/-- Povzetek: rezultanta in pospešek pri drsenju (2. Newtonov zakon).
trditev: FIZ-SS-1/trenje#povzetek-pospesek
besedilo: »Pri drsenju po klancu: $F_\mathrm{r} = F_\parallel - F_\mathrm{tr}$, $a = \dfrac{F_\mathrm{r}}{m}$.« -/
theorem povzetek_pospesek (Fd Ftr Fr M a : ℝ) (hM : M ≠ 0) (hR : Fr + Ftr = Fd) (newton : M * a = Fr) :
    Fr = Fd - Ftr ∧ a = Fr / M := ⟨by linarith, by rw [← newton]; field_simp⟩

example := povzetek_pospesek 9.8 6.8 3 2 1.5 (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek: ko je upor enak teži, je pospešek (odvod hitrosti v času t) nič in hitrost je stalna.
trditev: FIZ-SS-1/trenje#povzetek-koncna
besedilo: »ko je pri padanju enaka teži, telo pada s stalno **končno hitrostjo**.« -/
theorem povzetek_koncna (v a : ℝ → ℝ) (Fu Fg M : ℝ) (hM : M ≠ 0) (hv : ∀ t, HasDerivAt v (a t) t)
    (newton : ∀ t, Fg - Fu = M * a t) (enaka : Fu = Fg) : (∀ t, a t = 0) ∧ ∀ s t, v s = v t := by
  have h : ∀ t, a t = 0 := fun t => by
    have := newton t
    rw [enaka, sub_self] at this
    exact (mul_eq_zero.mp this.symm).resolve_left hM
  exact ⟨h, is_const_of_deriv_eq_zero (fun t => (hv t).differentiableAt) (fun t => by rw [(hv t).deriv, h])⟩

example := povzetek_koncna (fun _ => 5) (fun _ => 0) 800 800 80 (by norm_num) (fun t => hasDerivAt_const t 5)
  (fun _ => by norm_num) rfl

/-! ## Korak za korakom: skleda -/

/-- Skleda, 1. korak.
trditev: FIZ-SS-1/trenje#skleda-1
besedilo: »Teža: $F_\mathrm{g} = 2{,}0\,\mathrm{kg} \cdot 9{,}81\,\mathrm{m/s^2} \approx 19{,}6\,\mathrm{N}$.« -/
theorem skleda_1 : 2 * kg * g₀ = 19.62 * N ∧ |2 * kg * g₀ - 19.6 * N| < 0.05 * N := by norm_num [N, kg, cm, km, h, g₀, abs_lt]

/-- Skleda, 2. korak.
trditev: FIZ-SS-1/trenje#skleda-2
besedilo: »Razstavi jo. Vzdolž deske: $F_\parallel = 19{,}62\,\mathrm{N} \cdot \sin 30^\circ \approx 9{,}8\,\mathrm{N}$. Pravokotno: $F_\mathrm{p} = 19{,}62\,\mathrm{N} \cdot \cos 30^\circ \approx 17{,}0\,\mathrm{N}$.« -/
theorem skleda_2 : skal (teza (2 * kg) g₀) (navzdol (st 30)) = 19.62 * N * sin (st 30) ∧
    |19.62 * N * sin (st 30) - 9.8 * N| < 0.05 * N ∧ skal (teza (2 * kg) g₀) (vKlanec (st 30)) = 19.62 * N * cos (st 30) ∧
    |19.62 * N * cos (st 30) - 17 * N| < 0.05 * N := by
  obtain ⟨a, b, c, d⟩ := trideset
  refine ⟨by rw [(projekciji _ _ _).1, skleda_1.1], ?_, by rw [(projekciji _ _ _).2, skleda_1.1], ?_⟩
  · rw [a]; norm_num [N, kg, cm, km, h, g₀, abs_lt]
  · rw [b, abs_lt]; norm_num [N, kg, cm, km, h, g₀]; constructor <;> linarith

/-- Skleda, 3. korak: 16,99 N je zaokrožena pritisna sila.
trditev: FIZ-SS-1/trenje#skleda-3
besedilo: »Meja lepenja: $F_\mathrm{l,max} = 0{,}50 \cdot 16{,}99\,\mathrm{N} \approx 8{,}5\,\mathrm{N}$.« -/
theorem skleda_3 : |19.62 * N * cos (st 30) - 16.99 * N| < 0.005 * N ∧ |0.5 * (16.99 * N) - 8.5 * N| ≤ 0.05 * N := by
  obtain ⟨a, b, c, d⟩ := trideset
  constructor
  · rw [b, abs_lt]; norm_num [N, kg, cm, km, h, g₀]; constructor <;> linarith
  · norm_num [N, kg, cm, km, h, g₀, abs_le]

/-- Skleda, 4. korak: ne miruje; hitra kontrola s tangensom.
trditev: FIZ-SS-1/trenje#skleda-4
besedilo: »Primerjaj: $9{,}8\,\mathrm{N} > 8{,}5\,\mathrm{N}$, zato skleda zdrsne. (Hitra kontrola: $\tan 30^\circ \approx 0{,}58 > 0{,}50$.)« -/
theorem skleda_4 : 9.8 * N > 8.5 * N ∧ ¬ miruje 0.5 (2 * kg) g₀ (st 30) ∧ |tan (st 30) - 0.58| < 0.005 ∧ tan (st 30) > 0.5 := by
  obtain ⟨t₁, t₂⟩ := tan30
  have m := st_meje 30 (by norm_num) (by norm_num)
  refine ⟨by norm_num [N, kg, cm, km, h, g₀], ?_, by rw [abs_lt]; constructor <;> linarith, by linarith⟩
  rw [miruje_iff _ _ _ _ (by norm_num [N, kg, cm, km, h, g₀]) (by norm_num [N, kg, cm, km, h, g₀]) m.1 m.2, not_le]; linarith

/-- Skleda, 5. korak.
trditev: FIZ-SS-1/trenje#skleda-5
besedilo: »Ko drsi, velja drsno trenje: $F_\mathrm{tr} = 0{,}40 \cdot 16{,}99\,\mathrm{N} \approx 6{,}8\,\mathrm{N}$.« -/
theorem skleda_5 : |0.4 * (16.99 * N) - 6.8 * N| < 0.05 * N ∧ |0.4 * (19.62 * N * cos (st 30)) - 6.8 * N| < 0.05 * N := by
  obtain ⟨a, b, c, d⟩ := trideset
  constructor
  · norm_num [N, kg, cm, km, h, g₀, abs_lt]
  · rw [b, abs_lt]; norm_num [N, kg, cm, km, h, g₀]; constructor <;> linarith

/-- Skleda, 6. korak: tudi nezaokrožena rezultanta je približno 3,0 N.
trditev: FIZ-SS-1/trenje#skleda-6
besedilo: »Rezultanta: $F_\mathrm{r} \approx 9{,}8\,\mathrm{N} - 6{,}8\,\mathrm{N} = 3{,}0\,\mathrm{N}$.« -/
theorem skleda_6 : 9.8 * N - 6.8 * N = 3 * N ∧
    |19.62 * N * sin (st 30) - 0.4 * (19.62 * N * cos (st 30)) - 3 * N| < 0.05 * N := by
  obtain ⟨a, b, c, d⟩ := trideset
  constructor
  · norm_num [N, kg, cm, km, h, g₀]
  · rw [a, b, abs_lt]; norm_num [N, kg, cm, km, h, g₀]; constructor <;> linarith

/-- Skleda, 7. korak: pospešek iz podatkov (2. Newtonov zakon).
trditev: FIZ-SS-1/trenje#skleda-7
besedilo: »Pospešek: $a \approx \dfrac{3{,}0\,\mathrm{N}}{2{,}0\,\mathrm{kg}} = 1{,}5\,\mathrm{m/s^2}$.« -/
theorem skleda_7 (a : ℝ) (newton : 19.62 * N * sin (st 30) - 0.4 * (19.62 * N * cos (st 30)) = 2 * kg * a) :
    3 * N / (2 * kg) = 1.5 ∧ |a - 1.5| < 0.05 := by
  have h := abs_lt.mp skleda_6.2
  rw [newton] at h
  norm_num [N, kg, cm, km, h, g₀] at h ⊢
  rw [abs_lt]; constructor <;> linarith [h.1, h.2]

example := skleda_7 ((19.62 * N * sin (st 30) - 0.4 * (19.62 * N * cos (st 30))) / 2) (by norm_num [N, kg, cm, km, h, g₀]; ring)

/-- Skleda pri 20°: miruje, lepenje je enako komponenti.
trditev: FIZ-SS-1/trenje#skleda-20
besedilo: »Tedaj je $F_\parallel = 19{,}62\,\mathrm{N} \cdot \sin 20^\circ \approx 6{,}7\,\mathrm{N}$, meja lepenja pa $0{,}50 \cdot 19{,}62\,\mathrm{N} \cdot \cos 20^\circ \approx 9{,}2\,\mathrm{N}$. Ker je $6{,}7\,\mathrm{N} < 9{,}2\,\mathrm{N}$, skleda miruje. Sila lepenja je takrat $6{,}7\,\mathrm{N}$, ne $9{,}2\,\mathrm{N}$, pospeška ni« -/
theorem skleda_20 (Fl a : ℝ) (mir : skal (teza (2 * kg) g₀) (navzdol (st 20)) - Fl = 2 * kg * a) (ha : a = 0) :
    |19.62 * N * sin (st 20) - 6.7 * N| < 0.05 * N ∧ |0.5 * (19.62 * N) * cos (st 20) - 9.2 * N| < 0.05 * N ∧
    miruje 0.5 (2 * kg) g₀ (st 20) ∧ |Fl - 6.7 * N| < 0.05 * N ∧ Fl < 0.5 * (19.62 * N) * cos (st 20) := by
  have e : Fl = 19.62 * N * sin (st 20) := by
    rw [(projekciji _ _ _).1, skleda_1.1, ha] at mir; linarith
  rw [e]
  unfold miruje
  rw [(projekciji _ _ _).1, (projekciji _ _ _).2, skleda_1.1]
  simp only [abs_lt]
  norm_num [N, kg, cm, km, h, g₀]
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ?_, ⟨?_, ?_⟩, ?_⟩ <;> linarith [c20.1, c20.2, s20.1, s20.2]

example := skleda_20 _ 0 (by rw [mul_zero]; exact sub_self _) rfl

/-- Omara: manjša teža, na vodoravnih tleh manjša pritisna sila, manjši obe sili (k_l, k_tr > 0).
trditev: FIZ-SS-1/trenje#omara
besedilo: »Manjša teža pomeni manjšo pritisno silo, zato sta manjša tudi največje lepenje in trenje.« -/
theorem omara (M₁ M₂ g Fp₁ Fp₂ kl kt : ℝ) (hg : 0 < g) (hl : 0 < kl) (ht : 0 < kt) (h : M₁ * g < M₂ * g)
    (e₁ : Fp₁ - M₁ * g = 0) (e₂ : Fp₂ - M₂ * g = 0) : Fp₁ < Fp₂ ∧ kl * Fp₁ < kl * Fp₂ ∧ kt * Fp₁ < kt * Fp₂ ∧ M₁ < M₂ := by
  have e : Fp₁ < Fp₂ := by linarith
  exact ⟨e, mul_lt_mul_of_pos_left e hl, mul_lt_mul_of_pos_left e ht, (mul_lt_mul_iff_left₀ hg).mp h⟩

example := omara 1 2 10 10 20 0.4 0.3 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Preveri se -/

/-- Kviz 1: dvojna pritisna sila, dvojno trenje.
trditev: FIZ-SS-1/trenje#kviz-dvojna
besedilo: »Pritisna sila vpliva: pri loncu se je ob dvojni pritisni sili podvojilo tudi trenje.« -/
theorem kviz_dvojna (k Fp : ℝ) : k * (2 * Fp) = 2 * (k * Fp) := by ring

/-- Kviz 2: razmerje 9 N : 30 N = 0,30 je iz vodoravnega dela; vrh grafa je pri 12 N.
trditev: FIZ-SS-1/trenje#graf-030
besedilo: »Vzel si silo z vodoravnega dela, to je drsno trenje. Lepenje je vrh grafa, $12\,\mathrm{N}$.« -/
theorem graf_030 (kl : ℝ) (vrh : 12 * N = kl * (30 * N)) : 9 * N / (30 * N) = 0.3 ∧ kl ≠ 0.3 := by
  have e : kl = 0.4 := by norm_num [N, kg, cm, km, h, g₀] at vrh; linarith
  subst e; norm_num [N, kg, cm, km, h, g₀]

example := graf_030 0.4 (by norm_num [N, kg, cm, km, h, g₀])

/-- Kviz 2: obratno razmerje 30/12 = 2,5.
trditev: FIZ-SS-1/trenje#graf-25
besedilo: »Deliti moraš silo s pritisno silo, ne obratno; koeficient je navadno manjši od $1$.« -/
theorem graf_25 (kl : ℝ) (vrh : 12 * N = kl * (30 * N)) : 30 * N / (12 * N) = 2.5 ∧ kl = 12 * N / (30 * N) ∧ kl ≠ 2.5 ∧
    kl < 1 := by
  have e : kl = 0.4 := by norm_num [N, kg, cm, km, h, g₀] at vrh; linarith
  subst e; norm_num [N, kg, cm, km, h, g₀]

example := graf_25 0.4 (by norm_num [N, kg, cm, km, h, g₀])

/-- Kviz 2, izid: iz zakonov F_l,max = k_l·F_p in F_tr = k_tr·F_p.
trditev: FIZ-SS-1/trenje#graf-koeficienta
besedilo: »Klada se premakne pri vrhu grafa, $F_\mathrm{l,max} = 12\,\mathrm{N}$, zato $k_\mathrm{l} = \dfrac{12\,\mathrm{N}}{30\,\mathrm{N}} = 0{,}40$. Vodoravni del pri $9\,\mathrm{N}$ da $k_\mathrm{tr} = 0{,}30$.« -/
theorem graf_koeficienta (kl kt : ℝ) (vrh : 12 * N = kl * (30 * N)) (raven : 9 * N = kt * (30 * N)) :
    kl = 12 * N / (30 * N) ∧ kl = 0.4 ∧ kt = 0.3 := by
  have e : kl = 0.4 := by norm_num [N, kg, cm, km, h, g₀] at vrh; linarith
  have e' : kt = 0.3 := by norm_num [N, kg, cm, km, h, g₀] at raven; linarith
  subst e e'; norm_num [N, kg, cm, km, h, g₀]

example := graf_koeficienta 0.4 0.3 (by norm_num [N, kg, cm, km, h, g₀]) (by norm_num [N, kg, cm, km, h, g₀])

/-- Kviz 3: velikost teže je pri vsakem naklonu m·g; komponenti sta različni razdelitvi iste sile.
trditev: FIZ-SS-1/trenje#teza-naklon
besedilo: »Teža $m\,g$ ni odvisna od naklona; spremeni se le, kako se razdeli na komponenti.« -/
theorem teza_naklon (M g α : ℝ) (h : 0 ≤ M * g) :
    √(skal (teza M g) (navzdol α) ^ 2 + skal (teza M g) (vKlanec α) ^ 2) = M * g := by
  rw [(projekciji M g α).1, (projekciji M g α).2, (povzetek_komponenti M g α).2.2, sqrt_sq h]

example := teza_naklon 80 9.81 0.5 (by norm_num)

/-- Kviz 3, izid: komponenta raste, največje lepenje pada (naklon 0 do 90°, k_l > 0); miruje pri 25° in zdrsne pri 40°
natanko za k_l med tangensoma.
trditev: FIZ-SS-1/trenje#vzglavje
besedilo: »$F_\parallel = m\,g\sin\alpha$ z naklonom raste, $F_\mathrm{l,max} = k_\mathrm{l}\,m\,g\cos\alpha$ pada. Ko je $\tan\alpha > k_\mathrm{l}$, telo zdrsne. Torej je $k_\mathrm{l}$ med $\tan 25^\circ \approx 0{,}47$ in $\tan 40^\circ \approx 0{,}84$.« -/
theorem vzglavje (k M g : ℝ) (hM : 0 < M) (hg : 0 < g) (hk : 0 < k) :
    (∀ α β, 0 ≤ α → α < β → β ≤ π / 2 → M * g * sin α < M * g * sin β ∧ k * (M * g * cos β) < k * (M * g * cos α)) ∧
    (∀ α, 0 ≤ α → α < π / 2 → (tan α > k ↔ ¬ miruje k M g α)) ∧
    (miruje k M g (st 25) ∧ ¬ miruje k M g (st 40) ↔ tan (st 25) ≤ k ∧ k < tan (st 40)) ∧
    |tan (st 25) - 0.47| < 0.005 ∧ |tan (st 40) - 0.84| < 0.005 := by
  have m₁ := st_meje 25 (by norm_num) (by norm_num)
  have m₂ := st_meje 40 (by norm_num) (by norm_num)
  refine ⟨fun α β a b c => ?_, fun α a b => ?_, ?_, ?_, ?_⟩
  · obtain ⟨p, q, -⟩ := graf_sil k M g hk hM hg
    exact ⟨p ⟨a, by linarith⟩ ⟨by linarith, c⟩ b, q ⟨a, by linarith⟩ ⟨by linarith, c⟩ b⟩
  · rw [miruje_iff k M g α hM hg a b, not_le]
  · rw [miruje_iff k M g _ hM hg m₁.1 m₁.2, miruje_iff k M g _ hM hg m₂.1 m₂.2, not_le]
  · rw [abs_lt]; constructor <;> linarith [t25.1, t25.2]
  · rw [abs_lt]; constructor <;> linarith [t40.1, t40.2]

example := (vzglavje 0.6 80 9.81 (by norm_num) (by norm_num) (by norm_num)).1 0 1 le_rfl (by norm_num) (by linarith [pi_gt_three])
example := (vzglavje 0.6 80 9.81 (by norm_num) (by norm_num) (by norm_num)).2.1 0 le_rfl (by positivity)

/-- Kviz 4: 25/15 ≈ 1,67 je obratno razmerje; tangens naklona je h/d.
trditev: FIZ-SS-1/trenje#pizama-167
besedilo: »Delil si $d$ s $h$. Tangens naklona je nasprotna kateta ($h$) skozi priležno ($d$).« -/
theorem pizama_167 (α : ℝ) (hα : α = Complex.arg ⟨25 * cm, 15 * cm⟩) : |25 * cm / (15 * cm) - 1.67| < 0.005 ∧
    tan α = 15 * cm / (25 * cm) ∧ tan α ≠ 25 * cm / (15 * cm) := by
  have e : tan α = 15 * cm / (25 * cm) := by rw [hα, Complex.tan_arg]
  refine ⟨by norm_num [N, kg, cm, km, h, g₀, abs_lt], e, by rw [e]; norm_num [N, kg, cm, km, h, g₀]⟩

example := pizama_167 _ rfl

/-- Kviz 4: sinus je h, deljen z dolžino deske √(d² + h²) ≈ 29,2 cm, in ni enak koeficientu 0,60.
trditev: FIZ-SS-1/trenje#pizama-051
besedilo: »Izračunal si sinus, $h$ deljeno z dolžino deske. Na meji je $k_\mathrm{l} = \tan\alpha$, ne $\sin\alpha$.« -/
theorem pizama_051 (α : ℝ) (hα : α = Complex.arg ⟨25, 15⟩) : sin α = 15 / √(25 ^ 2 + 15 ^ 2) ∧ |sin α - 0.51| < 0.005 ∧
    tan α = 0.6 ∧ sin α ≠ 0.6 := by
  have n : ‖(⟨25, 15⟩ : ℂ)‖ = √(25 ^ 2 + 15 ^ 2) := by
    rw [Complex.norm_def, Complex.normSq_mk]; norm_num
  have e : sin α = 15 / √(25 ^ 2 + 15 ^ 2) := by rw [hα, Complex.sin_arg, n]
  have a : 29.15 < √(25 ^ 2 + 15 ^ 2) := by rw [lt_sqrt (by norm_num)]; norm_num
  have b : √(25 ^ 2 + 15 ^ 2) < 29.16 := by rw [sqrt_lt' (by norm_num)]; norm_num
  have c : 0 < √((25 : ℝ) ^ 2 + 15 ^ 2) := lt_trans (by norm_num) a
  have l : 0.514 < sin α := by rw [e, lt_div_iff₀ c]; linarith
  have u : sin α < 0.515 := by rw [e, div_lt_iff₀ c]; linarith
  refine ⟨e, by rw [abs_lt]; constructor <;> linarith, by rw [hα, Complex.tan_arg]; norm_num, fun h => by linarith⟩

example := pizama_051 _ rfl

/-- Kviz 4: mejni kot v stopinjah je približno 31,0; koeficient je njegov tangens, 0,60.
trditev: FIZ-SS-1/trenje#pizama-31
besedilo: »To je mejni kot v stopinjah. Koeficient je njegov tangens in nima enote.« -/
theorem pizama_31 (α : ℝ) (h₀ : 0 ≤ α) (h₁ : α < π / 2) (meja : tan α = 15 / 25) : |α * 180 / π - 31| < 0.05 ∧ tan α = 0.6 := by
  have e : tan α = 0.6 := by rw [meja]; norm_num
  refine ⟨?_, e⟩
  rw [mejni_arktan α 0.6 h₀ h₁ e]
  have := arktan_meja 30.95 31.05 0.6 (by norm_num) (by norm_num) (by norm_num) (by norm_num) t3095 t3105
  rw [abs_lt]; constructor <;> linarith

example := pizama_31 (arctan (15 / 25)) (arctan_nonneg.mpr (by norm_num)) (arctan_lt_pi_div_two _) (tan_arctan _)

/-- Kviz 4, izid: koeficient iz izmerkov; pri 30° pižama miruje.
trditev: FIZ-SS-1/trenje#pizama
besedilo: »Na meji velja $k_\mathrm{l} = \tan\alpha_\mathrm{m} = \dfrac{h}{d} = \dfrac{15\,\mathrm{cm}}{25\,\mathrm{cm}} = 0{,}60$. Ker je $0{,}60 > \tan 30^\circ \approx 0{,}58$, pižama na tej podlogi pri vzglavju $30^\circ$ še ne zdrsne.« -/
theorem pizama (k α M g : ℝ) (hM : 0 < M) (hg : 0 < g) (hα : α = Complex.arg ⟨25 * cm, 15 * cm⟩) (meja : tan α = k) :
    k = 15 * cm / (25 * cm) ∧ k = 0.6 ∧ 0.6 > tan (st 30) ∧ |tan (st 30) - 0.58| < 0.005 ∧ miruje k M g (st 30) := by
  obtain ⟨t₁, t₂⟩ := tan30
  have m := st_meje 30 (by norm_num) (by norm_num)
  have e : k = 15 * cm / (25 * cm) := by rw [← meja, hα, Complex.tan_arg]
  have e' : k = 0.6 := by rw [e]; norm_num [N, kg, cm, km, h, g₀]
  refine ⟨e, e', by linarith, by rw [abs_lt]; constructor <;> linarith, ?_⟩
  rw [miruje_iff k M g _ hM hg m.1 m.2, e']; linarith

example := pizama _ _ 1 9.81 (by norm_num) (by norm_num) rfl rfl

/-- Kviz 5: komponenta vzdolž klanca; pri naklonu 0° je nič.
trditev: FIZ-SS-1/trenje#torba-komponenta
besedilo: »Vzdolž klanca res deluje $F_\mathrm{g}\sin\alpha$: pri naklonu $0^\circ$ bi bila nič, kot mora biti.« -/
theorem torba_komponenta (M g : ℝ) : (∀ α, skal (teza M g) (navzdol α) = M * g * sin α) ∧ skal (teza M g) (navzdol (st 0)) = 0 := by
  refine ⟨fun α => (projekciji M g α).1, ?_⟩
  rw [(projekciji M g _).1]; simp [st]

/-- Kviz 5, izid iz podatkov naloge.
trditev: FIZ-SS-1/trenje#torba
besedilo: »Na klancu pritisna sila ni teža: $F_\mathrm{p} = 98{,}1\,\mathrm{N} \cdot \cos 20^\circ \approx 92{,}2\,\mathrm{N}$, zato $F_\mathrm{tr} \approx 27{,}7\,\mathrm{N}$ in $a \approx 0{,}59\,\mathrm{m/s^2}$.« -/
theorem torba (Fp Ftr a : ℝ) (mir : Fp - skal (teza (10 * kg) g₀) (vKlanec (st 20)) = 0) (zakon : Ftr = 0.3 * Fp)
    (newton : skal (teza (10 * kg) g₀) (navzdol (st 20)) - Ftr = 10 * kg * a) :
    Fp = 98.1 * N * cos (st 20) ∧ Fp ≠ 98.1 * N ∧ |Fp - 92.2 * N| < 0.05 * N ∧ |Ftr - 27.7 * N| < 0.05 * N ∧
    |a - 0.59| < 0.005 := by
  have w : 10 * kg * g₀ = 98.1 * N := by norm_num [N, kg, cm, km, h, g₀]
  have e : Fp = 98.1 * N * cos (st 20) := by rw [← w, ← (projekciji _ _ _).2]; linarith
  rw [(projekciji _ _ _).1, w, zakon, e] at newton
  rw [zakon, e]
  simp only [abs_lt]
  norm_num [N, kg, cm, km, h, g₀] at newton ⊢
  refine ⟨?_, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ?_, ?_⟩
  · intro h; linarith [c20.2]
  all_goals linarith [c20.1, c20.2, s20.1, s20.2]

example := torba _ _ ((skal (teza (10 * kg) g₀) (navzdol (st 20)) - 0.3 * skal (teza (10 * kg) g₀) (vKlanec (st 20))) / 10)
  (sub_self _) rfl (by norm_num [N, kg, cm, km, h, g₀]; ring)

/-- Kviz 6: enako veliki sili dasta rezultanto in pospešek nič; brez sile (a = 0) je hitrost stalna.
trditev: FIZ-SS-1/trenje#padalec-ravnovesje
besedilo: »če sta sili enako veliki, je rezultanta nič in hitrost se ne spreminja« -/
theorem padalec_ravnovesje (v : ℝ → ℝ) (Fu Fg M : ℝ) (hM : M ≠ 0) (newton : ∀ t, HasDerivAt v ((Fg - Fu) / M) t)
    (enaka : Fu = Fg) : Fg - Fu = 0 ∧ ∀ s t, v s = v t := by
  have e : Fg - Fu = 0 := by linarith
  have _ := hM
  exact ⟨e, is_const_of_deriv_eq_zero (fun t => (newton t).differentiableAt) (fun t => by rw [(newton t).deriv, e, zero_div])⟩

example := padalec_ravnovesje (fun _ => 55) 800 800 80 (by norm_num) (fun t => by simpa using hasDerivAt_const t (55 : ℝ)) rfl

/-- Kviz 6: upor, večji od teže: rezultanta (navzdol pozitivna) in pospešek sta negativna, kažeta navzgor.
trditev: FIZ-SS-1/trenje#padalec-navzgor
besedilo: »Če bi bil upor večji od teže, bi rezultanta kazala navzgor in padalec bi se upočasnjeval« -/
theorem padalec_navzgor (Fu Fg M a : ℝ) (hM : 0 < M) (newton : Fg - Fu = M * a) (h : Fg < Fu) : Fg - Fu < 0 ∧ a < 0 := by
  refine ⟨by linarith, ?_⟩
  by_contra hh
  have := mul_nonneg hM.le (not_lt.mp hh)
  linarith

example := padalec_navzgor 900 800 80 (-1.25) (by norm_num) (by norm_num) (by norm_num)

/-- Kviz 6, izid: pri končni hitrosti v (upor c·v² = teža) sta rezultanta in pospešek nič; z večjim c (odprto padalo) je upor
pri isti hitrosti večji in nova končna hitrost w manjša.
trditev: FIZ-SS-1/trenje#padalec
besedilo: »Upor raste s hitrostjo. Pri končni hitrosti je $F_\mathrm{u} = F_\mathrm{g}$, rezultanta in pospešek sta nič, zato pada s stalno hitrostjo. Ko odpre padalo, se presek in z njim upor povečata; padalec se upočasni do nove, manjše končne hitrosti.« -/
theorem padalec (c c' v w Fg M a : ℝ) (hM : 0 < M) (hc : 0 < c) (hcc : c < c') (hv : 0 < v)
    (newton : Fg - c * v ^ 2 = M * a) (koncna : c * v ^ 2 = Fg) (nova : c' * w ^ 2 = Fg) :
    Fg - c * v ^ 2 = 0 ∧ a = 0 ∧ c * v ^ 2 < c' * v ^ 2 ∧ w < v ∧ ∀ x, v < x → c * v ^ 2 < c * x ^ 2 := by
  have e : Fg - c * v ^ 2 = 0 := by linarith
  rw [e] at newton
  have h := odprto_padalo c c' v w Fg 1 _ (by norm_num) hc hcc hv koncna nova (one_mul _).symm
  exact ⟨e, (mul_eq_zero.mp newton.symm).resolve_left hM.ne', by linarith [h.1], h.2.2.2,
    fun x hx => (upor_hitrost c hc).2.1 v x hv.le hx⟩

example := (padalec 1 4 2 1 4 1 0 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)).2.2.2.2 3 (by norm_num)

end Evklid.Lekcije.FIZ_SS_1.Trenje
