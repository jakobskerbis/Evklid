/-
vir: content/lessons/UNI-UMFE-ET2/trifazni-sistemi.md
sha256: 11f5ac912a0e7ee69aaf3066067ac5fe94c5fdde25da2f624850ccfd814916e8
Model: veličine so realna števila v osnovnih enotah SI, enote so izpuščene; kW, kV, MVA so faktorji potenc 10, stopinje so φ·180/π. Kazalci so
kompleksna števila z normo, enako efektivni vrednosti, j = `Complex.I`; `kot θ` = e^(jθ) = 1∠θ, `val` je časovni potek kazalca. `Sis` je simetrični
sistem treh faznih napetosti (definicija lekcije), `Zvezda` in `Trikot` sta vezavi treh impedanc: Ohmov zakon za vsako impedanco, medfazna napetost je razlika
faznih, tok v vodniku pri trikotu je razlika tokov bremena (Kirchhoffov zakon), pri zvezdi je tok bremena tok v vodniku. Predpostavke so Ohmov in
Kirchhoffova zakona; faktor √3, moči, ničelni tok in stalnost trenutne moči so izpeljani. `fi` = arg(U/I), `Pm`, `Qm` sta UI cos φ in UI sin φ.
»≈« je dokazan z mejo pol enote zadnjega zapisanega mesta; kjer lekcija naprej računa z zaokroženo vrednostjo, je izid dokazan iz natančne.
Ni v Leanu: zgodba o observatoriju, zgradba generatorja in inducirana napetost, da zakoni veljajo za resnične elemente; poraba bakra in mirnost vrtenja motorja
(stalna moč pomeni stalen navor le pri stalni hitrosti); kaj je priključek ničelnega vodnika v praksi; uporaba v stroki (transformator, zagon zvezda–trikot,
razpored odjemalcev); da motor pri drugi vezavi prenese napetost; risbi z uro in s črkama; izpitna vprašanja; besedila nalog (podatki so v izrekih).
-/
module

public import Mathlib

public section

set_option linter.unusedSimpArgs false

namespace Evklid.Lekcije.UNI_UMFE_ET2.TrifazniSistemi

open Real

/-- Enotski kazalec 1∠θ. -/
noncomputable def kot (θ : ℝ) : ℂ := Complex.exp (Complex.I * θ)
/-- Časovni potek kazalca K: √2·Re(K·e^(jωt)). -/
noncomputable def val (ω : ℝ) (K : ℂ) (t : ℝ) : ℝ := √2 * (K * kot (ω * t)).re
/-- Simetrični trifazni sistem: U₂ zaostaja za U₁ za 120°, U₃ prehiteva za 120°. -/
structure Sis (U₁ U₂ U₃ : ℂ) : Prop where
  dva : U₂ = U₁ * kot (-(2 * π / 3))
  tri : U₃ = U₁ * kot (2 * π / 3)
/-- Zvezda iz treh enakih impedanc Z na faznih napetostih; tokovi bremena so tokovi v vodnikih. -/
structure Zvezda (Z U₁ U₂ U₃ I₁ I₂ I₃ : ℂ) : Prop where
  e1 : U₁ = Z * I₁
  e2 : U₂ = Z * I₂
  e3 : U₃ = Z * I₃
/-- Trikot iz treh enakih impedanc Z med vodniki; I₁, I₂, I₃ so tokovi v vodnikih. -/
structure Trikot (Z U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃ : ℂ) : Prop where
  z12 : U₁ - U₂ = Z * I₁₂
  z23 : U₂ - U₃ = Z * I₂₃
  z31 : U₃ - U₁ = Z * I₃₁
  v1 : I₁ = I₁₂ - I₃₁
  v2 : I₂ = I₂₃ - I₁₂
  v3 : I₃ = I₃₁ - I₂₃

/-! ## Pomožno: meje -/

/-- pomozno -/
theorem norm_ab (a b : ℝ) : ‖(a : ℂ) + Complex.I * (b : ℂ)‖ = √(a ^ 2 + b ^ 2) := by
  rw [mul_comm, Complex.norm_add_mul_I]
/-- pomozno -/
theorem mmn {a b c d x y : ℝ} (ha : 0 ≤ a) (hc : 0 ≤ c) (hx : a ≤ x ∧ x ≤ b) (hy : c ≤ y ∧ y ≤ d) : a * c ≤ x * y ∧ x * y ≤ b * d :=
  ⟨mul_le_mul hx.1 hy.1 hc (ha.trans hx.1), mul_le_mul hx.2 hy.2 (hc.trans hy.1) ((ha.trans hx.1).trans hx.2)⟩
/-- pomozno -/
theorem mdl {a b c d x y : ℝ} (ha : 0 ≤ a) (hc : 0 < c) (hx : a ≤ x ∧ x ≤ b) (hy : c ≤ y ∧ y ≤ d) : a / d ≤ x / y ∧ x / y ≤ b / c :=
  ⟨div_le_div₀ (ha.trans hx.1) hx.1 (hc.trans_le hy.1) hy.2, div_le_div₀ ((ha.trans hx.1).trans hx.2) hx.2 hc hy.1⟩
/-- pomozno -/
theorem mkr {a b x : ℝ} (p q : ℝ) (hx : a ≤ x ∧ x ≤ b) (hp : p ^ 2 ≤ a) (hq0 : 0 ≤ q) (hq : b ≤ q ^ 2) : p ≤ √x ∧ √x ≤ q :=
  ⟨Real.le_sqrt_of_sq_le (hp.trans hx.1), Real.sqrt_le_iff.2 ⟨hq0, hx.2.trans hq⟩⟩
/-- pomozno -/
theorem mpl {a b c d x y : ℝ} (hx : a ≤ x ∧ x ≤ b) (hy : c ≤ y ∧ y ≤ d) : a + c ≤ x + y ∧ x + y ≤ b + d :=
  ⟨add_le_add hx.1 hy.1, add_le_add hx.2 hy.2⟩
/-- pomozno -/
theorem mmi {a b c d x y : ℝ} (hx : a ≤ x ∧ x ≤ b) (hy : c ≤ y ∧ y ≤ d) : a - d ≤ x - y ∧ x - y ≤ b - c :=
  ⟨sub_le_sub hx.1 hy.2, sub_le_sub hx.2 hy.1⟩
/-- pomozno -/
theorem mto (x : ℝ) : x ≤ x ∧ x ≤ x := ⟨le_rfl, le_rfl⟩
/-- pomozno -/
theorem mpi : 3.141592 ≤ π ∧ π ≤ 3.141593 := ⟨Real.pi_gt_d6.le, Real.pi_lt_d6.le⟩
/-- Iz mej l ≤ x ≤ u sledi |x − v| < e.
pomozno -/
theorem bl {x l u v e : ℝ} (h : l ≤ x ∧ x ≤ u) (h1 : v - e < l) (h2 : u < v + e) : |x - v| < e := by
  rw [abs_lt]; constructor <;> linarith [h.1, h.2]

/-! ## Pomožno: kazalci in moči -/

/-- Fazni kot med napetostjo in tokom: argument količnika kazalcev. -/
noncomputable def fi (U Ik : ℂ) : ℝ := Complex.arg (U / Ik)
/-- Delovna moč P = U·I·cos φ. -/
noncomputable def Pm (U Ik : ℂ) : ℝ := ‖U‖ * ‖Ik‖ * cos (fi U Ik)
/-- Jalova moč Q = U·I·sin φ. -/
noncomputable def Qm (U Ik : ℂ) : ℝ := ‖U‖ * ‖Ik‖ * sin (fi U Ik)
/-- pomozno -/
theorem im_ab (a b : ℝ) : ((a : ℂ) + Complex.I * (b : ℂ)).im = b := by simp
/-- pomozno -/
theorem re_ab (a b : ℝ) : ((a : ℂ) + Complex.I * (b : ℂ)).re = a := by simp
/-- pomozno -/
theorem z_ne {R X : ℝ} (hR : 0 < R) : (R : ℂ) + Complex.I * (X : ℂ) ≠ 0 := fun h => hR.ne' (by rw [← re_ab R X, h, Complex.zero_re])
/-- Kompleksna moč ima dela P in Q.
pomozno -/
theorem kompl (U Ik : ℂ) : U * (starRingEnd ℂ) Ik = (Pm U Ik : ℂ) + Complex.I * (Qm U Ik : ℂ) := by
  rcases eq_or_ne Ik 0 with h | h
  · simp [Pm, Qm, h]
  have n := norm_ne_zero_iff.2 h
  have e : U * (starRingEnd ℂ) Ik = ((‖Ik‖ ^ 2 : ℝ) : ℂ) * (U / Ik) := by
    push_cast; rw [← Complex.mul_conj']; field_simp
  have p := Complex.norm_mul_cos_arg (U / Ik)
  have q := Complex.norm_mul_sin_arg (U / Ik)
  have m : ‖U / Ik‖ * ‖Ik‖ ^ 2 = ‖U‖ * ‖Ik‖ := by rw [norm_div]; field_simp
  rw [e]
  apply Complex.ext
  · rw [re_ab, Complex.re_ofReal_mul, ← p, Pm, ← m, fi]; ring
  · rw [im_ab, Complex.im_ofReal_mul, ← q, Qm, ← m, fi]; ring
/-- pomozno -/
theorem trik (U Ik : ℂ) : (‖U‖ * ‖Ik‖) ^ 2 = Pm U Ik ^ 2 + Qm U Ik ^ 2 := by
  unfold Pm Qm; linear_combination (-(‖U‖ * ‖Ik‖) ^ 2) * Real.sin_sq_add_cos_sq (fi U Ik)
/-- Breme z impedanco R + jX, R > 0: tok, moči in fazni kot.
pomozno -/
theorem breme {R X : ℝ} {U Ik : ℂ} (hR : 0 < R) (h : U = ((R : ℂ) + Complex.I * (X : ℂ)) * Ik) : ‖Ik‖ = ‖U‖ / √(R ^ 2 + X ^ 2) ∧ Pm U Ik = ‖Ik‖ ^ 2 * R ∧
    Qm U Ik = ‖Ik‖ ^ 2 * X ∧ (Ik ≠ 0 → cos (fi U Ik) = R / √(R ^ 2 + X ^ 2) ∧ sin (fi U Ik) = X / √(R ^ 2 + X ^ 2) ∧ fi U Ik = arctan (X / R)) := by
  have z : 0 < √(R ^ 2 + X ^ 2) := by positivity
  have k := kompl U Ik
  have e : U * (starRingEnd ℂ) Ik = ((‖Ik‖ ^ 2 * R : ℝ) : ℂ) + Complex.I * ((‖Ik‖ ^ 2 * X : ℝ) : ℂ) := by
    rw [h, mul_assoc, Complex.mul_conj']; push_cast; ring
  rw [e] at k
  have p := congrArg Complex.re k
  have q := congrArg Complex.im k
  rw [re_ab, re_ab] at p
  rw [im_ab, im_ab] at q
  refine ⟨?_, p.symm, q.symm, fun hI => ?_⟩
  · rw [eq_div_iff z.ne', h, norm_mul, norm_ab, mul_comm]
  · have a : fi U Ik = Complex.arg ((R : ℂ) + Complex.I * (X : ℂ)) := by rw [fi, h, mul_div_cancel_right₀ _ hI]
    have c : cos (fi U Ik) = R / √(R ^ 2 + X ^ 2) := by rw [a, Complex.cos_arg (z_ne hR), re_ab, norm_ab]
    have s : sin (fi U Ik) = X / √(R ^ 2 + X ^ 2) := by rw [a, Complex.sin_arg, im_ab, norm_ab]
    refine ⟨c, s, ?_⟩
    have b : |fi U Ik| < π / 2 := by rw [a, Complex.abs_arg_lt_pi_div_two_iff, re_ab]; exact Or.inl hR
    rw [abs_lt] at b
    rw [← Real.arctan_tan b.1 b.2, Real.tan_eq_sin_div_cos, s, c]; congr 1; field_simp
/-- pomozno -/
theorem cos_v {φ c : ℝ} (hs : 0 ≤ sin φ) (h : cos φ = c) : sin φ = √(1 - c ^ 2) := by
  rw [eq_comm, Real.sqrt_eq_iff_mul_self_eq (by rw [← h]; nlinarith [Real.sin_sq_add_cos_sq φ]) hs, ← h]; nlinarith [Real.sin_sq_add_cos_sq φ]
/-- Meji y − y³/3 ≤ arctan y ≤ y − y³/3 + y⁵/5 za 0 ≤ y < 1.
pomozno -/
theorem atn {y : ℝ} (h0 : 0 ≤ y) (h1 : y < 1) : y - y ^ 3 / 3 ≤ arctan y ∧ arctan y ≤ y - y ^ 3 / 3 + y ^ 5 / 5 := by
  have hs := Real.hasSum_arctan (x := y) (by rw [Real.norm_eq_abs, abs_lt]; constructor <;> linarith); have ht := hs.tendsto_sum_nat
  simp only [mul_div_assoc] at ht; have hfa : Antitone (fun i : ℕ => y ^ (2 * i + 1) / ((2 * i + 1 : ℕ) : ℝ)) := by
    refine antitone_nat_of_succ_le (fun i => ?_)
    apply div_le_div₀ (pow_nonneg h0 _) (pow_le_pow_of_le_one h0 h1.le (by omega)) (by positivity)
    exact_mod_cast (by omega : 2 * i + 1 ≤ 2 * (i + 1) + 1)
  have a := hfa.alternating_series_le_tendsto ht 1
  have b := hfa.tendsto_le_alternating_series ht 1
  norm_num [Finset.sum_range_succ] at a b
  constructor <;> linarith
/-- arctan x = 45° + arctan((x − 1)/(x + 1)) za x > 0.
pomozno -/
theorem at45 {x : ℝ} (hx : 0 < x) : arctan x = π / 4 + arctan ((x - 1) / (x + 1)) := by
  have h : 1 * ((x - 1) / (x + 1)) < 1 := by rw [one_mul, div_lt_one (by linarith)]; linarith
  rw [← Real.arctan_one, Real.arctan_add h]; congr 1; field_simp; ring
/-- Stopinje za x ≥ 1: meji a ≤ (x − 1)/(x + 1) ≤ b.
pomozno -/
theorem stv {x a b d e : ℝ} (ha : 0 ≤ a) (hb : b < 1) (hx : 0 < x) (h : a ≤ (x - 1) / (x + 1) ∧ (x - 1) / (x + 1) ≤ b) (he : 0 ≤ d - e)
    (h1 : (d - e) * 3.1416 / 180 < a - a ^ 3 / 3) (h2 : b - b ^ 3 / 3 + b ^ 5 / 5 < (d + e) * 3.1415 / 180) (h3 : 0 ≤ d + e) : |arctan x * 180 / π - (45 + d)| < e := by
  have p := mpi
  have l := (atn ha ((h.1.trans h.2).trans_lt hb)).1.trans (Real.arctan_le_arctan_iff.2 h.1)
  have u := (Real.arctan_le_arctan_iff.2 h.2).trans (atn (ha.trans (h.1.trans h.2)) hb).2
  have q := Real.pi_pos
  rw [at45 hx, show (π / 4 + arctan ((x - 1) / (x + 1))) * 180 / π - (45 + d) = (arctan ((x - 1) / (x + 1)) * 180 - d * π) / π by field_simp; ring,
    abs_lt, lt_div_iff₀ q, div_lt_iff₀ q]
  constructor <;> nlinarith [p.1, p.2]
/-- Stopinje za 0 < x ≤ 1: meji a ≤ (1 − x)/(1 + x) ≤ b.
pomozno -/
theorem stm {x a b d e : ℝ} (ha : 0 ≤ a) (hb : b < 1) (hx : 0 < x) (h : a ≤ (1 - x) / (1 + x) ∧ (1 - x) / (1 + x) ≤ b) (he : 0 ≤ d - e)
    (h1 : (d - e) * 3.1416 / 180 < a - a ^ 3 / 3) (h2 : b - b ^ 3 / 3 + b ^ 5 / 5 < (d + e) * 3.1415 / 180) (h3 : 0 ≤ d + e) : |arctan x * 180 / π - (45 - d)| < e := by
  have k := stv (x := 1 / x) ha hb (by positivity) (by
    rw [show (1 / x - 1) / (1 / x + 1) = (1 - x) / (1 + x) by field_simp]; exact h) he h1 h2 h3
  have q := Real.pi_pos
  rw [one_div, Real.arctan_inv_of_pos hx] at k
  rw [abs_lt] at k ⊢
  rw [show (π / 2 - arctan x) * 180 / π - (45 + d) = -(arctan x * 180 / π - (45 - d)) by field_simp; ring] at k
  constructor <;> linarith [k.1, k.2]

/-! ## Pomožno: zasuki za 120° in 30° -/

/-- pomozno -/
theorem kot_add (a b : ℝ) : kot (a + b) = kot a * kot b := by unfold kot; rw [← Complex.exp_add]; push_cast; ring_nf
/-- pomozno -/
theorem kot_norm (a : ℝ) : ‖kot a‖ = 1 := by unfold kot; rw [mul_comm, Complex.norm_exp_ofReal_mul_I]
/-- pomozno -/
theorem kot_ne (a : ℝ) : kot a ≠ 0 := Complex.exp_ne_zero _
/-- pomozno -/
theorem kot_ab (a : ℝ) : kot a = (cos a : ℂ) + Complex.I * (sin a : ℂ) := by
  unfold kot; rw [mul_comm, Complex.exp_mul_I, ← Complex.ofReal_cos, ← Complex.ofReal_sin, mul_comm Complex.I]
/-- pomozno -/
theorem kot_arg {a : ℝ} (h1 : -π < a) (h2 : a ≤ π) : Complex.arg (kot a) = a := by
  unfold kot; rw [mul_comm, Complex.arg_exp_mul_I, toIocMod_eq_self]; constructor <;> linarith
/-- pomozno -/
theorem kot0 : kot 0 = 1 := by simp [kot]
/-- pomozno -/
theorem cs120 : cos (2 * π / 3) = -(1 / 2) ∧ sin (2 * π / 3) = √3 / 2 := by
  rw [show 2 * π / 3 = π - π / 3 by ring, Real.cos_pi_sub, Real.sin_pi_sub, Real.cos_pi_div_three, Real.sin_pi_div_three]; exact ⟨rfl, rfl⟩
/-- pomozno -/
theorem km : kot (-(2 * π / 3)) = ((-(1 / 2) : ℝ) : ℂ) + Complex.I * ((-(√3 / 2) : ℝ) : ℂ) := by rw [kot_ab, Real.cos_neg, Real.sin_neg, cs120.1, cs120.2]
/-- pomozno -/
theorem kp : kot (2 * π / 3) = ((-(1 / 2) : ℝ) : ℂ) + Complex.I * ((√3 / 2 : ℝ) : ℂ) := by rw [kot_ab, cs120.1, cs120.2]
/-- pomozno -/
theorem k30 : kot (π / 6) = ((√3 / 2 : ℝ) : ℂ) + Complex.I * ((1 / 2 : ℝ) : ℂ) := by rw [kot_ab, Real.cos_pi_div_six, Real.sin_pi_div_six]
/-- pomozno -/
theorem k30m : kot (-(π / 6)) = ((√3 / 2 : ℝ) : ℂ) + Complex.I * ((-(1 / 2) : ℝ) : ℂ) := by rw [kot_ab, Real.cos_neg, Real.sin_neg, Real.cos_pi_div_six, Real.sin_pi_div_six]
/-- pomozno -/
theorem q3 : √3 * √3 = 3 := Real.mul_self_sqrt (by norm_num)
/-- pomozno -/
theorem q3c : (√3 : ℂ) * (√3 : ℂ) = 3 := by exact_mod_cast q3
/-- pomozno -/
theorem vsota0 : 1 + kot (-(2 * π / 3)) + kot (2 * π / 3) = 0 := by rw [km, kp]; push_cast; ring
/-- pomozno -/
theorem raz30 : 1 - kot (-(2 * π / 3)) = (√3 : ℂ) * kot (π / 6) := by rw [km, k30]; push_cast; linear_combination (-1 / 2 : ℂ) * q3c
/-- pomozno -/
theorem raz30m : 1 - kot (2 * π / 3) = (√3 : ℂ) * kot (-(π / 6)) := by rw [kp, k30m]; push_cast; linear_combination (-1 / 2 : ℂ) * q3c
/-- pomozno -/
theorem mp1 : kot (-(2 * π / 3)) * kot (2 * π / 3) = 1 := by rw [← kot_add, neg_add_cancel, kot0]
/-- pomozno -/
theorem mm : kot (-(2 * π / 3)) * kot (-(2 * π / 3)) = kot (2 * π / 3) := by
  linear_combination kot (-(2 * π / 3)) * vsota0 - mp1 - vsota0
/-- pomozno -/
theorem nr3 : ‖(√3 : ℂ)‖ = √3 := by rw [Complex.norm_real, Real.norm_of_nonneg (Real.sqrt_nonneg _)]
/-- pomozno -/
theorem r3 : 1.73205 ≤ √3 ∧ √3 ≤ 1.7320509 := mkr _ _ (mto _) (by norm_num) (by norm_num) (by norm_num)
/-- pomozno -/
theorem p3 : 0 < √(3 : ℝ) := Real.sqrt_pos.2 (by norm_num)
/-- Medfazne napetosti simetričnega sistema.
pomozno -/
theorem sis {U₁ U₂ U₃ : ℂ} (h : Sis U₁ U₂ U₃) : U₁ - U₂ = (√3 : ℂ) * kot (π / 6) * U₁ ∧ U₂ - U₃ = (U₁ - U₂) * kot (-(2 * π / 3)) ∧ U₃ - U₁ = (U₁ - U₂) * kot (2 * π / 3) ∧
    ‖U₁ - U₂‖ = √3 * ‖U₁‖ ∧ ‖U₂‖ = ‖U₁‖ ∧ ‖U₃‖ = ‖U₁‖ ∧ U₁ + U₂ + U₃ = 0 ∧ ‖U₂ - U₃‖ = ‖U₁ - U₂‖ ∧ ‖U₃ - U₁‖ = ‖U₁ - U₂‖ := by
  have a : U₁ - U₂ = (√3 : ℂ) * kot (π / 6) * U₁ := by rw [h.dva]; linear_combination U₁ * raz30
  have b : U₂ - U₃ = (U₁ - U₂) * kot (-(2 * π / 3)) := by rw [h.dva, h.tri]; linear_combination U₁ * mm
  have c : U₃ - U₁ = (U₁ - U₂) * kot (2 * π / 3) := by rw [h.dva, h.tri]; linear_combination U₁ * mp1
  exact ⟨a, b, c, by rw [a, norm_mul, norm_mul, nr3, kot_norm, mul_one], by rw [h.dva, norm_mul, kot_norm, mul_one], by rw [h.tri, norm_mul, kot_norm, mul_one],
    by rw [h.dva, h.tri]; linear_combination U₁ * vsota0, by rw [b, norm_mul, kot_norm, mul_one], by rw [c, norm_mul, kot_norm, mul_one]⟩
/-- pomozno -/
theorem sis_je (U : ℂ) : Sis U (U * kot (-(2 * π / 3))) (U * kot (2 * π / 3)) := ⟨rfl, rfl⟩
/-- pomozno -/
theorem fi_Z {Z Ik : ℂ} (hI : Ik ≠ 0) : fi (Z * Ik) Ik = Complex.arg Z := by rw [fi, mul_div_cancel_right₀ _ hI]
/-- Moč ene impedance.
pomozno -/
theorem moc_Z {Z Ik : ℂ} (hI : Ik ≠ 0) : Pm (Z * Ik) Ik = ‖Z * Ik‖ * ‖Ik‖ * cos (Complex.arg Z) ∧ Qm (Z * Ik) Ik = ‖Z * Ik‖ * ‖Ik‖ * sin (Complex.arg Z) := by
  rw [Pm, Qm, fi_Z hI]; exact ⟨rfl, rfl⟩
/-- Zvezda na simetričnem sistemu.
pomozno -/
theorem zv {Z U₁ U₂ U₃ I₁ I₂ I₃ : ℂ} (hU : U₁ ≠ 0) (s : Sis U₁ U₂ U₃) (h : Zvezda Z U₁ U₂ U₃ I₁ I₂ I₃) : Z ≠ 0 ∧ I₁ ≠ 0 ∧ Sis I₁ I₂ I₃ ∧ ‖I₁‖ = ‖U₁‖ / ‖Z‖ ∧ ‖I₂‖ = ‖I₁‖ ∧ ‖I₃‖ = ‖I₁‖ ∧
    fi U₁ I₁ = Complex.arg Z ∧ (Pm U₁ I₁ = ‖U₁‖ * ‖I₁‖ * cos (Complex.arg Z) ∧ Pm U₂ I₂ = Pm U₁ I₁ ∧ Pm U₃ I₃ = Pm U₁ I₁) ∧
      (Qm U₁ I₁ = ‖U₁‖ * ‖I₁‖ * sin (Complex.arg Z) ∧ Qm U₂ I₂ = Qm U₁ I₁ ∧ Qm U₃ I₃ = Qm U₁ I₁) := by
  have z : Z ≠ 0 := fun e => hU (by rw [h.e1, e, zero_mul])
  have i : I₁ ≠ 0 := fun e => hU (by rw [h.e1, e, mul_zero])
  have t : Sis I₁ I₂ I₃ := ⟨mul_left_cancel₀ z (by rw [← h.e2, s.dva, h.e1]; ring), mul_left_cancel₀ z (by rw [← h.e3, s.tri, h.e1]; ring)⟩
  have k := sis t
  have m := sis s
  have i2 : I₂ ≠ 0 := by rw [t.dva]; exact mul_ne_zero i (kot_ne _)
  have i3 : I₃ ≠ 0 := by rw [t.tri]; exact mul_ne_zero i (kot_ne _)
  have a := moc_Z (Z := Z) i
  have b := moc_Z (Z := Z) i2
  have c := moc_Z (Z := Z) i3
  rw [← h.e1] at a
  rw [← h.e2, m.2.2.2.2.1, k.2.2.2.2.1] at b
  rw [← h.e3, m.2.2.2.2.2.1, k.2.2.2.2.2.1] at c
  exact ⟨z, i, t, by rw [h.e1, norm_mul]; field_simp, k.2.2.2.2.1, k.2.2.2.2.2.1, by rw [h.e1, fi_Z i], ⟨a.1, b.1.trans a.1.symm, c.1.trans a.1.symm⟩, a.2, b.2.trans a.2.symm, c.2.trans a.2.symm⟩
/-- Trikot na simetričnem sistemu; v vodniku teče tok 3U/Z.
pomozno -/
theorem tr {Z U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃ : ℂ} (hU : U₁ ≠ 0) (s : Sis U₁ U₂ U₃) (h : Trikot Z U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃) : Z ≠ 0 ∧ I₁₂ ≠ 0 ∧ ‖I₁₂‖ = ‖U₁ - U₂‖ / ‖Z‖ ∧
    ‖I₂₃‖ = ‖I₁₂‖ ∧ ‖I₃₁‖ = ‖I₁₂‖ ∧ I₁ = (√3 : ℂ) * kot (-(π / 6)) * I₁₂ ∧ ‖I₁‖ = √3 * ‖I₁₂‖ ∧ Sis I₁ I₂ I₃ ∧ (Z * I₁ = 3 * U₁ ∧ Z * I₂ = 3 * U₂ ∧ Z * I₃ = 3 * U₃) ∧
      fi (U₁ - U₂) I₁₂ = Complex.arg Z ∧ (Pm (U₁ - U₂) I₁₂ = ‖U₁ - U₂‖ * ‖I₁₂‖ * cos (Complex.arg Z) ∧ Pm (U₂ - U₃) I₂₃ = Pm (U₁ - U₂) I₁₂ ∧ Pm (U₃ - U₁) I₃₁ = Pm (U₁ - U₂) I₁₂) ∧
        (Qm (U₁ - U₂) I₁₂ = ‖U₁ - U₂‖ * ‖I₁₂‖ * sin (Complex.arg Z) ∧ Qm (U₂ - U₃) I₂₃ = Qm (U₁ - U₂) I₁₂ ∧ Qm (U₃ - U₁) I₃₁ = Qm (U₁ - U₂) I₁₂) := by
  have m := sis s
  have d : U₁ - U₂ ≠ 0 := by rw [← norm_pos_iff, m.2.2.2.1]; exact mul_pos p3 (norm_pos_iff.2 hU)
  have z : Z ≠ 0 := fun e => d (by rw [h.z12, e, zero_mul])
  have i : I₁₂ ≠ 0 := fun e => d (by rw [h.z12, e, mul_zero])
  have t : Sis I₁₂ I₂₃ I₃₁ := ⟨mul_left_cancel₀ z (by rw [← h.z23, m.2.1, h.z12]; ring), mul_left_cancel₀ z (by rw [← h.z31, m.2.2.1, h.z12]; ring)⟩
  have k := sis t
  have i2 : I₂₃ ≠ 0 := by rw [t.dva]; exact mul_ne_zero i (kot_ne _)
  have i3 : I₃₁ ≠ 0 := by rw [t.tri]; exact mul_ne_zero i (kot_ne _)
  have a := moc_Z (Z := Z) i
  have b := moc_Z (Z := Z) i2
  have c := moc_Z (Z := Z) i3
  rw [← h.z12] at a
  rw [← h.z23, m.2.2.2.2.2.2.2.1, k.2.2.2.2.1] at b
  rw [← h.z31, m.2.2.2.2.2.2.2.2, k.2.2.2.2.2.1] at c
  have w : I₁ = (√3 : ℂ) * kot (-(π / 6)) * I₁₂ := by rw [h.v1, t.tri]; linear_combination I₁₂ * raz30m
  have x := m.2.2.2.2.2.2.1
  have e1 : Z * I₁ = 3 * U₁ := by rw [h.v1, mul_sub, ← h.z12, ← h.z31]; linear_combination -x
  have e2 : Z * I₂ = 3 * U₂ := by rw [h.v2, mul_sub, ← h.z23, ← h.z12]; linear_combination -x
  have e3 : Z * I₃ = 3 * U₃ := by rw [h.v3, mul_sub, ← h.z31, ← h.z23]; linear_combination -x
  exact ⟨z, i, by rw [h.z12, norm_mul]; field_simp, k.2.2.2.2.1, k.2.2.2.2.2.1, w, by rw [w, norm_mul, norm_mul, nr3, kot_norm, mul_one],
    ⟨mul_left_cancel₀ z (by rw [e2, ← mul_assoc, e1, s.dva]; ring), mul_left_cancel₀ z (by rw [e3, ← mul_assoc, e1, s.tri]; ring)⟩, ⟨e1, e2, e3⟩, by rw [h.z12, fi_Z i],
    ⟨a.1, b.1.trans a.1.symm, c.1.trans a.1.symm⟩, a.2, b.2.trans a.2.symm, c.2.trans a.2.symm⟩
/-- pomozno -/
theorem zv_je {Z : ℂ} (hZ : Z ≠ 0) (U : ℂ) : Zvezda Z U (U * kot (-(2 * π / 3))) (U * kot (2 * π / 3)) (U / Z) (U * kot (-(2 * π / 3)) / Z) (U * kot (2 * π / 3) / Z) :=
  ⟨(mul_div_cancel₀ _ hZ).symm, (mul_div_cancel₀ _ hZ).symm, (mul_div_cancel₀ _ hZ).symm⟩
/-- pomozno -/
theorem tr_je {Z : ℂ} (hZ : Z ≠ 0) (U₁ U₂ U₃ : ℂ) : Trikot Z U₁ U₂ U₃ ((U₁ - U₂) / Z) ((U₂ - U₃) / Z) ((U₃ - U₁) / Z) ((U₁ - U₂) / Z - (U₃ - U₁) / Z) ((U₂ - U₃) / Z - (U₁ - U₂) / Z)
    ((U₃ - U₁) / Z - (U₂ - U₃) / Z) := ⟨(mul_div_cancel₀ _ hZ).symm, (mul_div_cancel₀ _ hZ).symm, (mul_div_cancel₀ _ hZ).symm, rfl, rfl, rfl⟩

/-! ## Razlaga -/
/-- Enofazni krog: trenutna moč niha z dvojno frekvenco okoli UI cos φ; dvakrat v periodi (razmik π/ω) pade na UI(cos φ − 1) ≤ 0, pri cos φ < 1 pod nič.
trditev: UNI-UMFE-ET2/trifazni-sistemi#en-vir
besedilo: »Trenutna moč pa niha z dvojno frekvenco: v vsaki periodi dvakrat pade, pri induktivnem ali kapacitivnem bremenu celo pod nič« -/
theorem en_vir {U Ik ω φ : ℝ} (hU : 0 < U) (hI : 0 < Ik) (hω : 0 < ω) :
    (∀ t, √2 * U * cos (ω * t) * (√2 * Ik * cos (ω * t - φ)) = U * Ik * cos φ + U * Ik * cos (2 * ω * t - φ)) ∧
      (∀ t : ℝ, cos (2 * ω * (t + π / ω) - φ) = cos (2 * ω * t - φ)) ∧ U * Ik * cos φ + U * Ik * cos (2 * ω * ((π + φ) / (2 * ω)) - φ) = U * Ik * (cos φ - 1) ∧
        U * Ik * (cos φ - 1) ≤ 0 ∧ (cos φ ≠ 1 → U * Ik * (cos φ - 1) < 0) := by
  refine ⟨fun t => ?_, fun t => ?_, ?_, ?_, fun h => ?_⟩
  · have a := Real.cos_sub (ω * t) (ω * t - φ)
    have b := Real.cos_add (ω * t) (ω * t - φ)
    rw [show ω * t - (ω * t - φ) = φ by ring] at a
    rw [show ω * t + (ω * t - φ) = 2 * ω * t - φ by ring] at b
    rw [a, b]; linear_combination (U * Ik * cos (ω * t) * cos (ω * t - φ)) * Real.mul_self_sqrt (by norm_num : (0 : ℝ) ≤ 2)
  · rw [show 2 * ω * (t + π / ω) - φ = 2 * ω * t - φ + 2 * π by field_simp; ring, Real.cos_add_two_pi]
  · rw [show 2 * ω * ((π + φ) / (2 * ω)) - φ = π by field_simp; ring, Real.cos_pi]; ring
  · exact mul_nonpos_of_nonneg_of_nonpos (by positivity) (by linarith [Real.cos_le_one φ])
  · exact mul_neg_of_pos_of_neg (by positivity) (by linarith [lt_of_le_of_ne (Real.cos_le_one φ) h])
example := (en_vir (φ := π) one_pos one_pos one_pos).2.2.2.2 (by rw [Real.cos_pi]; norm_num)

/-- Časovni potek kazalca U∠θ.
pomozno -/
theorem val_kot (ω U θ t : ℝ) : val ω (U * kot θ) t = √2 * U * cos (ω * t + θ) := by
  rw [val, mul_assoc, ← kot_add, Complex.re_ofReal_mul, kot_ab, re_ab, add_comm θ]; ring
/-- trditev: UNI-UMFE-ET2/trifazni-sistemi#prva-faza
besedilo: »$$\underline{U}_1 = U_{\mathrm{f}} \angle 0^\circ$$« -/
theorem prva_faza (ω U t : ℝ) : val ω (U * kot 0) t = √2 * U * cos (ω * t) ∧ (U : ℂ) * kot 0 = U := ⟨by rw [val_kot, add_zero], by rw [kot0, mul_one]⟩
/-- Druga faza je prva, zakasnjena za tretjino periode T = 2π/ω.
trditev: UNI-UMFE-ET2/trifazni-sistemi#druga-faza
besedilo: »$$\underline{U}_2 = U_{\mathrm{f}} \angle -120^\circ$$« -/
theorem druga_faza {ω : ℝ} (hω : 0 < ω) {U : ℝ} (hU : 0 ≤ U) (t : ℝ) : val ω (U * kot (-(2 * π / 3))) t = √2 * U * cos (ω * t - 2 * π / 3) ∧
    val ω (U * kot (-(2 * π / 3))) t = val ω U (t - 2 * π / ω / 3) ∧ ‖(U : ℂ) * kot (-(2 * π / 3))‖ = U := by
  have e := val_kot ω U 0 (t - 2 * π / ω / 3)
  rw [kot0, mul_one, add_zero, show ω * (t - 2 * π / ω / 3) = ω * t - 2 * π / 3 by field_simp] at e
  exact ⟨by rw [val_kot]; rfl, by rw [val_kot, e]; rfl, by rw [norm_mul, kot_norm, mul_one, Complex.norm_real, Real.norm_of_nonneg hU]⟩
example := druga_faza one_pos zero_le_one 1
/-- Tretja faza je prva, prehitena za tretjino periode.
trditev: UNI-UMFE-ET2/trifazni-sistemi#tretja-faza
besedilo: »$$\underline{U}_3 = U_{\mathrm{f}} \angle 120^\circ$$« -/
theorem tretja_faza {ω : ℝ} (hω : 0 < ω) {U : ℝ} (hU : 0 ≤ U) (t : ℝ) : val ω (U * kot (2 * π / 3)) t = √2 * U * cos (ω * t + 2 * π / 3) ∧
    val ω (U * kot (2 * π / 3)) t = val ω U (t + 2 * π / ω / 3) ∧ ‖(U : ℂ) * kot (2 * π / 3)‖ = U := by
  have e := val_kot ω U 0 (t + 2 * π / ω / 3)
  rw [kot0, mul_one, add_zero, show ω * (t + 2 * π / ω / 3) = ω * t + 2 * π / 3 by field_simp] at e
  exact ⟨val_kot _ _ _ _, by rw [val_kot, e], by rw [norm_mul, kot_norm, mul_one, Complex.norm_real, Real.norm_of_nonneg hU]⟩
example := tretja_faza one_pos zero_le_one 1

/-- Vsota kazalcev je nič, zato tudi vsota napetosti v vsakem trenutku.
trditev: UNI-UMFE-ET2/trifazni-sistemi#vsota-nic
besedilo: »$$\underline{U}_1 + \underline{U}_2 + \underline{U}_3 = 0$$« -/
theorem vsota_nic {U₁ U₂ U₃ : ℂ} (h : Sis U₁ U₂ U₃) : U₁ + U₂ + U₃ = 0 ∧ ∀ ω t, val ω U₁ t + val ω U₂ t + val ω U₃ t = 0 := by
  have s := (sis h).2.2.2.2.2.2.1
  refine ⟨s, fun ω t => ?_⟩
  have : val ω U₁ t + val ω U₂ t + val ω U₃ t = √2 * ((U₁ + U₂ + U₃) * kot (ω * t)).re := by simp only [val, add_mul, Complex.add_re]; ring
  rw [this, s, zero_mul, Complex.zero_re, mul_zero]
example := vsota_nic (sis_je 1)

/-- Medfazna napetost je razlika kazalcev (kot med njima 120°), dolga 2U cos 30°, ne vsota velikosti.
trditev: UNI-UMFE-ET2/trifazni-sistemi#medfazna-razlika
besedilo: »Medfazna napetost je *razlika* kazalcev $\underline{U}_{12} = \underline{U}_1 - \underline{U}_2$, ne vsota njunih velikosti. Kazalca oklepata $120^\circ$. Razlika je osnovnica enakokrakega trikotnika s krakoma $U_{\mathrm{f}}$ in kotom $120^\circ$ med njima. Njena dolžina je $2 U_{\mathrm{f}} \cos 30^\circ$« -/
theorem medfazna_razlika {U₁ U₂ U₃ : ℂ} (hU : U₁ ≠ 0) (h : Sis U₁ U₂ U₃) : ‖U₁ - U₂‖ = 2 * ‖U₁‖ * cos (30 * π / 180) ∧ ‖U₂‖ = ‖U₁‖ ∧ ‖U₁ - U₂‖ ≠ ‖U₁‖ + ‖U₂‖ ∧ fi U₂ U₁ = -(120 * π / 180) := by
  have s := sis h
  have n := norm_pos_iff.2 hU
  have p := Real.pi_pos
  refine ⟨?_, s.2.2.2.2.1, ?_, ?_⟩
  · rw [s.2.2.2.1, show 30 * π / 180 = π / 6 by ring, Real.cos_pi_div_six]; ring
  · rw [s.2.2.2.1, s.2.2.2.2.1]; nlinarith [r3.2]
  · rw [fi, h.dva, mul_div_cancel_left₀ _ hU, kot_arg (by linarith) (by linarith)]; ring
example := medfazna_razlika one_ne_zero (sis_je 1)

/-- Vse tri medfazne napetosti so √3-krat večje od fazne.
trditev: UNI-UMFE-ET2/trifazni-sistemi#koren-tri
besedilo: »$$U_{\mathrm{m}} = \sqrt{3}\, U_{\mathrm{f}}$$« -/
theorem koren_tri {U₁ U₂ U₃ : ℂ} (h : Sis U₁ U₂ U₃) : ‖U₁ - U₂‖ = √3 * ‖U₁‖ ∧ ‖U₂ - U₃‖ = √3 * ‖U₁‖ ∧ ‖U₃ - U₁‖ = √3 * ‖U₁‖ := by
  have s := sis h
  exact ⟨s.2.2.2.1, s.2.2.2.2.2.2.2.1.trans s.2.2.2.1, s.2.2.2.2.2.2.2.2.trans s.2.2.2.1⟩
example := koren_tri (sis_je 1)

/-- trditev: UNI-UMFE-ET2/trifazni-sistemi#nase-omrezje
besedilo: »$\sqrt{3} \cdot 230\,\mathrm{V} \approx 398\,\mathrm{V}$« -/
theorem nase_omrezje : |√3 * 230 - 398| < 0.5 := bl (mmn (by norm_num) (by norm_num) r3 (mto (230 : ℝ))) (by norm_num) (by norm_num)

/-- Razlika kazalcev enake dolžine z zamikom θ meri 2U natanko pri cos θ = −1 (nasprotno usmerjena); pri 120° je √3·U ≈ 1,73·U.
trditev: UNI-UMFE-ET2/trifazni-sistemi#nasprotna-kazalca
besedilo: »Razlika dveh enako dolgih kazalcev je $2 U_{\mathrm{f}}$ le, če sta zamaknjena za $180^\circ$. Pri $120^\circ$ je razlika krajša, $\sqrt{3}\,U_{\mathrm{f}} \approx 1{,}73\, U_{\mathrm{f}}$.« -/
theorem nasprotna {U : ℝ} (hU : 0 < U) : (∀ θ, ‖(U : ℂ) - U * kot θ‖ = 2 * U ↔ cos θ = -1) ∧ ‖(U : ℂ) - U * kot (-(2 * π / 3))‖ = √3 * U ∧ √3 * U < 2 * U ∧ |√3 - 1.73| < 0.005 := by
  refine ⟨fun θ => ?_, ?_, by nlinarith [r3.2], bl r3 (by norm_num) (by norm_num)⟩
  · have e : ‖(U : ℂ) - U * kot θ‖ = √((U * (1 - cos θ)) ^ 2 + (-(U * sin θ)) ^ 2) := by rw [← norm_ab, kot_ab]; push_cast; ring_nf
    have s := Real.sin_sq_add_cos_sq θ
    have f : (U * (1 - cos θ)) ^ 2 + (-(U * sin θ)) ^ 2 = U ^ 2 * (2 - 2 * cos θ) := by linear_combination U ^ 2 * s
    rw [e, f, Real.sqrt_eq_iff_mul_self_eq (mul_nonneg (by positivity) (by linarith [Real.cos_le_one θ])) (by positivity)]
    constructor
    · intro h
      have : U ^ 2 * (2 + 2 * cos θ) = 0 := by linarith
      linarith [(mul_eq_zero.1 this).resolve_left (by positivity)]
    · intro h; rw [h]; ring
  · have := (sis (sis_je U)).2.2.2.1
    rwa [Complex.norm_real, Real.norm_of_nonneg hU.le] at this
example := nasprotna one_pos

/-- Zvezda brez ničelnega vodnika: vsota tokov je nič, zato je zvezdišče bremena na potencialu zvezdišča vira; s simetričnim bremenom je ničelni tok nič.
trditev: UNI-UMFE-ET2/trifazni-sistemi#nicelni-tok
besedilo: »Nič. Trije tokovi so enako veliki in zamaknjeni za $120^\circ$, tako kot napetosti, zato je njihova vsota nič. Simetrično breme, na primer motor, zato ničelnega vodnika ne potrebuje.« -/
theorem nicelni_tok {Z U₁ U₂ U₃ I₁ I₂ I₃ : ℂ} (hU : U₁ ≠ 0) (s : Sis U₁ U₂ U₃) (h : Zvezda Z U₁ U₂ U₃ I₁ I₂ I₃) : I₁ + I₂ + I₃ = 0 ∧ ‖I₂‖ = ‖I₁‖ ∧ ‖I₃‖ = ‖I₁‖ ∧
    ∀ V J₁ J₂ J₃ : ℂ, U₁ - V = Z * J₁ → U₂ - V = Z * J₂ → U₃ - V = Z * J₃ → J₁ + J₂ + J₃ = 0 → V = 0 ∧ J₁ = I₁ ∧ J₂ = I₂ ∧ J₃ = I₃ := by
  have k := zv hU s h
  refine ⟨(sis k.2.2.1).2.2.2.2.2.2.1, k.2.2.2.2.1, k.2.2.2.2.2.1, fun V J₁ J₂ J₃ a b c d => ?_⟩
  have v : V = 0 := by
    have : (3 : ℂ) * V = 0 := by linear_combination (sis s).2.2.2.2.2.2.1 - a - b - c - Z * d
    simpa using this
  rw [v, sub_zero] at a b c
  exact ⟨v, mul_left_cancel₀ k.1 (a.symm.trans h.e1), mul_left_cancel₀ k.1 (b.symm.trans h.e2), mul_left_cancel₀ k.1 (c.symm.trans h.e3)⟩
example := nicelni_tok one_ne_zero (sis_je 1) (zv_je one_ne_zero 1)
example := (nicelni_tok one_ne_zero (sis_je 1) (zv_je one_ne_zero 1)).2.2.2 0 _ _ _ (by rw [sub_zero]; exact (zv_je one_ne_zero 1).e1) (by rw [sub_zero]; exact (zv_je one_ne_zero 1).e2)
  (by rw [sub_zero]; exact (zv_je one_ne_zero 1).e3) (nicelni_tok one_ne_zero (sis_je 1) (zv_je one_ne_zero 1)).1

/-- Trikot: breme je na medfazni napetosti, tok v vodniku je razlika tokov bremena in √3-krat večji.
trditev: UNI-UMFE-ET2/trifazni-sistemi#trikot
besedilo: »Vsaka impedanca je med dvema faznima vodnikoma, zvezdišča in ničle ni. Z $U_{\mathrm{f}}$ tudi tu označimo napetost na eni fazi bremena, ta pa je zdaj kar medfazna: $U_{\mathrm{f}} = U_{\mathrm{m}}$. Tok v vodniku pa je razlika dveh tokov bremena ($\underline{I}_{12}$ teče skozi impedanco med vodnikoma 1 in 2), na primer $\underline{I}_1 = \underline{I}_{12} - \underline{I}_{31}$. Z istim trikotnikom kot pri napetostih dobiš $I_{\mathrm{v}} = \sqrt{3}\, I_{\mathrm{f}}$.« -/
theorem trikot {Z U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃ : ℂ} (hU : U₁ ≠ 0) (s : Sis U₁ U₂ U₃) (h : Trikot Z U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃) : ‖Z * I₁₂‖ = ‖U₁ - U₂‖ ∧ I₁ = I₁₂ - I₃₁ ∧
    ‖I₁‖ = √3 * ‖I₁₂‖ ∧ ‖I₂‖ = √3 * ‖I₂₃‖ ∧ ‖I₃‖ = √3 * ‖I₃₁‖ ∧ I₁ + I₂ + I₃ = 0 := by
  have k := tr hU s h
  have t := sis k.2.2.2.2.2.2.2.1
  exact ⟨by rw [h.z12], h.v1, k.2.2.2.2.2.2.1, by rw [t.2.2.2.2.1, k.2.2.2.1, k.2.2.2.2.2.2.1], by rw [t.2.2.2.2.2.1, k.2.2.2.2.1, k.2.2.2.2.2.2.1], t.2.2.2.2.2.2.1⟩
example := trikot one_ne_zero (sis_je 1) (tr_je one_ne_zero _ _ _)

/-- Vrstica tabele: tok v vodniku pri zvezdi (tok bremena U/Z) in pri trikotu.
trditev: UNI-UMFE-ET2/trifazni-sistemi#tok-v-vodniku
besedilo: »| tok v vodniku | $I_{\mathrm{v}} = I_{\mathrm{f}}$ | $I_{\mathrm{v}} = \sqrt{3}\, I_{\mathrm{f}}$ |« -/
theorem tok_v_vodniku {Z U₁ U₂ U₃ F₁ F₂ F₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃ : ℂ} (hU : U₁ ≠ 0) (s : Sis U₁ U₂ U₃) (z : Zvezda Z U₁ U₂ U₃ F₁ F₂ F₃) (h : Trikot Z U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃) :
    ‖F₁‖ = ‖U₁‖ / ‖Z‖ ∧ ‖I₁‖ = √3 * ‖I₁₂‖ ∧ ‖I₁₂‖ = ‖U₁ - U₂‖ / ‖Z‖ := ⟨(zv hU s z).2.2.2.1, (tr hU s h).2.2.2.2.2.2.1, (tr hU s h).2.2.1⟩
example := tok_v_vodniku one_ne_zero (sis_je 1) (zv_je one_ne_zero 1) (tr_je one_ne_zero _ _ _)

/-- Delovna moč simetričnega bremena: vsota treh enakih fazni moči, za zvezdo in trikot.
trditev: UNI-UMFE-ET2/trifazni-sistemi#moc-fazno
besedilo: »$$P = 3\, U_{\mathrm{f}} I_{\mathrm{f}} \cos\varphi$$« -/
theorem moc_fazno {Z U₁ U₂ U₃ F₁ F₂ F₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃ : ℂ} (hU : U₁ ≠ 0) (s : Sis U₁ U₂ U₃) (z : Zvezda Z U₁ U₂ U₃ F₁ F₂ F₃) (h : Trikot Z U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃) :
    Pm U₁ F₁ + Pm U₂ F₂ + Pm U₃ F₃ = 3 * ‖U₁‖ * ‖F₁‖ * cos (Complex.arg Z) ∧
      Pm (U₁ - U₂) I₁₂ + Pm (U₂ - U₃) I₂₃ + Pm (U₃ - U₁) I₃₁ = 3 * ‖U₁ - U₂‖ * ‖I₁₂‖ * cos (Complex.arg Z) := by
  have a := (zv hU s z).2.2.2.2.2.2.2.1
  have b := (tr hU s h).2.2.2.2.2.2.2.2.2.2.1
  exact ⟨by rw [a.2.1, a.2.2, a.1]; ring, by rw [b.2.1, b.2.2, b.1]; ring⟩
example := moc_fazno one_ne_zero (sis_je 1) (zv_je one_ne_zero 1) (tr_je one_ne_zero _ _ _)

/-- Isti izraz z medfazno napetostjo in tokom v vodniku za obe vezavi.
trditev: UNI-UMFE-ET2/trifazni-sistemi#moc-medfazno
besedilo: »$$P = \sqrt{3}\, U_{\mathrm{m}} I_{\mathrm{v}} \cos\varphi$$« -/
theorem moc_medfazno {Z U₁ U₂ U₃ F₁ F₂ F₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃ : ℂ} (hU : U₁ ≠ 0) (s : Sis U₁ U₂ U₃) (z : Zvezda Z U₁ U₂ U₃ F₁ F₂ F₃) (h : Trikot Z U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃) :
    Pm U₁ F₁ + Pm U₂ F₂ + Pm U₃ F₃ = √3 * ‖U₁ - U₂‖ * ‖F₁‖ * cos (Complex.arg Z) ∧
      Pm (U₁ - U₂) I₁₂ + Pm (U₂ - U₃) I₂₃ + Pm (U₃ - U₁) I₃₁ = √3 * ‖U₁ - U₂‖ * ‖I₁‖ * cos (Complex.arg Z) := by
  have k := moc_fazno hU s z h
  rw [k.1, k.2, (sis s).2.2.2.1, (tr hU s h).2.2.2.2.2.2.1]
  exact ⟨by linear_combination (-(‖U₁‖ * ‖F₁‖ * cos (Complex.arg Z))) * q3, by linear_combination (-(√3 * ‖U₁‖ * ‖I₁₂‖ * cos (Complex.arg Z))) * q3⟩
example := moc_medfazno one_ne_zero (sis_je 1) (zv_je one_ne_zero 1) (tr_je one_ne_zero _ _ _)

/-- trditev: UNI-UMFE-ET2/trifazni-sistemi#vstavljanje
besedilo: »Pri zvezdi na primer vstaviš $U_{\mathrm{f}} = U_{\mathrm{m}}/\sqrt{3}$ in $I_{\mathrm{f}} = I_{\mathrm{v}}$, ker je $3/\sqrt{3} = \sqrt{3}$. Pri trikotu se $\sqrt{3}$ skrajša pri toku.« -/
theorem vstavljanje {Uf If Um Iv c : ℝ} : 3 / √3 = √3 ∧ (Uf = Um / √3 → If = Iv → 3 * Uf * If * c = √3 * Um * Iv * c) ∧ (Uf = Um → Iv = √3 * If → 3 * Uf * If * c = √3 * Um * Iv * c) := by
  have e : 3 / √3 = √3 := by rw [div_eq_iff p3.ne', q3]
  refine ⟨e, fun a b => ?_, fun a b => ?_⟩
  · rw [a, b]; linear_combination (Um * Iv * c) * e
  · rw [a, b]; linear_combination (-(Um * If * c)) * q3
example := (vstavljanje (Uf := 1 / √3) (If := 1) (Um := 1) (Iv := 1) (c := 1)).2.1 rfl rfl
example := (vstavljanje (Uf := 1) (If := 1) (Um := 1) (Iv := √3) (c := 1)).2.2 rfl (by rw [mul_one])

/-- Jalova in navidezna moč; φ je kot impedance in kot med fazno napetostjo in faznim tokom.
trditev: UNI-UMFE-ET2/trifazni-sistemi#jalova-navidezna
besedilo: »Podobno sta jalova moč $Q = \sqrt{3}\, U_{\mathrm{m}} I_{\mathrm{v}} \sin\varphi$ in navidezna moč $S = \sqrt{3}\, U_{\mathrm{m}} I_{\mathrm{v}}$. Kot $\varphi$ je tudi tu kot impedance ene faze bremena. To je kot med fazno napetostjo in faznim tokom, ne med $U_{\mathrm{m}}$ in $I_{\mathrm{v}}$.« -/
theorem jalova_navidezna {Z U₁ U₂ U₃ F₁ F₂ F₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃ : ℂ} (hU : U₁ ≠ 0) (s : Sis U₁ U₂ U₃) (z : Zvezda Z U₁ U₂ U₃ F₁ F₂ F₃) (h : Trikot Z U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃) :
    Qm U₁ F₁ + Qm U₂ F₂ + Qm U₃ F₃ = √3 * ‖U₁ - U₂‖ * ‖F₁‖ * sin (Complex.arg Z) ∧ Qm (U₁ - U₂) I₁₂ + Qm (U₂ - U₃) I₂₃ + Qm (U₃ - U₁) I₃₁ = √3 * ‖U₁ - U₂‖ * ‖I₁‖ * sin (Complex.arg Z) ∧
      ‖U₁‖ * ‖F₁‖ + ‖U₂‖ * ‖F₂‖ + ‖U₃‖ * ‖F₃‖ = √3 * ‖U₁ - U₂‖ * ‖F₁‖ ∧ fi U₁ F₁ = Complex.arg Z ∧ fi (U₁ - U₂) I₁₂ = Complex.arg Z := by
  have a := zv hU s z
  have b := tr hU s h
  have m := sis s
  obtain ⟨a1, a2, a3⟩ := a.2.2.2.2.2.2.2.2
  obtain ⟨b1, b2, b3⟩ := b.2.2.2.2.2.2.2.2.2.2.2
  refine ⟨?_, ?_, ?_, a.2.2.2.2.2.2.1, b.2.2.2.2.2.2.2.2.2.1⟩
  · rw [a2, a3, a1, m.2.2.2.1]; linear_combination (-(‖U₁‖ * ‖F₁‖ * sin (Complex.arg Z))) * q3
  · rw [b2, b3, b1, b.2.2.2.2.2.2.1]; linear_combination (-(‖U₁ - U₂‖ * ‖I₁₂‖ * sin (Complex.arg Z))) * q3
  · rw [m.2.2.2.2.1, m.2.2.2.2.2.1, a.2.2.2.2.1, a.2.2.2.2.2.1, m.2.2.2.1]; linear_combination (-(‖U₁‖ * ‖F₁‖)) * q3
example := jalova_navidezna one_ne_zero (sis_je 1) (zv_je one_ne_zero 1) (tr_je one_ne_zero _ _ _)

/-- Trenutna napetost faze k = 0, 1, 2. -/
noncomputable def uk (U ω : ℝ) (k : ℕ) (t : ℝ) : ℝ := √2 * U * cos (ω * t - k * (2 * π / 3))
/-- Trenutni tok faze k. -/
noncomputable def ik (Ik ω φ : ℝ) (k : ℕ) (t : ℝ) : ℝ := √2 * Ik * cos (ω * t - k * (2 * π / 3) - φ)
/-- Moč faze k v lekciji (k·240° = k·4π/3).
trditev: UNI-UMFE-ET2/trifazni-sistemi#moc-faze
besedilo: »$$u_k i_k = U_{\mathrm{f}} I_{\mathrm{f}} \left[\cos\varphi + \cos(2\omega t - k \cdot 240^\circ - \varphi)\right]$$« -/
theorem moc_faze (U Ik ω φ : ℝ) (k : ℕ) (t : ℝ) : uk U ω k t * ik Ik ω φ k t = U * Ik * (cos φ + cos (2 * ω * t - k * (4 * π / 3) - φ)) := by
  have a := Real.cos_sub (ω * t - k * (2 * π / 3)) (ω * t - k * (2 * π / 3) - φ)
  have b := Real.cos_add (ω * t - k * (2 * π / 3)) (ω * t - k * (2 * π / 3) - φ)
  rw [show ω * t - k * (2 * π / 3) - (ω * t - k * (2 * π / 3) - φ) = φ by ring] at a
  rw [show ω * t - k * (2 * π / 3) + (ω * t - k * (2 * π / 3) - φ) = 2 * ω * t - k * (4 * π / 3) - φ by ring] at b
  rw [uk, ik, a, b]; linear_combination (U * Ik * cos (ω * t - k * (2 * π / 3)) * cos (ω * t - k * (2 * π / 3) - φ)) * Real.mul_self_sqrt (by norm_num : (0 : ℝ) ≤ 2)
/-- Kosinusi z zamiki 0°, 240°, 480° ≡ 120° se seštejejo v nič.
pomozno -/
theorem tri_cos (x : ℝ) : cos x + cos (x - 4 * π / 3) + cos (x - 2 * (4 * π / 3)) = 0 ∧ cos (x - 2 * (4 * π / 3)) = cos (x - 2 * π / 3) := by
  have b : cos (x - 2 * (4 * π / 3)) = cos (x - 2 * π / 3) := by rw [← Real.cos_add_two_pi (x - 2 * (4 * π / 3))]; congr 1; ring
  have a : cos (x - 4 * π / 3) = cos (x + 2 * π / 3) := by rw [← Real.cos_add_two_pi (x - 4 * π / 3)]; congr 1; ring
  refine ⟨?_, b⟩
  rw [b, a, Real.cos_add, Real.cos_sub, cs120.1]; ring
/-- Vsota treh trenutnih moči je stalna, 3UI cos φ; zato je nihajoči del nič.
trditev: UNI-UMFE-ET2/trifazni-sistemi#stalna-moc
besedilo: »Trenutne moči treh faz se seštejejo v *stalno* vrednost, $p(t) = P$« -/
theorem stalna_moc (U Ik ω φ t : ℝ) : uk U ω 0 t * ik Ik ω φ 0 t + uk U ω 1 t * ik Ik ω φ 1 t + uk U ω 2 t * ik Ik ω φ 2 t = 3 * U * Ik * cos φ := by
  have k := (tri_cos (2 * ω * t - φ)).1
  rw [moc_faze, moc_faze, moc_faze]
  rw [show 2 * ω * t - φ - 4 * π / 3 = 2 * ω * t - (1 : ℕ) * (4 * π / 3) - φ by push_cast; ring, show 2 * ω * t - φ - 2 * (4 * π / 3) = 2 * ω * t - (2 : ℕ) * (4 * π / 3) - φ by push_cast; ring,
    show 2 * ω * t - φ = 2 * ω * t - (0 : ℕ) * (4 * π / 3) - φ by push_cast; ring] at k
  linear_combination U * Ik * k

/-! ## Rešeni primeri -/
/-- Omrežje z medfazno napetostjo 400 V. -/
structure Om (U₁ U₂ U₃ : ℂ) : Prop where
  sis : Sis U₁ U₂ U₃
  nap : ‖U₁ - U₂‖ = 400
/-- pomozno -/
theorem om {U₁ U₂ U₃ : ℂ} (h : Om U₁ U₂ U₃) : ‖U₁‖ = 400 / √3 ∧ (230.94005 ≤ ‖U₁‖ ∧ ‖U₁‖ ≤ 230.941) ∧ U₁ ≠ 0 ∧ ‖U₁‖ ^ 2 = 160000 / 3 := by
  have e : ‖U₁‖ = 400 / √3 := by rw [eq_div_iff p3.ne', mul_comm, ← (Evklid.Lekcije.UNI_UMFE_ET2.TrifazniSistemi.sis h.sis).2.2.2.1, h.nap]
  have b : 230.94005 ≤ ‖U₁‖ ∧ ‖U₁‖ ≤ 230.941 := by
    rw [e]; have := mdl (by norm_num) (by norm_num) (mto (400 : ℝ)) r3
    exact ⟨le_trans (by norm_num) this.1, this.2.trans (by norm_num)⟩
  exact ⟨e, b, norm_pos_iff.1 (by linarith [b.1]), by rw [e, div_pow, Real.sq_sqrt (by norm_num)]; norm_num⟩
/-- pomozno -/
theorem om_je : ∃ U₁ U₂ U₃ : ℂ, Om U₁ U₂ U₃ := by
  refine ⟨((400 / √3 : ℝ) : ℂ), _, _, sis_je _, ?_⟩
  rw [(sis (sis_je _)).2.2.2.1, Complex.norm_real, Real.norm_of_nonneg (by positivity)]; field_simp
/-- Kot pozitivne upornosti je 0.
pomozno -/
theorem arg_R {R : ℝ} (hR : 0 < R) : Complex.arg (R : ℂ) = 0 ∧ ‖(R : ℂ)‖ = R ∧ (R : ℂ) ≠ 0 :=
  ⟨Complex.arg_ofReal_of_nonneg hR.le, by rw [Complex.norm_real, Real.norm_of_nonneg hR.le], by exact_mod_cast hR.ne'⟩
/-- Impedanca r∠θ.
pomozno -/
theorem arg_rk {r θ : ℝ} (hr : 0 < r) (h1 : -π < θ) (h2 : θ ≤ π) : Complex.arg (r * kot θ) = θ ∧ ‖(r : ℂ) * kot θ‖ = r ∧ (r : ℂ) * kot θ ≠ 0 :=
  ⟨by rw [Complex.arg_real_mul _ hr, kot_arg h1 h2], by rw [norm_mul, kot_norm, mul_one, (arg_R hr).2.1], mul_ne_zero (arg_R hr).2.2 (kot_ne _)⟩
/-- Induktivna impedanca z danim faktorjem moči.
pomozno -/
theorem z_je {r c : ℝ} (hr : 0 < r) (h1 : 0 ≤ c) (h2 : c ≤ 1) : ∃ Z : ℂ, Z ≠ 0 ∧ ‖Z‖ = r ∧ cos (Complex.arg Z) = c ∧ 0 ≤ sin (Complex.arg Z) := by
  have k := arg_rk hr (by linarith [Real.arccos_nonneg c, Real.pi_pos]) (Real.arccos_le_pi c)
  exact ⟨_, k.2.2, k.2.1, by rw [k.1, Real.cos_arccos (by linarith) h2], by rw [k.1]; exact Real.sin_nonneg_of_nonneg_of_le_pi (Real.arccos_nonneg c) (Real.arccos_le_pi c)⟩

/-- Obrazci za tri enake upore R v zvezdi.
trditev: UNI-UMFE-ET2/trifazni-sistemi#obrazci-zvezda
besedilo: »$U_{\mathrm{f}} = \dfrac{U_{\mathrm{m}}}{\sqrt{3}}$, $I_{\mathrm{v}} = I_{\mathrm{f}} = \dfrac{U_{\mathrm{f}}}{R}$, $P = 3\, U_{\mathrm{f}} I_{\mathrm{f}} \cos\varphi$« -/
theorem obrazci_zvezda {R : ℝ} {U₁ U₂ U₃ I₁ I₂ I₃ : ℂ} (hR : 0 < R) (hU : U₁ ≠ 0) (s : Sis U₁ U₂ U₃) (h : Zvezda R U₁ U₂ U₃ I₁ I₂ I₃) : ‖U₁‖ = ‖U₁ - U₂‖ / √3 ∧ ‖I₁‖ = ‖U₁‖ / R ∧
    Pm U₁ I₁ + Pm U₂ I₂ + Pm U₃ I₃ = 3 * ‖U₁‖ * ‖I₁‖ * cos (fi U₁ I₁) ∧ cos (fi U₁ I₁) = 1 := by
  have k := zv hU s h
  have a := arg_R hR
  refine ⟨by rw [(sis s).2.2.2.1, mul_div_cancel_left₀ _ p3.ne'], by rw [k.2.2.2.1, a.2.1], ?_, by rw [k.2.2.2.2.2.2.1, a.1, Real.cos_zero]⟩
  rw [k.2.2.2.2.2.2.2.1.2.1, k.2.2.2.2.2.2.2.1.2.2, Pm]; ring
example := obrazci_zvezda (R := 1) one_pos one_ne_zero (sis_je 1) (zv_je (arg_R one_pos).2.2 1)
/-- Grelnik 40 Ω v zvezdi.
pomozno -/
theorem g1 {U₁ U₂ U₃ I₁ I₂ I₃ : ℂ} (o : Om U₁ U₂ U₃) (h : Zvezda (40 : ℝ) U₁ U₂ U₃ I₁ I₂ I₃) : ‖I₁‖ = ‖U₁‖ / 40 ∧ (5.773501 ≤ ‖I₁‖ ∧ ‖I₁‖ ≤ 5.7736) ∧ Pm U₁ I₁ + Pm U₂ I₂ + Pm U₃ I₃ = 3 * ‖U₁‖ * ‖I₁‖ ∧
    Pm U₁ I₁ + Pm U₂ I₂ + Pm U₃ I₃ = 4000 := by
  have u := om o
  have k := obrazci_zvezda (by norm_num) u.2.2.1 o.sis h
  have p : Pm U₁ I₁ + Pm U₂ I₂ + Pm U₃ I₃ = 3 * ‖U₁‖ * ‖I₁‖ := by rw [k.2.2.1, k.2.2.2, mul_one]
  exact ⟨k.2.1, by rw [k.2.1]; constructor <;> linarith [u.2.1.1, u.2.1.2], p, by rw [p, k.2.1]; linear_combination (3 / 40 : ℝ) * u.2.2.2⟩
/-- trditev: UNI-UMFE-ET2/trifazni-sistemi#p1-napetost
besedilo: »V zvezdi vsak upor dobi fazno napetost: $U_{\mathrm{f}} = \dfrac{400\,\mathrm{V}}{\sqrt{3}} \approx 230{,}94\,\mathrm{V}$.« -/
theorem p1_napetost {U₁ U₂ U₃ : ℂ} (o : Om U₁ U₂ U₃) : ‖U₁‖ = 400 / √3 ∧ |‖U₁‖ - 230.94| < 0.005 := ⟨(om o).1, bl (om o).2.1 (by norm_num) (by norm_num)⟩
example : ∃ U : ℂ, |‖U‖ - 230.94| < 0.005 := by obtain ⟨U₁, U₂, U₃, o⟩ := om_je; exact ⟨U₁, (p1_napetost o).2⟩
/-- pomozno -/
theorem g1_je : ∃ U₁ U₂ U₃ I₁ I₂ I₃ : ℂ, Om U₁ U₂ U₃ ∧ Zvezda (40 : ℝ) U₁ U₂ U₃ I₁ I₂ I₃ := by
  obtain ⟨U₁, U₂, U₃, o⟩ := om_je
  have n := (arg_R (R := 40) (by norm_num)).2.2
  exact ⟨U₁, U₂, U₃, U₁ / (40 : ℝ), U₂ / (40 : ℝ), U₃ / (40 : ℝ), o, (mul_div_cancel₀ _ n).symm, (mul_div_cancel₀ _ n).symm, (mul_div_cancel₀ _ n).symm⟩
/-- trditev: UNI-UMFE-ET2/trifazni-sistemi#p1-tok
besedilo: »Tok skozi upor je hkrati tok v vodniku: $I_{\mathrm{f}} = \dfrac{230{,}94\,\mathrm{V}}{40\,\Omega} \approx 5{,}774\,\mathrm{A}$.« -/
theorem p1_tok {U₁ U₂ U₃ I₁ I₂ I₃ : ℂ} (o : Om U₁ U₂ U₃) (h : Zvezda (40 : ℝ) U₁ U₂ U₃ I₁ I₂ I₃) : ‖I₁‖ = ‖U₁‖ / 40 ∧ |‖I₁‖ - 5.774| < 0.0005 ∧ |230.94 / 40 - (5.774 : ℝ)| ≤ 0.0005 :=
  ⟨(g1 o h).1, by have := (g1 o h).2.1; rw [abs_lt]; constructor <;> linarith [this.1, this.2], by norm_num [abs_le]⟩
example : ∃ I : ℂ, |‖I‖ - 5.774| < 0.0005 := by obtain ⟨U₁, U₂, U₃, I₁, I₂, I₃, o, h⟩ := g1_je; exact ⟨I₁, (p1_tok o h).2.1⟩
/-- trditev: UNI-UMFE-ET2/trifazni-sistemi#p1-moc
besedilo: »Moč treh faz: $P = 3 \cdot 230{,}94\,\mathrm{V} \cdot 5{,}774\,\mathrm{A} \approx 4000\,\mathrm{W}$.« -/
theorem p1_moc {U₁ U₂ U₃ I₁ I₂ I₃ : ℂ} (o : Om U₁ U₂ U₃) (h : Zvezda (40 : ℝ) U₁ U₂ U₃ I₁ I₂ I₃) : Pm U₁ I₁ + Pm U₂ I₂ + Pm U₃ I₃ = 3 * ‖U₁‖ * ‖I₁‖ ∧ Pm U₁ I₁ + Pm U₂ I₂ + Pm U₃ I₃ = 4000 ∧
    |3 * 230.94 * 5.774 - (4000 : ℝ)| < 0.5 := ⟨(g1 o h).2.2.1, (g1 o h).2.2.2, by norm_num [abs_lt]⟩
example : ∃ U₁ U₂ U₃ I₁ I₂ I₃ : ℂ, Pm U₁ I₁ + Pm U₂ I₂ + Pm U₃ I₃ = 4000 := by obtain ⟨U₁, U₂, U₃, I₁, I₂, I₃, o, h⟩ := g1_je; exact ⟨_, _, _, _, _, _, (p1_moc o h).2.1⟩
/-- trditev: UNI-UMFE-ET2/trifazni-sistemi#p1-kontrola
besedilo: »Kontrola z medfaznimi vrednostmi: $\sqrt{3} \cdot 400\,\mathrm{V} \cdot 5{,}774\,\mathrm{A} \approx 4000\,\mathrm{W}$.« -/
theorem p1_kontrola {U₁ U₂ U₃ I₁ I₂ I₃ : ℂ} (o : Om U₁ U₂ U₃) (h : Zvezda (40 : ℝ) U₁ U₂ U₃ I₁ I₂ I₃) : √3 * 400 * ‖I₁‖ = 4000 ∧ |√3 * 400 * 5.774 - 4000| < 0.5 :=
  ⟨by rw [(g1 o h).1, (om o).1]; field_simp; norm_num, bl (mmn (by norm_num) (by norm_num) (mmn (by norm_num) (by norm_num) r3 (mto (400 : ℝ))) (mto (5.774 : ℝ))) (by norm_num) (by norm_num)⟩
example : ∃ I : ℂ, √3 * 400 * ‖I‖ = 4000 := by obtain ⟨U₁, U₂, U₃, I₁, I₂, I₃, o, h⟩ := g1_je; exact ⟨I₁, (p1_kontrola o h).1⟩
/-- trditev: UNI-UMFE-ET2/trifazni-sistemi#p1-odgovor
besedilo: »Odgovor: na vsakem uporu je približno $231\,\mathrm{V}$, v vsakem vodniku teče $5{,}77\,\mathrm{A}$, grelnik ima moč $4\,\mathrm{kW}$.« -/
theorem p1_odgovor {U₁ U₂ U₃ I₁ I₂ I₃ : ℂ} (o : Om U₁ U₂ U₃) (h : Zvezda (40 : ℝ) U₁ U₂ U₃ I₁ I₂ I₃) : |‖U₁‖ - 231| < 0.5 ∧ |‖I₁‖ - 5.77| < 0.005 ∧ ‖I₂‖ = ‖I₁‖ ∧ ‖I₃‖ = ‖I₁‖ ∧
    Pm U₁ I₁ + Pm U₂ I₂ + Pm U₃ I₃ = 4 * 10 ^ 3 := by
  have k := zv (om o).2.2.1 o.sis h
  exact ⟨bl (om o).2.1 (by norm_num) (by norm_num), bl (g1 o h).2.1 (by norm_num) (by norm_num), k.2.2.2.2.1, k.2.2.2.2.2.1, by rw [(g1 o h).2.2.2]; norm_num⟩
example : ∃ I : ℂ, |‖I‖ - 5.77| < 0.005 := by obtain ⟨U₁, U₂, U₃, I₁, I₂, I₃, o, h⟩ := g1_je; exact ⟨I₁, (p1_odgovor o h).2.1⟩

/-- Obrazci za tri enake upore R v trikotu.
trditev: UNI-UMFE-ET2/trifazni-sistemi#obrazci-trikot
besedilo: »$U_{\mathrm{f}} = U_{\mathrm{m}}$, $I_{\mathrm{f}} = \dfrac{U_{\mathrm{f}}}{R}$, $I_{\mathrm{v}} = \sqrt{3}\, I_{\mathrm{f}}$, $P = 3\, U_{\mathrm{f}} I_{\mathrm{f}}$« -/
theorem obrazci_trikot {R : ℝ} {U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃ : ℂ} (hR : 0 < R) (hU : U₁ ≠ 0) (s : Sis U₁ U₂ U₃) (h : Trikot R U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃) : ‖(R : ℂ) * I₁₂‖ = ‖U₁ - U₂‖ ∧
    ‖I₁₂‖ = ‖U₁ - U₂‖ / R ∧ ‖I₁‖ = √3 * ‖I₁₂‖ ∧ Pm (U₁ - U₂) I₁₂ + Pm (U₂ - U₃) I₂₃ + Pm (U₃ - U₁) I₃₁ = 3 * ‖U₁ - U₂‖ * ‖I₁₂‖ := by
  have k := tr hU s h
  have a := arg_R hR
  obtain ⟨b1, b2, b3⟩ := k.2.2.2.2.2.2.2.2.2.2.1
  refine ⟨by rw [h.z12], by rw [k.2.2.1, a.2.1], k.2.2.2.2.2.2.1, ?_⟩
  rw [b2, b3, b1, a.1, Real.cos_zero]; ring
example := obrazci_trikot (R := 1) one_pos one_ne_zero (sis_je 1) (tr_je (arg_R one_pos).2.2 _ _ _)
/-- pomozno -/
theorem g2 {U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃ : ℂ} (o : Om U₁ U₂ U₃) (h : Trikot (40 : ℝ) U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃) : ‖I₁₂‖ = 10 ∧ ‖I₁‖ = √3 * 10 ∧
    Pm (U₁ - U₂) I₁₂ + Pm (U₂ - U₃) I₂₃ + Pm (U₃ - U₁) I₃₁ = 12000 := by
  have k := obrazci_trikot (by norm_num) (om o).2.2.1 o.sis h
  have i : ‖I₁₂‖ = 10 := by rw [k.2.1, o.nap]; norm_num
  exact ⟨i, by rw [k.2.2.1, i], by rw [k.2.2.2, o.nap, i]; norm_num⟩
/-- pomozno -/
theorem g2_je : ∃ U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃ : ℂ, Om U₁ U₂ U₃ ∧ Trikot (40 : ℝ) U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃ := by
  obtain ⟨U₁, U₂, U₃, o⟩ := om_je
  exact ⟨U₁, U₂, U₃, _, _, _, _, _, _, o, tr_je (arg_R (by norm_num)).2.2 U₁ U₂ U₃⟩
/-- Napetost na uporu 40·I₁₂ je medfazna.
trditev: UNI-UMFE-ET2/trifazni-sistemi#p2-napetost
besedilo: »V trikotu je vsak upor med dvema faznima vodnikoma, zato je $U_{\mathrm{f}} = 400\,\mathrm{V}$.« -/
theorem p2_napetost {U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃ : ℂ} (o : Om U₁ U₂ U₃) (h : Trikot (40 : ℝ) U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃) : ‖((40 : ℝ) : ℂ) * I₁₂‖ = 400 := by rw [← h.z12, o.nap]
example : ∃ I : ℂ, ‖((40 : ℝ) : ℂ) * I‖ = 400 := by obtain ⟨_, _, _, I, _, _, _, _, _, o, h⟩ := g2_je; exact ⟨I, p2_napetost o h⟩
/-- trditev: UNI-UMFE-ET2/trifazni-sistemi#p2-tok
besedilo: »Tok skozi upor: $I_{\mathrm{f}} = \dfrac{400\,\mathrm{V}}{40\,\Omega} = 10\,\mathrm{A}$.« -/
theorem p2_tok {U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃ : ℂ} (o : Om U₁ U₂ U₃) (h : Trikot (40 : ℝ) U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃) : ‖I₁₂‖ = 400 / 40 ∧ (400 : ℝ) / 40 = 10 := ⟨by rw [(g2 o h).1]; norm_num, by norm_num⟩
example : ∃ I : ℂ, ‖I‖ = 400 / 40 := by obtain ⟨_, _, _, I, _, _, _, _, _, o, h⟩ := g2_je; exact ⟨I, (p2_tok o h).1⟩
/-- trditev: UNI-UMFE-ET2/trifazni-sistemi#p2-vodnik
besedilo: »Tok v vodniku je razlika dveh faznih tokov: $I_{\mathrm{v}} = \sqrt{3} \cdot 10\,\mathrm{A} \approx 17{,}32\,\mathrm{A}$.« -/
theorem p2_vodnik {U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃ : ℂ} (o : Om U₁ U₂ U₃) (h : Trikot (40 : ℝ) U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃) : I₁ = I₁₂ - I₃₁ ∧ ‖I₁‖ = √3 * 10 ∧ |‖I₁‖ - 17.32| < 0.005 :=
  ⟨h.v1, (g2 o h).2.1, by rw [(g2 o h).2.1]; exact bl (mmn (by norm_num) (by norm_num) r3 (mto (10 : ℝ))) (by norm_num) (by norm_num)⟩
example : ∃ I : ℂ, |‖I‖ - 17.32| < 0.005 := by obtain ⟨_, _, _, _, _, _, I, _, _, o, h⟩ := g2_je; exact ⟨I, (p2_vodnik o h).2.2⟩
/-- trditev: UNI-UMFE-ET2/trifazni-sistemi#p2-moc
besedilo: »Moč: $P = 3 \cdot 400\,\mathrm{V} \cdot 10\,\mathrm{A} = 12000\,\mathrm{W}$.« -/
theorem p2_moc {U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃ : ℂ} (o : Om U₁ U₂ U₃) (h : Trikot (40 : ℝ) U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃) :
    Pm (U₁ - U₂) I₁₂ + Pm (U₂ - U₃) I₂₃ + Pm (U₃ - U₁) I₃₁ = 3 * 400 * 10 ∧ Pm (U₁ - U₂) I₁₂ + Pm (U₂ - U₃) I₂₃ + Pm (U₃ - U₁) I₃₁ = 12000 := ⟨by rw [(g2 o h).2.2]; norm_num, (g2 o h).2.2⟩
example : ∃ U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ : ℂ, Pm (U₁ - U₂) I₁₂ + Pm (U₂ - U₃) I₂₃ + Pm (U₃ - U₁) I₃₁ = 12000 := by
  obtain ⟨_, _, _, _, _, _, _, _, _, o, h⟩ := g2_je; exact ⟨_, _, _, _, _, _, (p2_moc o h).2⟩
/-- Ista impedanca Z v zvezdi (tok F₁) in v trikotu (tok I₁₂): napetost in tok bremena √3-krat, moč in tok v vodniku trikrat večja.
trditev: UNI-UMFE-ET2/trifazni-sistemi#p2-primerjava
besedilo: »Primerjava z zvezdo: napetost na uporu je $\sqrt{3}$-krat večja, zato je tudi tok $\sqrt{3}$-krat večji. Moč na uporu je $3$-krat večja.« -/
theorem p2_primerjava {Z U₁ U₂ U₃ F₁ F₂ F₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃ : ℂ} (hU : U₁ ≠ 0) (s : Sis U₁ U₂ U₃) (z : Zvezda Z U₁ U₂ U₃ F₁ F₂ F₃) (h : Trikot Z U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃) :
    ‖U₁ - U₂‖ = √3 * ‖U₁‖ ∧ ‖I₁₂‖ = √3 * ‖F₁‖ ∧ Pm (U₁ - U₂) I₁₂ = 3 * Pm U₁ F₁ ∧ ‖I₁‖ = 3 * ‖F₁‖ := by
  have a := zv hU s z
  have b := tr hU s h
  have m := (sis s).2.2.2.1
  have i : ‖I₁₂‖ = √3 * ‖F₁‖ := by rw [b.2.2.1, a.2.2.2.1, m, mul_div_assoc]
  refine ⟨m, i, ?_, by rw [b.2.2.2.2.2.2.1, i]; linear_combination ‖F₁‖ * q3⟩
  rw [b.2.2.2.2.2.2.2.2.2.2.1.1, a.2.2.2.2.2.2.2.1.1, i, m]; linear_combination (‖U₁‖ * ‖F₁‖ * cos (Complex.arg Z)) * q3
example := p2_primerjava one_ne_zero (sis_je 1) (zv_je one_ne_zero 1) (tr_je one_ne_zero _ _ _)
/-- trditev: UNI-UMFE-ET2/trifazni-sistemi#p2-odgovor
besedilo: »Odgovor: skozi vsak upor teče $10\,\mathrm{A}$, v vodniku $17{,}3\,\mathrm{A}$, moč je $12\,\mathrm{kW}$, trikrat več kot v zvezdi.« -/
theorem p2_odgovor {U₁ U₂ U₃ F₁ F₂ F₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃ : ℂ} (o : Om U₁ U₂ U₃) (z : Zvezda (40 : ℝ) U₁ U₂ U₃ F₁ F₂ F₃) (h : Trikot (40 : ℝ) U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃) : ‖I₁₂‖ = 10 ∧ ‖I₂₃‖ = 10 ∧ ‖I₃₁‖ = 10 ∧
    |‖I₁‖ - 17.3| < 0.05 ∧ Pm (U₁ - U₂) I₁₂ + Pm (U₂ - U₃) I₂₃ + Pm (U₃ - U₁) I₃₁ = 12 * 10 ^ 3 ∧ Pm (U₁ - U₂) I₁₂ + Pm (U₂ - U₃) I₂₃ + Pm (U₃ - U₁) I₃₁ = 3 * (Pm U₁ F₁ + Pm U₂ F₂ + Pm U₃ F₃) := by
  have g := g2 o h
  have k := tr (om o).2.2.1 o.sis h
  refine ⟨g.1, k.2.2.2.1.trans g.1, k.2.2.2.2.1.trans g.1, ?_, by rw [g.2.2]; norm_num, by rw [g.2.2, (g1 o z).2.2.2]; norm_num⟩
  rw [g.2.1]; exact bl (mmn (by norm_num) (by norm_num) r3 (mto (10 : ℝ))) (by norm_num) (by norm_num)
example : ∃ I : ℂ, |‖I‖ - 17.3| < 0.05 := by
  obtain ⟨U₁, U₂, U₃, _, _, _, o, z⟩ := g1_je
  exact ⟨_, (p2_odgovor o z (tr_je (arg_R (by norm_num)).2.2 U₁ U₂ U₃)).2.2.2.1⟩

/-- Obrazci za breme Z v trikotu: S, P, Q iz medfazne napetosti in toka v vodniku, impedanca.
trditev: UNI-UMFE-ET2/trifazni-sistemi#obrazci-motor
besedilo: »$S = \sqrt{3}\, U_{\mathrm{m}} I_{\mathrm{v}}$, $P = S \cos\varphi$, $Q = S \sin\varphi$, $I_{\mathrm{f}} = \dfrac{I_{\mathrm{v}}}{\sqrt{3}}$, $|\underline{Z}| = \dfrac{U_{\mathrm{f}}}{I_{\mathrm{f}}}$« -/
theorem obrazci_motor {Z U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃ : ℂ} (hU : U₁ ≠ 0) (s : Sis U₁ U₂ U₃) (h : Trikot Z U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃) :
    3 * (‖U₁ - U₂‖ * ‖I₁₂‖) = √3 * ‖U₁ - U₂‖ * ‖I₁‖ ∧ Pm (U₁ - U₂) I₁₂ + Pm (U₂ - U₃) I₂₃ + Pm (U₃ - U₁) I₃₁ = √3 * ‖U₁ - U₂‖ * ‖I₁‖ * cos (fi (U₁ - U₂) I₁₂) ∧
      Qm (U₁ - U₂) I₁₂ + Qm (U₂ - U₃) I₂₃ + Qm (U₃ - U₁) I₃₁ = √3 * ‖U₁ - U₂‖ * ‖I₁‖ * sin (fi (U₁ - U₂) I₁₂) ∧ ‖I₁₂‖ = ‖I₁‖ / √3 ∧ ‖Z‖ = ‖U₁ - U₂‖ / ‖I₁₂‖ := by
  have k := tr hU s h
  have i := k.2.2.2.2.2.2.1
  have a := (moc_medfazno hU s (zv_je k.1 U₁ |> fun q => by rw [← s.dva, ← s.tri] at q; exact q) h).2
  have b := (jalova_navidezna hU s (zv_je k.1 U₁ |> fun q => by rw [← s.dva, ← s.tri] at q; exact q) h).2.1
  rw [k.2.2.2.2.2.2.2.2.2.1]
  refine ⟨by rw [i]; linear_combination (-(‖U₁ - U₂‖ * ‖I₁₂‖)) * q3, a, b, by rw [i, mul_div_cancel_left₀ _ p3.ne'], ?_⟩
  rw [h.z12, norm_mul, mul_div_cancel_right₀ _ (norm_ne_zero_iff.2 k.2.1)]
example := obrazci_motor one_ne_zero (sis_je 1) (tr_je one_ne_zero _ _ _)
/-- Motor v trikotu: v vodniku 12 A, cos φ = 0,82, induktivno. -/
structure Mot (Z U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃ : ℂ) : Prop where
  om : Om U₁ U₂ U₃
  tr : Trikot Z U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃
  tok : ‖I₁‖ = 12
  c : cos (Complex.arg Z) = 0.82
  ind : 0 ≤ sin (Complex.arg Z)
/-- pomozno -/
theorem mot_je : ∃ Z U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃ : ℂ, Mot Z U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃ := by
  obtain ⟨U₁, U₂, U₃, o⟩ := om_je
  obtain ⟨Z, z, n, c, s⟩ := z_je (r := √3 * 400 / 12) (c := 0.82) (by positivity) (by norm_num) (by norm_num)
  have t := tr_je z U₁ U₂ U₃
  have k := tr (om o).2.2.1 o.sis t
  exact ⟨Z, U₁, U₂, U₃, _, _, _, _, _, _, o, t, by rw [k.2.2.2.2.2.2.1, k.2.2.1, o.nap, n]; field_simp, c, s⟩
/-- pomozno -/
theorem mo {Z U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃ : ℂ} (h : Mot Z U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃) : (8313.84 ≤ √3 * 400 * 12 ∧ √3 * 400 * 12 ≤ 8313.85) ∧ 3 * (‖U₁ - U₂‖ * ‖I₁₂‖) = √3 * 400 * 12 ∧
    Pm (U₁ - U₂) I₁₂ + Pm (U₂ - U₃) I₂₃ + Pm (U₃ - U₁) I₃₁ = √3 * 400 * 12 * 0.82 ∧ sin (Complex.arg Z) = √(1 - 0.82 ^ 2) ∧ (0.57236 ≤ √(1 - 0.82 ^ 2) ∧ √(1 - 0.82 ^ 2) ≤ (0.57237 : ℝ)) ∧
      Qm (U₁ - U₂) I₁₂ + Qm (U₂ - U₃) I₂₃ + Qm (U₃ - U₁) I₃₁ = √3 * 400 * 12 * √(1 - 0.82 ^ 2) ∧ ‖I₁₂‖ = 12 / √3 ∧ ‖Z‖ = 400 / ‖I₁₂‖ := by
  have u := (om h.om).2.2.1
  have k := obrazci_motor u h.om.sis h.tr
  have f := (tr u h.om.sis h.tr).2.2.2.2.2.2.2.2.2.1
  have s := cos_v h.ind h.c
  rw [f, h.om.nap, h.tok, h.c, s] at k
  exact ⟨by constructor <;> linarith [r3.1, r3.2], by rw [h.om.nap]; exact k.1, k.2.1, s, mkr _ _ (mto _) (by norm_num) (by norm_num) (by norm_num), k.2.2.1, k.2.2.2.1, k.2.2.2.2⟩
/-- trditev: UNI-UMFE-ET2/trifazni-sistemi#p3-navidezna
besedilo: »Navidezna moč iz izmerjenih vrednosti: $S = \sqrt{3} \cdot 400\,\mathrm{V} \cdot 12\,\mathrm{A} \approx 8314\,\mathrm{VA}$.« -/
theorem p3_navidezna {Z U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃ : ℂ} (h : Mot Z U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃) : 3 * (‖U₁ - U₂‖ * ‖I₁₂‖) = √3 * 400 * 12 ∧ |√3 * 400 * 12 - 8314| < 0.5 :=
  ⟨(mo h).2.1, bl (mo h).1 (by norm_num) (by norm_num)⟩
example : ∃ U I : ℂ, 3 * (‖U‖ * ‖I‖) = √3 * 400 * 12 := by obtain ⟨_, _, _, _, _, _, _, _, _, _, h⟩ := mot_je; exact ⟨_, _, (p3_navidezna h).1⟩
/-- trditev: UNI-UMFE-ET2/trifazni-sistemi#p3-delovna
besedilo: »Delovna moč: $P = 8314\,\mathrm{VA} \cdot 0{,}82 \approx 6817\,\mathrm{W}$.« -/
theorem p3_delovna {Z U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃ : ℂ} (h : Mot Z U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃) : |Pm (U₁ - U₂) I₁₂ + Pm (U₂ - U₃) I₂₃ + Pm (U₃ - U₁) I₃₁ - 6817| < 0.5 ∧ |8314 * 0.82 - (6817 : ℝ)| < 0.5 := by
  have k := mo h
  rw [k.2.2.1]; exact ⟨by rw [abs_lt]; constructor <;> linarith [k.1.1, k.1.2], by norm_num [abs_lt]⟩
example : ∃ U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ : ℂ, |Pm (U₁ - U₂) I₁₂ + Pm (U₂ - U₃) I₂₃ + Pm (U₃ - U₁) I₃₁ - 6817| < 0.5 := by obtain ⟨_, _, _, _, _, _, _, _, _, _, h⟩ := mot_je; exact ⟨_, _, _, _, _, _, (p3_delovna h).1⟩
/-- trditev: UNI-UMFE-ET2/trifazni-sistemi#p3-jalova
besedilo: »Za jalovo moč potrebujemo sinus: $\sin\varphi = \sqrt{1 - 0{,}82^2} \approx 0{,}5724$, zato je $Q = 8314 \cdot 0{,}5724\,\mathrm{var} \approx 4759\,\mathrm{var}$.« -/
theorem p3_jalova {Z U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃ : ℂ} (h : Mot Z U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃) : sin (Complex.arg Z) = √(1 - 0.82 ^ 2) ∧ |√(1 - 0.82 ^ 2) - (0.5724 : ℝ)| < 0.00005 ∧
    |Qm (U₁ - U₂) I₁₂ + Qm (U₂ - U₃) I₂₃ + Qm (U₃ - U₁) I₃₁ - 4759| < 0.5 ∧ |8314 * 0.5724 - (4759 : ℝ)| < 0.5 := by
  have k := mo h
  refine ⟨k.2.2.2.1, bl k.2.2.2.2.1 (by norm_num) (by norm_num), ?_, by norm_num [abs_lt]⟩
  rw [k.2.2.2.2.2.1]; exact bl (mmn (by norm_num) (by norm_num) k.1 k.2.2.2.2.1) (by norm_num) (by norm_num)
example : ∃ Z : ℂ, sin (Complex.arg Z) = √(1 - 0.82 ^ 2) := by obtain ⟨Z, _, _, _, _, _, _, _, _, _, h⟩ := mot_je; exact ⟨Z, (p3_jalova h).1⟩
/-- pomozno -/
theorem i12 : 6.9282 ≤ 12 / √3 ∧ 12 / √3 ≤ 6.92821 := by rw [le_div_iff₀ p3, div_le_iff₀ p3]; constructor <;> linarith [r3.1, r3.2]
/-- trditev: UNI-UMFE-ET2/trifazni-sistemi#p3-tok-navitja
besedilo: »Drugi del naloge je impedanca. V trikotu teče skozi navitje manjši tok kot v vodniku: $I_{\mathrm{f}} = \dfrac{12\,\mathrm{A}}{\sqrt{3}} \approx 6{,}928\,\mathrm{A}$.« -/
theorem p3_tok_navitja {Z U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃ : ℂ} (h : Mot Z U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃) : ‖I₁₂‖ < ‖I₁‖ ∧ ‖I₁₂‖ = 12 / √3 ∧ |‖I₁₂‖ - 6.928| < 0.0005 := by
  have k := (mo h).2.2.2.2.2.2.1
  exact ⟨by rw [k, h.tok]; linarith [i12.2], k, by rw [k]; exact bl i12 (by norm_num) (by norm_num)⟩
example : ∃ I : ℂ, |‖I‖ - 6.928| < 0.0005 := by obtain ⟨_, _, _, _, I, _, _, _, _, _, h⟩ := mot_je; exact ⟨I, (p3_tok_navitja h).2.2⟩
/-- trditev: UNI-UMFE-ET2/trifazni-sistemi#p3-impedanca
besedilo: »Napetost na navitju je medfazna, $U_{\mathrm{f}} = 400\,\mathrm{V}$, zato $|\underline{Z}| = \dfrac{400\,\mathrm{V}}{6{,}928\,\mathrm{A}} \approx 57{,}7\,\Omega$.« -/
theorem p3_impedanca {Z U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃ : ℂ} (h : Mot Z U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃) : ‖Z * I₁₂‖ = 400 ∧ ‖Z‖ = 400 / ‖I₁₂‖ ∧ |‖Z‖ - 57.7| < 0.05 := by
  have k := (mo h).2.2.2.2.2.2
  exact ⟨by rw [← h.tr.z12, h.om.nap], k.2, by rw [k.2, k.1]; exact bl (mdl (by norm_num) (by norm_num) (mto (400 : ℝ)) i12) (by norm_num) (by norm_num)⟩
example : ∃ Z : ℂ, |‖Z‖ - 57.7| < 0.05 := by obtain ⟨Z, _, _, _, _, _, _, _, _, _, h⟩ := mot_je; exact ⟨Z, (p3_impedanca h).2.2⟩
/-- Kot iz kosinusa pri nenegativnem sinusu.
pomozno -/
theorem arg_c {Z : ℂ} {c : ℝ} (hc : cos (Complex.arg Z) = c) (hs : 0 ≤ sin (Complex.arg Z)) : Complex.arg Z = arccos c := by
  rw [← hc, Real.arccos_cos _ (Complex.arg_le_pi _)]
  by_contra h
  have := Real.sin_neg_of_neg_of_neg_pi_lt (not_le.1 h) (Complex.neg_pi_lt_arg _); linarith
/-- trditev: UNI-UMFE-ET2/trifazni-sistemi#p3-odgovor
besedilo: »Odgovor: $P \approx 6{,}8\,\mathrm{kW}$, $Q \approx 4{,}8\,\mathrm{kvar}$, $S \approx 8{,}3\,\mathrm{kVA}$; impedanca navitja je približno $57{,}7\,\Omega$ s kotom $\arccos 0{,}82 \approx 34{,}9^\circ$.« -/
theorem p3_odgovor {Z U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃ : ℂ} (h : Mot Z U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃) : |Pm (U₁ - U₂) I₁₂ + Pm (U₂ - U₃) I₂₃ + Pm (U₃ - U₁) I₃₁ - 6.8 * 10 ^ 3| < 0.05 * 10 ^ 3 ∧
    |Qm (U₁ - U₂) I₁₂ + Qm (U₂ - U₃) I₂₃ + Qm (U₃ - U₁) I₃₁ - 4.8 * 10 ^ 3| < 0.05 * 10 ^ 3 ∧ |3 * (‖U₁ - U₂‖ * ‖I₁₂‖) - 8.3 * 10 ^ 3| < 0.05 * 10 ^ 3 ∧ |‖Z‖ - 57.7| < 0.05 ∧
      Complex.arg Z = arccos 0.82 ∧ |arccos 0.82 * 180 / π - 34.9| < 0.05 := by
  have k := mo h
  refine ⟨?_, ?_, by rw [k.2.1]; exact bl k.1 (by norm_num) (by norm_num), (p3_impedanca h).2.2, arg_c h.c h.ind, ?_⟩
  · rw [k.2.2.1, abs_lt]; constructor <;> linarith [k.1.1, k.1.2]
  · rw [k.2.2.2.2.2.1]; exact bl (mmn (by norm_num) (by norm_num) k.1 k.2.2.2.2.1) (by norm_num) (by norm_num)
  · rw [Real.arccos_eq_arctan (by norm_num)]
    have t := k.2.2.2.2.1
    generalize √(1 - 0.82 ^ 2) = q at t
    have := stm (x := q / 0.82) (a := 0.1778) (b := 0.1779) (d := 10.1) (e := 0.05) (by norm_num) (by norm_num) (div_pos (by linarith [t.1]) (by norm_num)) (by
      rw [show (1 - q / 0.82) / (1 + q / 0.82) = (0.82 - q) / (0.82 + q) by field_simp, le_div_iff₀ (by linarith [t.1]), div_le_iff₀ (by linarith [t.1])]
      constructor <;> linarith [t.1, t.2]) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    norm_num at this ⊢; exact this
example : ∃ Z : ℂ, Complex.arg Z = arccos 0.82 := by obtain ⟨Z, _, _, _, _, _, _, _, _, _, h⟩ := mot_je; exact ⟨Z, (p3_odgovor h).2.2.2.2.1⟩

/-- trditev: UNI-UMFE-ET2/trifazni-sistemi#obrazca-p4
besedilo: »$U_{\mathrm{m}} = \sqrt{3}\, U_{\mathrm{f}}$, $P = 3\, U_{\mathrm{f}} I_{\mathrm{f}} \cos\varphi$« -/
theorem obrazca_p4 {Z U₁ U₂ U₃ I₁ I₂ I₃ : ℂ} (hU : U₁ ≠ 0) (s : Sis U₁ U₂ U₃) (h : Zvezda Z U₁ U₂ U₃ I₁ I₂ I₃) : ‖U₁ - U₂‖ = √3 * ‖U₁‖ ∧
    Pm U₁ I₁ + Pm U₂ I₂ + Pm U₃ I₃ = 3 * ‖U₁‖ * ‖I₁‖ * cos (fi U₁ I₁) := by
  have a := (zv hU s h).2.2.2.2.2.2.2.1
  exact ⟨(sis s).2.2.2.1, by rw [a.2.1, a.2.2, Pm]; ring⟩
example := obrazca_p4 one_ne_zero (sis_je 1) (zv_je one_ne_zero 1)
/-- trditev: UNI-UMFE-ET2/trifazni-sistemi#p4-odgovor
besedilo: »$U_{\mathrm{m}} = \sqrt{3} \cdot 115\,\mathrm{V} \approx 199\,\mathrm{V}$ (zato na takih napravah piše $115/200\,\mathrm{V}$). Moč je $P = 3 \cdot 115\,\mathrm{V} \cdot 8\,\mathrm{A} \cdot 0{,}9 = 2484\,\mathrm{W}$.« -/
theorem p4_odgovor {Z U₁ U₂ U₃ I₁ I₂ I₃ : ℂ} (hU : ‖U₁‖ = 115) (hI : ‖I₁‖ = 8) (hc : cos (fi U₁ I₁) = 0.9) (s : Sis U₁ U₂ U₃) (h : Zvezda Z U₁ U₂ U₃ I₁ I₂ I₃) : ‖U₁ - U₂‖ = √3 * 115 ∧ |‖U₁ - U₂‖ - 199| < 0.5 ∧
    Pm U₁ I₁ + Pm U₂ I₂ + Pm U₃ I₃ = 3 * 115 * 8 * 0.9 ∧ Pm U₁ I₁ + Pm U₂ I₂ + Pm U₃ I₃ = 2484 := by
  have k := obrazca_p4 (norm_pos_iff.1 (by rw [hU]; norm_num)) s h
  rw [hU, hI, hc] at k
  exact ⟨k.1, by rw [k.1]; exact bl (mmn (by norm_num) (by norm_num) r3 (mto (115 : ℝ))) (by norm_num) (by norm_num), k.2, by rw [k.2]; norm_num⟩
example : ∃ U₁ U₂ : ℂ, |‖U₁ - U₂‖ - 199| < 0.5 := by
  obtain ⟨Z, z, n, c, _⟩ := z_je (r := 115 / 8) (c := 0.9) (by norm_num) (by norm_num) (by norm_num)
  have m : ‖((115 : ℝ) : ℂ)‖ = 115 := (arg_R (by norm_num)).2.1
  have k := zv (norm_pos_iff.1 (by rw [m]; norm_num)) (sis_je _) (zv_je z ((115 : ℝ) : ℂ))
  exact ⟨_, _, (p4_odgovor m (by rw [k.2.2.2.1, m, n]; norm_num) (by rw [k.2.2.2.2.2.2.1, c]) (sis_je _) (zv_je z _)).2.1⟩

/-! ## Pogoste napake -/
/-- trditev: UNI-UMFE-ET2/trifazni-sistemi#napaka-vsota
besedilo: »Matej je sklepal $230 + 230 = 460\,\mathrm{V}$. Napetosti sta kazalca, zamaknjena za $120^\circ$, medfazna napetost pa je njuna razlika. Pravilno: $U_{\mathrm{m}} = \sqrt{3}\, U_{\mathrm{f}}$.« -/
theorem napaka_vsota {U₁ U₂ U₃ : ℂ} (hU : ‖U₁‖ = 230) (s : Sis U₁ U₂ U₃) : ‖U₁‖ + ‖U₂‖ = 460 ∧ ‖U₁ - U₂‖ = √3 * ‖U₁‖ ∧ ‖U₁ - U₂‖ < 460 ∧ U₂ = U₁ * kot (-(120 * π / 180)) := by
  have m := sis s
  refine ⟨by rw [m.2.2.2.2.1, hU]; norm_num, m.2.2.2.1, by rw [m.2.2.2.1, hU]; linarith [r3.2], by rw [s.dva]; congr 2; ring⟩
example := napaka_vsota (U₁ := 230) (by simp) (sis_je _)
/-- Izraz 3·Um·Iv·cos φ da √3-krat preveliko moč.
trditev: UNI-UMFE-ET2/trifazni-sistemi#napaka-faktor
besedilo: »Zapis $P = 3\, U_{\mathrm{m}} I_{\mathrm{v}} \cos\varphi$ da $\sqrt{3}$-krat preveliko moč. Pravilo: $3$ gre s faznimi vrednostmi, $\sqrt{3}$ z medfazno napetostjo in tokom v vodniku.« -/
theorem napaka_faktor {Z U₁ U₂ U₃ F₁ F₂ F₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃ : ℂ} (hU : U₁ ≠ 0) (s : Sis U₁ U₂ U₃) (z : Zvezda Z U₁ U₂ U₃ F₁ F₂ F₃) (h : Trikot Z U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃) :
    3 * ‖U₁ - U₂‖ * ‖F₁‖ * cos (Complex.arg Z) = √3 * (Pm U₁ F₁ + Pm U₂ F₂ + Pm U₃ F₃) ∧
      3 * ‖U₁ - U₂‖ * ‖I₁‖ * cos (Complex.arg Z) = √3 * (Pm (U₁ - U₂) I₁₂ + Pm (U₂ - U₃) I₂₃ + Pm (U₃ - U₁) I₃₁) ∧ 1 < √3 := by
  have k := moc_medfazno hU s z h
  rw [k.1, k.2]
  exact ⟨by linear_combination (-(‖U₁ - U₂‖ * ‖F₁‖ * cos (Complex.arg Z))) * q3, by linear_combination (-(‖U₁ - U₂‖ * ‖I₁‖ * cos (Complex.arg Z))) * q3, by linarith [r3.1]⟩
example := napaka_faktor one_ne_zero (sis_je 1) (zv_je one_ne_zero 1) (tr_je one_ne_zero _ _ _)
/-- trditev: UNI-UMFE-ET2/trifazni-sistemi#napaka-trikot
besedilo: »V trikotu je tok v vodniku razlika dveh faznih tokov, zato $I_{\mathrm{f}} = I_{\mathrm{v}} / \sqrt{3}$.« -/
theorem napaka_trikot {Z U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃ : ℂ} (hU : U₁ ≠ 0) (s : Sis U₁ U₂ U₃) (h : Trikot Z U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃) : I₁ = I₁₂ - I₃₁ ∧ ‖I₁₂‖ = ‖I₁‖ / √3 ∧ ‖I₁₂‖ ≠ ‖I₁‖ := by
  have k := tr hU s h
  have n := norm_pos_iff.2 k.2.1
  refine ⟨h.v1, by rw [k.2.2.2.2.2.2.1, mul_div_cancel_left₀ _ p3.ne'], ?_⟩
  rw [k.2.2.2.2.2.2.1]; nlinarith [r3.1]
example := napaka_trikot one_ne_zero (sis_je 1) (tr_je one_ne_zero _ _ _)
/-- Zasuk za θ prišteje kot, dokler vsota ostane med −180° in 180°.
pomozno -/
theorem arg_zas {z : ℂ} {r θ : ℝ} (hz : z ≠ 0) (hr : 0 < r) (h1 : -π < Complex.arg z + θ) (h2 : Complex.arg z + θ ≤ π) (h3 : -π < θ) (h4 : θ ≤ π) : Complex.arg (r * (z * kot θ)) = Complex.arg z + θ := by
  rw [Complex.arg_real_mul _ hr, Complex.arg_mul hz (kot_ne _) (by rw [kot_arg h3 h4]; exact ⟨h1, h2⟩), kot_arg h3 h4]
/-- Kot med medfazno napetostjo U₁₂ in tokom v vodniku je pri obeh vezavah φ + 30° (breme z |φ| ≤ 90°).
trditev: UNI-UMFE-ET2/trifazni-sistemi#dodaten-zamik
besedilo: »Med medfazno napetostjo in tokom v vodniku je pri simetričnem bremenu dodaten zamik $30^\circ$. V formulah za moč je $\varphi$ kot impedance ene faze bremena.« -/
theorem dodaten_zamik {Z U₁ U₂ U₃ F₁ F₂ F₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃ : ℂ} (hU : U₁ ≠ 0) (hZ : |Complex.arg Z| ≤ π / 2) (s : Sis U₁ U₂ U₃) (z : Zvezda Z U₁ U₂ U₃ F₁ F₂ F₃)
    (h : Trikot Z U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃) : fi (U₁ - U₂) F₁ = Complex.arg Z + 30 * π / 180 ∧ fi (U₁ - U₂) I₁ = Complex.arg Z + 30 * π / 180 ∧ fi U₁ F₁ = Complex.arg Z := by
  have a := zv hU s z
  have b := tr hU s h
  have p := Real.pi_pos
  rw [abs_le] at hZ
  have w : ∀ r : ℝ, 0 < r → Complex.arg (r * (Z * kot (π / 6))) = Complex.arg Z + 30 * π / 180 := fun r hr => by
    rw [arg_zas a.1 hr (by linarith) (by linarith) (by linarith) (by linarith)]; ring
  refine ⟨?_, ?_, a.2.2.2.2.2.2.1⟩
  · rw [← w √3 p3, fi, (sis s).1, z.e1]; congr 1; have := a.2.1; field_simp
  · have r : (√3 : ℂ) ≠ 0 := by exact_mod_cast p3.ne'
    have g : kot (π / 6) * kot (-(π / 6)) = 1 := by rw [← kot_add, add_neg_cancel, kot0]
    rw [← w (1 / √3) (by positivity), fi, h.z12, b.2.2.2.2.2.1]; congr 1
    rw [div_eq_iff (mul_ne_zero (mul_ne_zero r (kot_ne _)) b.2.1)]; push_cast; field_simp; linear_combination (-(Z * I₁₂)) * g
example := dodaten_zamik (Z := 1) one_ne_zero (by rw [Complex.arg_one, abs_zero]; have := Real.pi_pos; positivity) (sis_je 1) (zv_je one_ne_zero 1) (tr_je one_ne_zero _ _ _)
/-- Pri simetričnem bremenu je ničelni tok nič, čeprav vsota velikosti ni; pri zvezdi z različnimi upori ni nujno nič.
trditev: UNI-UMFE-ET2/trifazni-sistemi#napaka-nicelni
besedilo: »Pri simetričnem bremenu je njihova vsota nič, zato po ničelnem vodniku ne teče nič. Tok v njem se pojavi šele pri nesimetričnem bremenu.« -/
theorem napaka_nicelni {Z U₁ U₂ U₃ I₁ I₂ I₃ : ℂ} (hU : U₁ ≠ 0) (s : Sis U₁ U₂ U₃) (h : Zvezda Z U₁ U₂ U₃ I₁ I₂ I₃) : I₁ + I₂ + I₃ = 0 ∧ 0 < ‖I₁‖ + ‖I₂‖ + ‖I₃‖ ∧
    ∀ r₁ r₂ r₃ : ℝ, U₁ * r₁ + U₂ * r₂ + U₃ * r₃ = 0 ↔ r₁ = r₂ ∧ r₂ = r₃ := by
  have k := zv hU s h
  refine ⟨(nicelni_tok hU s h).1, by have := norm_pos_iff.2 k.2.1; positivity, fun r₁ r₂ r₃ => ?_⟩
  have e : U₁ * r₁ + U₂ * r₂ + U₃ * r₃ = U₁ * (((r₁ - r₂ / 2 - r₃ / 2 : ℝ) : ℂ) + Complex.I * ((√3 / 2 * (r₃ - r₂) : ℝ) : ℂ)) := by rw [s.dva, s.tri, km, kp]; push_cast; ring
  rw [e, mul_eq_zero, or_iff_right hU]; constructor
  · intro q
    have a := congrArg Complex.re q
    have b := congrArg Complex.im q
    rw [re_ab, Complex.zero_re] at a
    rw [im_ab, Complex.zero_im] at b
    have := (mul_eq_zero.1 b).resolve_left (by have := p3; positivity)
    constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; rw [sub_self, mul_zero, show r₁ - r₁ / 2 - r₁ / 2 = 0 by ring]; simp
example := napaka_nicelni one_ne_zero (sis_je 1) (zv_je one_ne_zero 1)

/-! ## Povzetek -/
/-- trditev: UNI-UMFE-ET2/trifazni-sistemi#povzetek-napetosti
besedilo: »$U_{\mathrm{m}} = \sqrt{3}\, U_{\mathrm{f}}$ (omrežje $230/400\,\mathrm{V}$).« -/
theorem povzetek_napetosti {U₁ U₂ U₃ : ℂ} (h : Sis U₁ U₂ U₃) : ‖U₁ - U₂‖ = √3 * ‖U₁‖ ∧ |√3 * 230 - 400| < 2 := ⟨(sis h).2.2.2.1, by rw [abs_lt]; constructor <;> linarith [r3.1, r3.2]⟩
example := povzetek_napetosti (sis_je 1)
/-- trditev: UNI-UMFE-ET2/trifazni-sistemi#povzetek-moc
besedilo: »$P = 3\, U_{\mathrm{f}} I_{\mathrm{f}} \cos\varphi = \sqrt{3}\, U_{\mathrm{m}} I_{\mathrm{v}} \cos\varphi$; $\varphi$ je kot impedance bremena.« -/
theorem povzetek_moc {Z U₁ U₂ U₃ F₁ F₂ F₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃ : ℂ} (hU : U₁ ≠ 0) (s : Sis U₁ U₂ U₃) (z : Zvezda Z U₁ U₂ U₃ F₁ F₂ F₃) (h : Trikot Z U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃) :
    3 * ‖U₁‖ * ‖F₁‖ * cos (fi U₁ F₁) = √3 * ‖U₁ - U₂‖ * ‖F₁‖ * cos (fi U₁ F₁) ∧ 3 * ‖U₁ - U₂‖ * ‖I₁₂‖ * cos (fi (U₁ - U₂) I₁₂) = √3 * ‖U₁ - U₂‖ * ‖I₁‖ * cos (fi (U₁ - U₂) I₁₂) ∧
      fi U₁ F₁ = Complex.arg Z ∧ fi (U₁ - U₂) I₁₂ = Complex.arg Z := by
  have a := moc_fazno hU s z h
  have b := moc_medfazno hU s z h
  have c := jalova_navidezna hU s z h
  rw [c.2.2.2.1, c.2.2.2.2]
  exact ⟨a.1.symm.trans b.1, a.2.symm.trans b.2, rfl, rfl⟩
example := povzetek_moc one_ne_zero (sis_je 1) (zv_je one_ne_zero 1) (tr_je one_ne_zero _ _ _)

/-! ## Naloga 1: motor v trikotu in grelnik v zvezdi -/
/-- Motor (navitje Z, |Z| = 30, cos φ = 0,8 induktivno) v trikotu, grelnik 3 × 32 Ω v zvezdi; Iₖ so skupni tokovi v vodnikih. -/
structure Nal (Z U₁ U₂ U₃ A₁₂ A₂₃ A₃₁ A₁ A₂ A₃ G₁ G₂ G₃ I₁ : ℂ) : Prop where
  om : Om U₁ U₂ U₃
  mot : Trikot Z U₁ U₂ U₃ A₁₂ A₂₃ A₃₁ A₁ A₂ A₃
  gre : Zvezda (32 : ℝ) U₁ U₂ U₃ G₁ G₂ G₃
  nz : ‖Z‖ = 30
  c : cos (Complex.arg Z) = 0.8
  ind : 0 ≤ sin (Complex.arg Z)
  skup : I₁ = A₁ + G₁
/-- pomozno -/
theorem nal_je : ∃ Z U₁ U₂ U₃ A₁₂ A₂₃ A₃₁ A₁ A₂ A₃ G₁ G₂ G₃ I₁ : ℂ, Nal Z U₁ U₂ U₃ A₁₂ A₂₃ A₃₁ A₁ A₂ A₃ G₁ G₂ G₃ I₁ := by
  obtain ⟨U₁, U₂, U₃, o⟩ := om_je
  obtain ⟨Z, z, n, c, s⟩ := z_je (r := 30) (c := 0.8) (by norm_num) (by norm_num) (by norm_num)
  have g := zv_je (arg_R (R := 32) (by norm_num)).2.2 U₁
  rw [← o.sis.dva, ← o.sis.tri] at g
  exact ⟨Z, U₁, U₂, U₃, _, _, _, _, _, _, _, _, _, _, o, tr_je z U₁ U₂ U₃, g, n, c, s, rfl⟩
/-- Moči tokov na isti napetosti se seštejejo.
pomozno -/
theorem pm_add (U I₁ I₂ : ℂ) : Pm U (I₁ + I₂) = Pm U I₁ + Pm U I₂ ∧ Qm U (I₁ + I₂) = Qm U I₁ + Qm U I₂ := by
  have k := kompl U (I₁ + I₂)
  rw [map_add, mul_add, kompl U I₁, kompl U I₂] at k
  have r := congrArg Complex.re k
  have s := congrArg Complex.im k
  rw [Complex.add_re, re_ab, re_ab, re_ab] at r
  rw [Complex.add_im, im_ab, im_ab, im_ab] at s
  exact ⟨r.symm, s.symm⟩
/-- Moči motorja in grelnika.
pomozno -/
theorem na {Z U₁ U₂ U₃ A₁₂ A₂₃ A₃₁ A₁ A₂ A₃ G₁ G₂ G₃ I₁ : ℂ} (h : Nal Z U₁ U₂ U₃ A₁₂ A₂₃ A₃₁ A₁ A₂ A₃ G₁ G₂ G₃ I₁) : ‖A₁₂‖ = 400 / 30 ∧ ‖A₁‖ = √3 * (400 / 30) ∧ sin (Complex.arg Z) = 0.6 ∧
    Pm (U₁ - U₂) A₁₂ + Pm (U₂ - U₃) A₂₃ + Pm (U₃ - U₁) A₃₁ = 12800 ∧ Qm (U₁ - U₂) A₁₂ + Qm (U₂ - U₃) A₂₃ + Qm (U₃ - U₁) A₃₁ = 9600 ∧ ‖G₁‖ = ‖U₁‖ / 32 ∧
      Pm U₁ G₁ + Pm U₂ G₂ + Pm U₃ G₃ = 5000 ∧ Qm U₁ G₁ + Qm U₂ G₂ + Qm U₃ G₃ = 0 := by
  have u := om h.om
  have t := tr u.2.2.1 h.om.sis h.mot
  have g := zv u.2.2.1 h.om.sis h.gre
  have a := arg_R (R := 32) (by norm_num)
  have i : ‖A₁₂‖ = 400 / 30 := by rw [t.2.2.1, h.om.nap, h.nz]
  have s : sin (Complex.arg Z) = 0.6 := by rw [cos_v h.ind h.c, show (1 : ℝ) - 0.8 ^ 2 = 0.6 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  obtain ⟨p1, p2, p3⟩ := t.2.2.2.2.2.2.2.2.2.2.1
  obtain ⟨q1, q2, q3⟩ := t.2.2.2.2.2.2.2.2.2.2.2
  obtain ⟨r1, r2, r3⟩ := g.2.2.2.2.2.2.2.1
  obtain ⟨s1, s2, s3⟩ := g.2.2.2.2.2.2.2.2
  have n : ‖G₁‖ = ‖U₁‖ / 32 := by rw [g.2.2.2.1, a.2.1]
  refine ⟨i, by rw [t.2.2.2.2.2.2.1, i], s, ?_, ?_, n, ?_, ?_⟩
  · rw [p2, p3, p1, h.om.nap, i, h.c]; norm_num
  · rw [q2, q3, q1, h.om.nap, i, s]; norm_num
  · rw [r2, r3, r1, a.1, Real.cos_zero, n]; linear_combination (3 / 32 : ℝ) * u.2.2.2
  · rw [s2, s3, s1, a.1, Real.sin_zero]; ring
/-- Skupni tok v vodniku: moč ene faze sistema (U₁, I₁) je tretjina skupne.
pomozno -/
theorem na_skup {Z U₁ U₂ U₃ A₁₂ A₂₃ A₃₁ A₁ A₂ A₃ G₁ G₂ G₃ I₁ : ℂ} (h : Nal Z U₁ U₂ U₃ A₁₂ A₂₃ A₃₁ A₁ A₂ A₃ G₁ G₂ G₃ I₁) : 3 * Pm U₁ I₁ = 17800 ∧ 3 * Qm U₁ I₁ = 9600 ∧
    3 * (‖U₁‖ * ‖I₁‖) = √(17800 ^ 2 + 9600 ^ 2) ∧ √3 * 400 * ‖I₁‖ = √(17800 ^ 2 + 9600 ^ 2) ∧ (20223.7 ≤ √(17800 ^ 2 + 9600 ^ 2) ∧ √(17800 ^ 2 + 9600 ^ 2) ≤ (20223.8 : ℝ)) := by
  have u := om h.om
  have k := na h
  have t := tr u.2.2.1 h.om.sis h.mot
  have g := zv u.2.2.1 h.om.sis h.gre
  have a1 : A₁ ≠ 0 := norm_pos_iff.1 (by rw [k.2.1]; have := p3; positivity)
  have e : U₁ = ((1 / 3 : ℝ) : ℂ) * Z * A₁ := by push_cast; linear_combination (-1 / 3 : ℂ) * t.2.2.2.2.2.2.2.2.1.1
  have m := moc_Z (Z := ((1 / 3 : ℝ) : ℂ) * Z) a1
  rw [← e, Complex.arg_real_mul _ (by norm_num), h.c, k.2.2.1, k.2.1, u.1] at m
  have z := p3.ne'
  have p : 3 * Pm U₁ A₁ = 12800 := by rw [m.1]; field_simp; norm_num
  have q : 3 * Qm U₁ A₁ = 9600 := by rw [m.2]; field_simp; norm_num
  have r : 3 * Pm U₁ G₁ = 5000 := by have := k.2.2.2.2.2.2.1; rw [g.2.2.2.2.2.2.2.1.2.1, g.2.2.2.2.2.2.2.1.2.2] at this; linarith
  have s : 3 * Qm U₁ G₁ = 0 := by have := k.2.2.2.2.2.2.2; rw [g.2.2.2.2.2.2.2.2.2.1, g.2.2.2.2.2.2.2.2.2.2] at this; linarith
  have x := pm_add U₁ A₁ G₁
  rw [← h.skup] at x
  have P : 3 * Pm U₁ I₁ = 17800 := by rw [x.1]; linarith
  have Q : 3 * Qm U₁ I₁ = 9600 := by rw [x.2]; linarith
  have S : 3 * (‖U₁‖ * ‖I₁‖) = √(17800 ^ 2 + 9600 ^ 2) := by
    rw [← P, ← Q, ← Real.sqrt_sq (show 0 ≤ 3 * (‖U₁‖ * ‖I₁‖) by positivity)]; congr 1; linear_combination 9 * trik U₁ I₁
  refine ⟨P, Q, S, ?_, mkr _ _ (mto _) (by norm_num) (by norm_num) (by norm_num)⟩
  rw [← S, u.1]; field_simp; rw [Real.sq_sqrt (by norm_num)]; ring
/-- trditev: UNI-UMFE-ET2/trifazni-sistemi#n1-motor-tok
besedilo: »a) Motor v trikotu: navitje dobi $U_{\mathrm{f}} = 400\,\mathrm{V}$, zato $I_{\mathrm{f}} = \dfrac{400\,\mathrm{V}}{30\,\Omega} \approx 13{,}33\,\mathrm{A}$ in $I_{\mathrm{v}} = \sqrt{3} \cdot 13{,}33\,\mathrm{A} \approx 23{,}09\,\mathrm{A}$.« -/
theorem n1_motor_tok {Z U₁ U₂ U₃ A₁₂ A₂₃ A₃₁ A₁ A₂ A₃ G₁ G₂ G₃ I₁ : ℂ} (h : Nal Z U₁ U₂ U₃ A₁₂ A₂₃ A₃₁ A₁ A₂ A₃ G₁ G₂ G₃ I₁) : ‖Z * A₁₂‖ = 400 ∧ ‖A₁₂‖ = 400 / 30 ∧ |‖A₁₂‖ - 13.33| < 0.005 ∧
    ‖A₁‖ = √3 * ‖A₁₂‖ ∧ |‖A₁‖ - 23.09| < 0.005 := by
  have k := na h
  refine ⟨by rw [← h.mot.z12, h.om.nap], k.1, by rw [k.1]; norm_num [abs_lt], by rw [k.2.1, k.1], ?_⟩
  rw [k.2.1, abs_lt]; constructor <;> linarith [r3.1, r3.2]
example : ∃ A : ℂ, |‖A‖ - 23.09| < 0.005 := by obtain ⟨_, _, _, _, _, _, _, A, _, _, _, _, _, _, h⟩ := nal_je; exact ⟨A, (n1_motor_tok h).2.2.2.2⟩
/-- Moči motorja; z zaokroženim tokom 13,33 A pride 12796,8 W in 9597,6 var, natančno 12800 W in 9600 var.
trditev: UNI-UMFE-ET2/trifazni-sistemi#n1-motor-moc
besedilo: »Moč motorja: $P_1 = 3 \cdot 400\,\mathrm{V} \cdot 13{,}33\,\mathrm{A} \cdot 0{,}8 \approx 12800\,\mathrm{W}$. Ker je $\sin\varphi = \sqrt{1 - 0{,}8^2} = 0{,}6$, je $Q_1 = 3 \cdot 400 \cdot 13{,}33 \cdot 0{,}6\,\mathrm{var} \approx 9600\,\mathrm{var}$.« -/
theorem n1_motor_moc {Z U₁ U₂ U₃ A₁₂ A₂₃ A₃₁ A₁ A₂ A₃ G₁ G₂ G₃ I₁ : ℂ} (h : Nal Z U₁ U₂ U₃ A₁₂ A₂₃ A₃₁ A₁ A₂ A₃ G₁ G₂ G₃ I₁) : Pm (U₁ - U₂) A₁₂ + Pm (U₂ - U₃) A₂₃ + Pm (U₃ - U₁) A₃₁ = 3 * 400 * ‖A₁₂‖ * 0.8 ∧
    Pm (U₁ - U₂) A₁₂ + Pm (U₂ - U₃) A₂₃ + Pm (U₃ - U₁) A₃₁ = 12800 ∧ sin (Complex.arg Z) = √(1 - 0.8 ^ 2) ∧ sin (Complex.arg Z) = 0.6 ∧ Qm (U₁ - U₂) A₁₂ + Qm (U₂ - U₃) A₂₃ + Qm (U₃ - U₁) A₃₁ = 9600 := by
  have k := na h
  exact ⟨by rw [k.2.2.2.1, k.1]; norm_num, k.2.2.2.1, cos_v h.ind h.c, k.2.2.1, k.2.2.2.2.1⟩
example : ∃ Z : ℂ, sin (Complex.arg Z) = 0.6 := by obtain ⟨Z, _, _, _, _, _, _, _, _, _, _, _, _, _, h⟩ := nal_je; exact ⟨Z, (n1_motor_moc h).2.2.2.1⟩
/-- trditev: UNI-UMFE-ET2/trifazni-sistemi#n1-grelnik-tok
besedilo: »Grelnik v zvezdi: upor dobi $U_{\mathrm{f}} = \dfrac{400\,\mathrm{V}}{\sqrt{3}} \approx 230{,}94\,\mathrm{V}$, zato $I_{\mathrm{v}} = I_{\mathrm{f}} = \dfrac{230{,}94\,\mathrm{V}}{32\,\Omega} \approx 7{,}217\,\mathrm{A}$.« -/
theorem n1_grelnik_tok {Z U₁ U₂ U₃ A₁₂ A₂₃ A₃₁ A₁ A₂ A₃ G₁ G₂ G₃ I₁ : ℂ} (h : Nal Z U₁ U₂ U₃ A₁₂ A₂₃ A₃₁ A₁ A₂ A₃ G₁ G₂ G₃ I₁) : ‖U₁‖ = 400 / √3 ∧ |‖U₁‖ - 230.94| < 0.005 ∧ ‖G₁‖ = ‖U₁‖ / 32 ∧ |‖G₁‖ - 7.217| < 0.0005 := by
  have u := om h.om
  have k := (na h).2.2.2.2.2.1
  exact ⟨u.1, bl u.2.1 (by norm_num) (by norm_num), k, by rw [k]; exact bl (mdl (by norm_num) (by norm_num) u.2.1 (mto (32 : ℝ))) (by norm_num) (by norm_num)⟩
example : ∃ G : ℂ, |‖G‖ - 7.217| < 0.0005 := by obtain ⟨_, _, _, _, _, _, _, _, _, _, G, _, _, _, h⟩ := nal_je; exact ⟨G, (n1_grelnik_tok h).2.2.2⟩
/-- trditev: UNI-UMFE-ET2/trifazni-sistemi#n1-grelnik-moc
besedilo: »Moč grelnika: $P_2 = 3 \cdot 230{,}94\,\mathrm{V} \cdot 7{,}217\,\mathrm{A} \approx 5000\,\mathrm{W}$, $Q_2 = 0$ (čisti upori).« -/
theorem n1_grelnik_moc {Z U₁ U₂ U₃ A₁₂ A₂₃ A₃₁ A₁ A₂ A₃ G₁ G₂ G₃ I₁ : ℂ} (h : Nal Z U₁ U₂ U₃ A₁₂ A₂₃ A₃₁ A₁ A₂ A₃ G₁ G₂ G₃ I₁) : Pm U₁ G₁ + Pm U₂ G₂ + Pm U₃ G₃ = 3 * ‖U₁‖ * ‖G₁‖ ∧ Pm U₁ G₁ + Pm U₂ G₂ + Pm U₃ G₃ = 5000 ∧
    |3 * 230.94 * 7.217 - (5000 : ℝ)| < 0.5 ∧ Qm U₁ G₁ + Qm U₂ G₂ + Qm U₃ G₃ = 0 := by
  have k := na h
  exact ⟨by rw [k.2.2.2.2.2.2.1, k.2.2.2.2.2.1]; linear_combination (-3 / 32 : ℝ) * (om h.om).2.2.2, k.2.2.2.2.2.2.1, by norm_num [abs_lt], k.2.2.2.2.2.2.2⟩
example : ∃ U₁ U₂ U₃ G₁ G₂ G₃ : ℂ, Pm U₁ G₁ + Pm U₂ G₂ + Pm U₃ G₃ = 5000 := by obtain ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, h⟩ := nal_je; exact ⟨_, _, _, _, _, _, (n1_grelnik_moc h).2.1⟩
/-- Skupna moč iz dovoda (3·P ene faze) je vsota moči obeh bremen, posebej za P in Q.
trditev: UNI-UMFE-ET2/trifazni-sistemi#n1-vsota
besedilo: »b) Delovni in jalovi moči se seštejeta vsaka zase: $P = 12800\,\mathrm{W} + 5000\,\mathrm{W} = 17800\,\mathrm{W}$, $Q = 9600\,\mathrm{var}$.« -/
theorem n1_vsota {Z U₁ U₂ U₃ A₁₂ A₂₃ A₃₁ A₁ A₂ A₃ G₁ G₂ G₃ I₁ : ℂ} (h : Nal Z U₁ U₂ U₃ A₁₂ A₂₃ A₃₁ A₁ A₂ A₃ G₁ G₂ G₃ I₁) :
    3 * Pm U₁ I₁ = Pm (U₁ - U₂) A₁₂ + Pm (U₂ - U₃) A₂₃ + Pm (U₃ - U₁) A₃₁ + (Pm U₁ G₁ + Pm U₂ G₂ + Pm U₃ G₃) ∧ 3 * Pm U₁ I₁ = 17800 ∧
      3 * Qm U₁ I₁ = Qm (U₁ - U₂) A₁₂ + Qm (U₂ - U₃) A₂₃ + Qm (U₃ - U₁) A₃₁ + (Qm U₁ G₁ + Qm U₂ G₂ + Qm U₃ G₃) ∧ 3 * Qm U₁ I₁ = 9600 := by
  have k := na h
  have s := na_skup h
  exact ⟨by rw [s.1, k.2.2.2.1, k.2.2.2.2.2.2.1]; norm_num, s.1, by rw [s.2.1, k.2.2.2.2.1, k.2.2.2.2.2.2.2]; norm_num, s.2.1⟩
example : ∃ U I : ℂ, 3 * Pm U I = 17800 := by obtain ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, h⟩ := nal_je; exact ⟨_, _, (n1_vsota h).2.1⟩
/-- trditev: UNI-UMFE-ET2/trifazni-sistemi#n1-navidezna
besedilo: »Navidezna moč: $S = \sqrt{17800^2 + 9600^2}\,\mathrm{VA} \approx 20224\,\mathrm{VA}$.« -/
theorem n1_navidezna {Z U₁ U₂ U₃ A₁₂ A₂₃ A₃₁ A₁ A₂ A₃ G₁ G₂ G₃ I₁ : ℂ} (h : Nal Z U₁ U₂ U₃ A₁₂ A₂₃ A₃₁ A₁ A₂ A₃ G₁ G₂ G₃ I₁) : 3 * (‖U₁‖ * ‖I₁‖) = √(17800 ^ 2 + 9600 ^ 2) ∧ |√(17800 ^ 2 + 9600 ^ 2) - (20224 : ℝ)| < 0.5 :=
  ⟨(na_skup h).2.2.1, bl (na_skup h).2.2.2.2 (by norm_num) (by norm_num)⟩
example : ∃ U I : ℂ, 3 * (‖U‖ * ‖I‖) = √(17800 ^ 2 + 9600 ^ 2) := by obtain ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, h⟩ := nal_je; exact ⟨_, _, (n1_navidezna h).1⟩
/-- pomozno -/
theorem s3400 : 692.82 ≤ √3 * 400 ∧ √3 * 400 ≤ 692.82036 := by constructor <;> linarith [r3.1, r3.2]
/-- trditev: UNI-UMFE-ET2/trifazni-sistemi#n1-skupni-tok
besedilo: »Skupni tok v vodniku: $I_{\mathrm{v}} = \dfrac{S}{\sqrt{3}\, U_{\mathrm{m}}} = \dfrac{20224\,\mathrm{VA}}{\sqrt{3} \cdot 400\,\mathrm{V}} \approx 29{,}19\,\mathrm{A}$.« -/
theorem n1_skupni_tok {Z U₁ U₂ U₃ A₁₂ A₂₃ A₃₁ A₁ A₂ A₃ G₁ G₂ G₃ I₁ : ℂ} (h : Nal Z U₁ U₂ U₃ A₁₂ A₂₃ A₃₁ A₁ A₂ A₃ G₁ G₂ G₃ I₁) : ‖I₁‖ = √(17800 ^ 2 + 9600 ^ 2) / (√3 * ‖U₁ - U₂‖) ∧ |‖I₁‖ - 29.19| < 0.005 ∧
    |20224 / (√3 * 400) - 29.19| < 0.005 := by
  have k := na_skup h
  have i : ‖I₁‖ = √(17800 ^ 2 + 9600 ^ 2) / (√3 * 400) := by rw [eq_div_iff (by have := p3; positivity), ← k.2.2.2.1]; ring
  exact ⟨by rw [h.om.nap, i], by rw [i]; exact bl (mdl (by norm_num) (by norm_num) k.2.2.2.2 s3400) (by norm_num) (by norm_num), bl (mdl (by norm_num) (by norm_num) (mto (20224 : ℝ)) s3400) (by norm_num) (by norm_num)⟩
example : ∃ I : ℂ, |‖I‖ - 29.19| < 0.005 := by obtain ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, I, h⟩ := nal_je; exact ⟨I, (n1_skupni_tok h).2.1⟩
/-- trditev: UNI-UMFE-ET2/trifazni-sistemi#n1-skupni-faktor
besedilo: »Skupni faktor moči: $\cos\varphi = \dfrac{17800}{20224} \approx 0{,}880$.« -/
theorem n1_skupni_faktor {Z U₁ U₂ U₃ A₁₂ A₂₃ A₃₁ A₁ A₂ A₃ G₁ G₂ G₃ I₁ : ℂ} (h : Nal Z U₁ U₂ U₃ A₁₂ A₂₃ A₃₁ A₁ A₂ A₃ G₁ G₂ G₃ I₁) : cos (fi U₁ I₁) = 17800 / √(17800 ^ 2 + 9600 ^ 2) ∧ |cos (fi U₁ I₁) - 0.880| < 0.0005 := by
  have k := na_skup h
  have c : cos (fi U₁ I₁) = 17800 / √(17800 ^ 2 + 9600 ^ 2) := by rw [eq_div_iff (by positivity), ← k.2.2.1, ← k.1, Pm]; ring
  exact ⟨c, by rw [c]; exact bl (mdl (by norm_num) (by norm_num) (mto (17800 : ℝ)) k.2.2.2.2) (by norm_num) (by norm_num)⟩
example : ∃ U I : ℂ, |cos (fi U I) - 0.880| < 0.0005 := by obtain ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, h⟩ := nal_je; exact ⟨_, _, (n1_skupni_faktor h).2⟩
/-- pomozno -/
theorem k369 : |arccos 0.8 * 180 / π - 36.9| < 0.05 := by
  rw [Real.arccos_eq_arctan (by norm_num), show (1 : ℝ) - 0.8 ^ 2 = 0.6 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  have := stm (x := 0.6 / 0.8) (a := 1 / 7) (b := 1 / 7) (d := 8.1) (e := 0.05) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  norm_num at this ⊢; exact this
/-- trditev: UNI-UMFE-ET2/trifazni-sistemi#n1-vsota-velikosti
besedilo: »Vsota velikosti tokov bi bila $23{,}09\,\mathrm{A} + 7{,}217\,\mathrm{A} \approx 30{,}31\,\mathrm{A}$. Tokova sta kazalca: tok grelnika je v fazi s fazno napetostjo, tok motorja zaostaja za $\arccos 0{,}8 \approx 36{,}9^\circ$, zato je velikost vsote manjša.« -/
theorem n1_vsota_velikosti {Z U₁ U₂ U₃ A₁₂ A₂₃ A₃₁ A₁ A₂ A₃ G₁ G₂ G₃ I₁ : ℂ} (h : Nal Z U₁ U₂ U₃ A₁₂ A₂₃ A₃₁ A₁ A₂ A₃ G₁ G₂ G₃ I₁) : |‖A₁‖ + ‖G₁‖ - 30.31| < 0.005 ∧ I₁ = A₁ + G₁ ∧ ‖I₁‖ < ‖A₁‖ + ‖G₁‖ ∧
    fi U₁ G₁ = 0 ∧ fi U₁ A₁ = arccos 0.8 ∧ |arccos 0.8 * 180 / π - 36.9| < 0.05 := by
  have k := na h
  have u := om h.om
  have i := abs_lt.1 (n1_skupni_tok h).2.1
  have t := tr u.2.2.1 h.om.sis h.mot
  have a1 : A₁ ≠ 0 := norm_pos_iff.1 (by rw [k.2.1]; have := p3; positivity)
  have e : U₁ = ((1 / 3 : ℝ) : ℂ) * Z * A₁ := by push_cast; linear_combination (-1 / 3 : ℂ) * t.2.2.2.2.2.2.2.2.1.1
  refine ⟨?_, h.skup, ?_, by rw [(zv u.2.2.1 h.om.sis h.gre).2.2.2.2.2.2.1, (arg_R (by norm_num)).1], ?_, k369⟩
  · rw [k.2.1, k.2.2.2.2.2.1, abs_lt]; constructor <;> linarith [r3.1, r3.2, u.2.1.1, u.2.1.2]
  · rw [k.2.1, k.2.2.2.2.2.1]; linarith [r3.1, u.2.1.1, i.2]
  · rw [e, fi_Z a1, Complex.arg_real_mul _ (by norm_num)]; exact arg_c h.c h.ind
example : ∃ A G : ℂ, ‖A + G‖ < ‖A‖ + ‖G‖ := by obtain ⟨_, _, _, _, _, _, _, A, _, _, G, _, _, _, h⟩ := nal_je; exact ⟨A, G, h.skup ▸ (n1_vsota_velikosti h).2.2.1⟩
/-- Ista navitja Z v zvezdi (tokovi F).
trditev: UNI-UMFE-ET2/trifazni-sistemi#n1-zvezda
besedilo: »c) V zvezdi navitje dobi $230{,}94\,\mathrm{V}$: $I_{\mathrm{v}} = I_{\mathrm{f}} = \dfrac{230{,}94\,\mathrm{V}}{30\,\Omega} \approx 7{,}698\,\mathrm{A}$ in $P = 3 \cdot 230{,}94\,\mathrm{V} \cdot 7{,}698\,\mathrm{A} \cdot 0{,}8 \approx 4267\,\mathrm{W}$.« -/
theorem n1_zvezda {Z U₁ U₂ U₃ A₁₂ A₂₃ A₃₁ A₁ A₂ A₃ G₁ G₂ G₃ I₁ F₁ F₂ F₃ : ℂ} (h : Nal Z U₁ U₂ U₃ A₁₂ A₂₃ A₃₁ A₁ A₂ A₃ G₁ G₂ G₃ I₁) (z : Zvezda Z U₁ U₂ U₃ F₁ F₂ F₃) : ‖F₁‖ = ‖U₁‖ / 30 ∧ |‖F₁‖ - 7.698| < 0.0005 ∧
    Pm U₁ F₁ + Pm U₂ F₂ + Pm U₃ F₃ = 3 * ‖U₁‖ * ‖F₁‖ * 0.8 ∧ |Pm U₁ F₁ + Pm U₂ F₂ + Pm U₃ F₃ - 4267| < 0.5 := by
  have u := om h.om
  have k := zv u.2.2.1 h.om.sis z
  have i : ‖F₁‖ = ‖U₁‖ / 30 := by rw [k.2.2.2.1, h.nz]
  have p : Pm U₁ F₁ + Pm U₂ F₂ + Pm U₃ F₃ = 3 * ‖U₁‖ * ‖F₁‖ * 0.8 := by rw [k.2.2.2.2.2.2.2.1.2.1, k.2.2.2.2.2.2.2.1.2.2, k.2.2.2.2.2.2.2.1.1, h.c]; ring
  refine ⟨i, by rw [i]; exact bl (mdl (by norm_num) (by norm_num) u.2.1 (mto (30 : ℝ))) (by norm_num) (by norm_num), p, ?_⟩
  rw [p, i, show 3 * ‖U₁‖ * (‖U₁‖ / 30) * 0.8 = 0.08 * ‖U₁‖ ^ 2 by ring, u.2.2.2]; norm_num [abs_lt]
/-- pomozno -/
theorem nal_zv {Z U₁ U₂ U₃ A₁₂ A₂₃ A₃₁ A₁ A₂ A₃ G₁ G₂ G₃ I₁ : ℂ} (h : Nal Z U₁ U₂ U₃ A₁₂ A₂₃ A₃₁ A₁ A₂ A₃ G₁ G₂ G₃ I₁) : ∃ F₁ F₂ F₃ : ℂ, Zvezda Z U₁ U₂ U₃ F₁ F₂ F₃ := by
  have z := zv_je (tr (om h.om).2.2.1 h.om.sis h.mot).1 U₁
  rw [← h.om.sis.dva, ← h.om.sis.tri] at z; exact ⟨_, _, _, z⟩
example : ∃ F : ℂ, |‖F‖ - 7.698| < 0.0005 := by
  obtain ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, h⟩ := nal_je
  obtain ⟨F₁, _, _, z⟩ := nal_zv h; exact ⟨F₁, (n1_zvezda h z).2.1⟩
/-- trditev: UNI-UMFE-ET2/trifazni-sistemi#n1-odgovor
besedilo: »Odgovor: motor $23{,}1\,\mathrm{A}$; $12{,}8\,\mathrm{kW}$; $9{,}6\,\mathrm{kvar}$. Grelnik $7{,}22\,\mathrm{A}$; $5{,}0\,\mathrm{kW}$. Skupaj $P = 17{,}8\,\mathrm{kW}$, $Q = 9{,}6\,\mathrm{kvar}$, $S \approx 20{,}2\,\mathrm{kVA}$, $I_{\mathrm{v}} \approx 29{,}2\,\mathrm{A}$, $\cos\varphi \approx 0{,}88$. Motor v zvezdi bi imel tretjino toka v vodniku ($7{,}70\,\mathrm{A}$) in tretjino moči ($4{,}27\,\mathrm{kW}$).« -/
theorem n1_odgovor {Z U₁ U₂ U₃ A₁₂ A₂₃ A₃₁ A₁ A₂ A₃ G₁ G₂ G₃ I₁ F₁ F₂ F₃ : ℂ} (h : Nal Z U₁ U₂ U₃ A₁₂ A₂₃ A₃₁ A₁ A₂ A₃ G₁ G₂ G₃ I₁) (z : Zvezda Z U₁ U₂ U₃ F₁ F₂ F₃) : |‖A₁‖ - 23.1| < 0.05 ∧ |‖G₁‖ - 7.22| < 0.005 ∧
    3 * Pm U₁ I₁ = 17.8 * 10 ^ 3 ∧ 3 * Qm U₁ I₁ = 9.6 * 10 ^ 3 ∧ |3 * (‖U₁‖ * ‖I₁‖) - 20.2 * 10 ^ 3| < 0.05 * 10 ^ 3 ∧ |‖I₁‖ - 29.2| < 0.05 ∧ |cos (fi U₁ I₁) - 0.88| < 0.005 ∧
      ‖F₁‖ = ‖A₁‖ / 3 ∧ |‖F₁‖ - 7.70| < 0.005 ∧ Pm U₁ F₁ + Pm U₂ F₂ + Pm U₃ F₃ = (Pm (U₁ - U₂) A₁₂ + Pm (U₂ - U₃) A₂₃ + Pm (U₃ - U₁) A₃₁) / 3 ∧ |Pm U₁ F₁ + Pm U₂ F₂ + Pm U₃ F₃ - 4.27 * 10 ^ 3| < 0.005 * 10 ^ 3 := by
  have u := om h.om
  have a := abs_lt.1 (n1_motor_tok h).2.2.2.2
  have g := abs_lt.1 (n1_grelnik_tok h).2.2.2
  have s := na_skup h
  have i := abs_lt.1 (n1_skupni_tok h).2.1
  have c := abs_lt.1 (n1_skupni_faktor h).2
  have f := n1_zvezda h z
  have f1 := abs_lt.1 f.2.1
  have f2 := abs_lt.1 f.2.2.2
  have e := (p2_primerjava u.2.2.1 h.om.sis z h.mot).2.2.2
  refine ⟨?_, ?_, by rw [s.1]; norm_num, by rw [s.2.1]; norm_num, by rw [s.2.2.1]; exact bl s.2.2.2.2 (by norm_num) (by norm_num), ?_, ?_, by rw [e]; ring, ?_, ?_, ?_⟩
  · rw [abs_lt]; constructor <;> linarith [a.1, a.2]
  · rw [abs_lt]; constructor <;> linarith [g.1, g.2]
  · rw [abs_lt]; constructor <;> linarith [i.1, i.2]
  · rw [abs_lt]; constructor <;> linarith [c.1, c.2]
  · rw [abs_lt]; constructor <;> linarith [f1.1, f1.2]
  · rw [(na h).2.2.2.1, f.2.2.1, f.1]; linear_combination (0.08 : ℝ) * u.2.2.2
  · rw [abs_lt]; constructor <;> linarith [f2.1, f2.2]
example : ∃ F A : ℂ, ‖F‖ = ‖A‖ / 3 := by
  obtain ⟨_, _, _, _, _, _, _, A, _, _, _, _, _, _, h⟩ := nal_je
  obtain ⟨F₁, _, _, z⟩ := nal_zv h; exact ⟨F₁, A, (n1_odgovor h z).2.2.2.2.2.2.2.1⟩

/-! ## Naloga 2: izpeljava -/
/-- Razlika kazalcev obeh faz.
trditev: UNI-UMFE-ET2/trifazni-sistemi#n2-razlika
besedilo: »Fazni napetosti sta $\underline{U}_1 = U_{\mathrm{f}} \angle 0^\circ$ in $\underline{U}_2 = U_{\mathrm{f}} \angle -120^\circ$. Medfazna napetost je razlika kazalcev: $\underline{U}_{12} = \underline{U}_1 - \underline{U}_2$.« -/
theorem n2_razlika {U₁ U₂ U₃ : ℂ} {Uf : ℝ} (hU : U₁ = Uf * kot 0) (h : Sis U₁ U₂ U₃) : U₂ = Uf * kot (-(120 * π / 180)) ∧ U₁ - U₂ = (Uf : ℂ) * (1 - kot (-(120 * π / 180))) := by
  have e : U₂ = Uf * kot (-(120 * π / 180)) := by rw [h.dva, hU, kot0, mul_one]; congr 2; ring
  exact ⟨e, by rw [e, hU, kot0]; ring⟩
example := n2_razlika (Uf := 1) rfl (sis_je _)
/-- Trikotnik s krakoma U₁, U₂: kota ob osnovnici sta 30° (arg količnikov stranic), osnovnica je 2U cos 30° = √3·U.
trditev: UNI-UMFE-ET2/trifazni-sistemi#n2-trikotnik
besedilo: »Kazalca sta kraka enakokrakega trikotnika s kotom $120^\circ$ ob vrhu, razlika je njegova osnovnica. Kota ob osnovnici sta $30^\circ$, zato je osnovnica dolga $2 U_{\mathrm{f}} \cos 30^\circ = \sqrt{3}\, U_{\mathrm{f}}$.« -/
theorem n2_trikotnik {U₁ U₂ U₃ : ℂ} (hU : U₁ ≠ 0) (h : Sis U₁ U₂ U₃) : ‖U₁‖ = ‖U₂‖ ∧ |fi U₂ U₁| = 120 * π / 180 ∧ |fi (U₁ - U₂) U₁| = 30 * π / 180 ∧ |fi (U₂ - U₁) U₂| = 30 * π / 180 ∧
    ‖U₁ - U₂‖ = 2 * ‖U₁‖ * cos (30 * π / 180) ∧ 2 * ‖U₁‖ * cos (30 * π / 180) = √3 * ‖U₁‖ := by
  have p := Real.pi_pos
  have k := medfazna_razlika hU h
  have m := sis h
  have a : fi (U₁ - U₂) U₁ = π / 6 := by rw [fi, m.1, mul_div_cancel_right₀ _ hU, Complex.arg_real_mul _ p3, kot_arg (by linarith) (by linarith)]
  have b : fi (U₂ - U₁) U₂ = -(π / 6) := by
    have g : kot (-(π / 6)) * kot (-(2 * π / 3)) = -kot (π / 6) := by rw [km, k30m, k30]; push_cast; linear_combination (1 / 4 : ℂ) * (√3 : ℂ) * Complex.I_sq - (1 / 4 : ℂ) * Complex.I * q3c
    have e : U₂ - U₁ = (√3 : ℂ) * kot (-(π / 6)) * U₂ := by rw [h.dva]; linear_combination (-U₁) * raz30 - (√3 : ℂ) * U₁ * g
    rw [fi, e, mul_div_cancel_right₀ _ (by rw [h.dva]; exact mul_ne_zero hU (kot_ne _)), Complex.arg_real_mul _ p3, kot_arg (by linarith) (by linarith)]
  refine ⟨m.2.2.2.2.1.symm, by rw [k.2.2.2, abs_neg, abs_of_pos (by positivity)], by rw [a, abs_of_pos (by positivity)]; ring, by rw [b, abs_neg, abs_of_pos (by positivity)]; ring, k.1, by rw [← k.1, m.2.2.2.1]⟩
example := n2_trikotnik one_ne_zero (sis_je 1)
/-- Kompleksni račun in prehitevanje za 30°.
trditev: UNI-UMFE-ET2/trifazni-sistemi#n2-kompleksno
besedilo: »Enako s kompleksnim računom: $1 - \left(-\tfrac{1}{2} - \mathrm j \tfrac{\sqrt{3}}{2}\right) = \tfrac{3}{2} + \mathrm j \tfrac{\sqrt{3}}{2}$, velikost je $\sqrt{\tfrac{9}{4} + \tfrac{3}{4}} = \sqrt{3}$. Torej $U_{\mathrm{m}} = \sqrt{3}\, U_{\mathrm{f}}$, kazalec $\underline{U}_{12}$ pa prehiteva $\underline{U}_1$ za $30^\circ$.« -/
theorem n2_kompleksno {U₁ U₂ U₃ : ℂ} (hU : U₁ ≠ 0) (h : Sis U₁ U₂ U₃) : (1 : ℂ) - (-(1 / 2) - Complex.I * (√3 / 2)) = 3 / 2 + Complex.I * (√3 / 2) ∧ ‖((3 / 2 : ℝ) : ℂ) + Complex.I * ((√3 / 2 : ℝ) : ℂ)‖ = √(9 / 4 + 3 / 4) ∧
    √(9 / 4 + 3 / 4) = √(3 : ℝ) ∧ ‖U₁ - U₂‖ = √3 * ‖U₁‖ ∧ fi (U₁ - U₂) U₁ = 30 * π / 180 := by
  have p := Real.pi_pos
  refine ⟨by ring, by rw [norm_ab, div_pow √3, Real.sq_sqrt (by norm_num)]; norm_num, by norm_num, (sis h).2.2.2.1, ?_⟩
  rw [fi, (sis h).1, mul_div_cancel_right₀ _ hU, Complex.arg_real_mul _ p3, kot_arg (by linarith) (by linarith)]; ring
example := n2_kompleksno one_ne_zero (sis_je 1)
/-- Vsaka impedanca (napetost Z·Iₖ, tok Iₖ, enake velikosti) prejme isto moč; skupaj 3UI cos φ.
trditev: UNI-UMFE-ET2/trifazni-sistemi#n2-tri-faze
besedilo: »Vsaka faza simetričnega bremena prejme $U_{\mathrm{f}} I_{\mathrm{f}} \cos\varphi$, kjer sta $U_{\mathrm{f}}$ in $I_{\mathrm{f}}$ napetost in tok ene impedance. Skupaj: $P = 3\, U_{\mathrm{f}} I_{\mathrm{f}} \cos\varphi$.« -/
theorem n2_tri_faze {Z I₁ I₂ I₃ : ℂ} (hI : I₁ ≠ 0) (h : Sis I₁ I₂ I₃) : Pm (Z * I₁) I₁ = ‖Z * I₁‖ * ‖I₁‖ * cos (Complex.arg Z) ∧ Pm (Z * I₂) I₂ = Pm (Z * I₁) I₁ ∧ Pm (Z * I₃) I₃ = Pm (Z * I₁) I₁ ∧
    Pm (Z * I₁) I₁ + Pm (Z * I₂) I₂ + Pm (Z * I₃) I₃ = 3 * ‖Z * I₁‖ * ‖I₁‖ * cos (Complex.arg Z) := by
  have k := sis h
  have a := (moc_Z (Z := Z) hI).1
  have b := (moc_Z (Z := Z) (show I₂ ≠ 0 by rw [h.dva]; exact mul_ne_zero hI (kot_ne _))).1
  have c := (moc_Z (Z := Z) (show I₃ ≠ 0 by rw [h.tri]; exact mul_ne_zero hI (kot_ne _))).1
  rw [norm_mul, k.2.2.2.2.1, ← norm_mul] at b
  rw [norm_mul, k.2.2.2.2.2.1, ← norm_mul] at c
  exact ⟨a, b.trans a.symm, c.trans a.symm, by rw [a, b, c]; ring⟩
example := n2_tri_faze (Z := 1) one_ne_zero (sis_je 1)
/-- trditev: UNI-UMFE-ET2/trifazni-sistemi#n2-zvezda
besedilo: »Zvezda: $U_{\mathrm{f}} = U_{\mathrm{m}}/\sqrt{3}$ in $I_{\mathrm{f}} = I_{\mathrm{v}}$, zato $P = 3 \cdot \dfrac{U_{\mathrm{m}}}{\sqrt{3}} \cdot I_{\mathrm{v}} \cos\varphi = \sqrt{3}\, U_{\mathrm{m}} I_{\mathrm{v}} \cos\varphi$.« -/
theorem n2_zvezda {Z U₁ U₂ U₃ I₁ I₂ I₃ : ℂ} (hU : U₁ ≠ 0) (s : Sis U₁ U₂ U₃) (h : Zvezda Z U₁ U₂ U₃ I₁ I₂ I₃) : ‖U₁‖ = ‖U₁ - U₂‖ / √3 ∧
    Pm U₁ I₁ + Pm U₂ I₂ + Pm U₃ I₃ = 3 * (‖U₁ - U₂‖ / √3) * ‖I₁‖ * cos (Complex.arg Z) ∧ 3 * (‖U₁ - U₂‖ / √3) * ‖I₁‖ * cos (Complex.arg Z) = √3 * ‖U₁ - U₂‖ * ‖I₁‖ * cos (Complex.arg Z) := by
  have a := (zv hU s h).2.2.2.2.2.2.2.1
  have u : ‖U₁‖ = ‖U₁ - U₂‖ / √3 := by rw [(sis s).2.2.2.1, mul_div_cancel_left₀ _ p3.ne']
  exact ⟨u, by rw [a.2.1, a.2.2, a.1, ← u]; ring, (vstavljanje (Um := ‖U₁ - U₂‖) (Iv := ‖I₁‖) (c := cos (Complex.arg Z))).2.1 rfl rfl⟩
example := n2_zvezda one_ne_zero (sis_je 1) (zv_je one_ne_zero 1)
/-- trditev: UNI-UMFE-ET2/trifazni-sistemi#n2-trikot
besedilo: »Trikot: $U_{\mathrm{f}} = U_{\mathrm{m}}$ in $I_{\mathrm{f}} = I_{\mathrm{v}}/\sqrt{3}$, zato $P = 3 \cdot U_{\mathrm{m}} \cdot \dfrac{I_{\mathrm{v}}}{\sqrt{3}} \cos\varphi = \sqrt{3}\, U_{\mathrm{m}} I_{\mathrm{v}} \cos\varphi$.« -/
theorem n2_trikot {Z U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃ : ℂ} (hU : U₁ ≠ 0) (s : Sis U₁ U₂ U₃) (h : Trikot Z U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃) : ‖Z * I₁₂‖ = ‖U₁ - U₂‖ ∧ ‖I₁₂‖ = ‖I₁‖ / √3 ∧
    Pm (U₁ - U₂) I₁₂ + Pm (U₂ - U₃) I₂₃ + Pm (U₃ - U₁) I₃₁ = 3 * ‖U₁ - U₂‖ * (‖I₁‖ / √3) * cos (Complex.arg Z) ∧
      3 * ‖U₁ - U₂‖ * (‖I₁‖ / √3) * cos (Complex.arg Z) = √3 * ‖U₁ - U₂‖ * ‖I₁‖ * cos (Complex.arg Z) := by
  have k := tr hU s h
  obtain ⟨b1, b2, b3⟩ := k.2.2.2.2.2.2.2.2.2.2.1
  have i : ‖I₁₂‖ = ‖I₁‖ / √3 := by rw [k.2.2.2.2.2.2.1, mul_div_cancel_left₀ _ p3.ne']
  exact ⟨by rw [h.z12], i, by rw [b2, b3, b1, ← i]; ring, by linear_combination (‖U₁ - U₂‖ * ‖I₁‖ * cos (Complex.arg Z)) * (vstavljanje (Uf := 0) (If := 0) (Um := 0) (Iv := 0) (c := 0)).1⟩
example := n2_trikot one_ne_zero (sis_je 1) (tr_je one_ne_zero _ _ _)
/-- Skupni odgovor: razmerje napetosti, isti izraz za moč, kot φ in dodatni zamik (breme z |φ| ≤ 90°).
trditev: UNI-UMFE-ET2/trifazni-sistemi#n2-odgovor
besedilo: »Odgovor: $U_{\mathrm{m}} = \sqrt{3}\, U_{\mathrm{f}}$; izraz za moč je pri obeh vezavah enak, ker je faktor $\sqrt{3}$ enkrat pri napetosti in drugič pri toku. Kot $\varphi$ je kot impedance ene faze bremena, to je kot med napetostjo in tokom iste impedance. Ni kot med $U_{\mathrm{m}}$ in $I_{\mathrm{v}}$, ker je med njima pri simetričnem bremenu dodaten zamik $30^\circ$.« -/
theorem n2_odgovor {Z U₁ U₂ U₃ F₁ F₂ F₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃ : ℂ} (hU : U₁ ≠ 0) (hZ : |Complex.arg Z| ≤ π / 2) (s : Sis U₁ U₂ U₃) (z : Zvezda Z U₁ U₂ U₃ F₁ F₂ F₃) (h : Trikot Z U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃) :
    ‖U₁ - U₂‖ = √3 * ‖U₁‖ ∧ Pm U₁ F₁ + Pm U₂ F₂ + Pm U₃ F₃ = √3 * ‖U₁ - U₂‖ * ‖F₁‖ * cos (Complex.arg Z) ∧ Pm (U₁ - U₂) I₁₂ + Pm (U₂ - U₃) I₂₃ + Pm (U₃ - U₁) I₃₁ = √3 * ‖U₁ - U₂‖ * ‖I₁‖ * cos (Complex.arg Z) ∧
      fi U₁ F₁ = Complex.arg Z ∧ fi (U₁ - U₂) I₁₂ = Complex.arg Z ∧ fi (U₁ - U₂) F₁ = Complex.arg Z + 30 * π / 180 ∧ fi (U₁ - U₂) I₁ = Complex.arg Z + 30 * π / 180 ∧ fi (U₁ - U₂) I₁ ≠ Complex.arg Z := by
  have m := moc_medfazno hU s z h
  have j := jalova_navidezna hU s z h
  have d := dodaten_zamik hU hZ s z h
  exact ⟨(sis s).2.2.2.1, m.1, m.2, j.2.2.2.1, j.2.2.2.2, d.1, d.2.1, by rw [d.2.1]; linarith [Real.pi_pos]⟩
example := n2_odgovor (Z := 1) one_ne_zero (by rw [Complex.arg_one, abs_zero]; have := Real.pi_pos; positivity) (sis_je 1) (zv_je one_ne_zero 1) (tr_je one_ne_zero _ _ _)

/-! ## Naloga 3: nesimetrična zvezda z ničelnim vodnikom -/
/-- Grelniki 23, 23 in 46 Ω na faznih napetostih 230 V; ničelni vodnik drži zvezdišče na potencialu 0. -/
structure Nic (U₁ U₂ U₃ I₁ I₂ I₃ In : ℂ) : Prop where
  u1 : U₁ = ((230 : ℝ) : ℂ)
  s : Sis U₁ U₂ U₃
  e1 : U₁ = ((23 : ℝ) : ℂ) * I₁
  e2 : U₂ = ((23 : ℝ) : ℂ) * I₂
  e3 : U₃ = ((46 : ℝ) : ℂ) * I₃
  n : In = I₁ + I₂ + I₃
/-- pomozno -/
theorem nic {U₁ U₂ U₃ I₁ I₂ I₃ In : ℂ} (h : Nic U₁ U₂ U₃ I₁ I₂ I₃ In) : I₁ = ((10 : ℝ) : ℂ) ∧ I₂ = ((10 : ℝ) : ℂ) * kot (-(2 * π / 3)) ∧ I₃ = ((5 : ℝ) : ℂ) * kot (2 * π / 3) ∧
    In = ((2.5 : ℝ) : ℂ) + Complex.I * ((-(5 * (√3 / 2)) : ℝ) : ℂ) := by
  have a : I₁ = ((10 : ℝ) : ℂ) := mul_left_cancel₀ (arg_R (R := 23) (by norm_num)).2.2 (by rw [← h.e1, h.u1]; norm_num)
  have b : I₂ = ((10 : ℝ) : ℂ) * kot (-(2 * π / 3)) := mul_left_cancel₀ (arg_R (R := 23) (by norm_num)).2.2 (by rw [← h.e2, h.s.dva, h.u1, ← mul_assoc]; norm_num)
  have c : I₃ = ((5 : ℝ) : ℂ) * kot (2 * π / 3) := mul_left_cancel₀ (arg_R (R := 46) (by norm_num)).2.2 (by rw [← h.e3, h.s.tri, h.u1, ← mul_assoc]; norm_num)
  exact ⟨a, b, c, by rw [h.n, a, b, c, km, kp]; push_cast; ring⟩
/-- pomozno -/
theorem nic_je : ∃ U₁ U₂ U₃ I₁ I₂ I₃ In : ℂ, Nic U₁ U₂ U₃ I₁ I₂ I₃ In := by
  have a := (arg_R (R := 23) (by norm_num)).2.2
  have b := (arg_R (R := 46) (by norm_num)).2.2
  exact ⟨_, _, _, _ / ((23 : ℝ) : ℂ), _ / ((23 : ℝ) : ℂ), _ / ((46 : ℝ) : ℂ), _, rfl, sis_je _, (mul_div_cancel₀ _ a).symm, (mul_div_cancel₀ _ a).symm, (mul_div_cancel₀ _ b).symm, rfl⟩
/-- pomozno -/
theorem nic_n {U₁ U₂ U₃ I₁ I₂ I₃ In : ℂ} (h : Nic U₁ U₂ U₃ I₁ I₂ I₃ In) : ‖U₁‖ = 230 ∧ ‖U₂‖ = 230 ∧ ‖U₃‖ = 230 ∧ ‖I₁‖ = 10 ∧ ‖I₂‖ = 10 ∧ ‖I₃‖ = 5 := by
  have k := nic h
  have u : ‖U₁‖ = 230 := by rw [h.u1, (arg_R (by norm_num)).2.1]
  exact ⟨u, (sis h.s).2.2.2.2.1.trans u, (sis h.s).2.2.2.2.2.1.trans u, by rw [k.1, (arg_R (by norm_num)).2.1], by rw [k.2.1, norm_mul, kot_norm, (arg_R (by norm_num)).2.1, mul_one],
    by rw [k.2.2.1, norm_mul, kot_norm, (arg_R (by norm_num)).2.1, mul_one]⟩
/-- trditev: UNI-UMFE-ET2/trifazni-sistemi#n3-tokovi
besedilo: »vsak grelnik dobi $230\,\mathrm{V}$: $I_1 = I_2 = \dfrac{230\,\mathrm{V}}{23\,\Omega} = 10\,\mathrm{A}$, $I_3 = \dfrac{230\,\mathrm{V}}{46\,\Omega} = 5\,\mathrm{A}$« -/
theorem n3_tokovi {U₁ U₂ U₃ I₁ I₂ I₃ In : ℂ} (h : Nic U₁ U₂ U₃ I₁ I₂ I₃ In) : ‖U₁‖ = 230 ∧ ‖U₂‖ = 230 ∧ ‖U₃‖ = 230 ∧ ‖I₁‖ = 230 / 23 ∧ ‖I₂‖ = 230 / 23 ∧ (230 : ℝ) / 23 = 10 ∧ ‖I₃‖ = 230 / 46 ∧ (230 : ℝ) / 46 = 5 := by
  have n := nic_n h
  exact ⟨n.1, n.2.1, n.2.2.1, by rw [n.2.2.2.1]; norm_num, by rw [n.2.2.2.2.1]; norm_num, by norm_num, by rw [n.2.2.2.2.2]; norm_num, by norm_num⟩
example : ∃ I : ℂ, ‖I‖ = 230 / 23 := by obtain ⟨_, _, _, I, _, _, _, h⟩ := nic_je; exact ⟨I, (n3_tokovi h).2.2.2.1⟩
/-- trditev: UNI-UMFE-ET2/trifazni-sistemi#n3-koti
besedilo: »Grelniki so upori, zato je vsak tok v fazi s svojo fazno napetostjo: $\underline{I}_1 = 10\,\mathrm{A} \angle 0^\circ$, $\underline{I}_2 = 10\,\mathrm{A} \angle -120^\circ$, $\underline{I}_3 = 5\,\mathrm{A} \angle 120^\circ$.« -/
theorem n3_koti {U₁ U₂ U₃ I₁ I₂ I₃ In : ℂ} (h : Nic U₁ U₂ U₃ I₁ I₂ I₃ In) : fi U₁ I₁ = 0 ∧ fi U₂ I₂ = 0 ∧ fi U₃ I₃ = 0 ∧ I₁ = ((10 : ℝ) : ℂ) * kot 0 ∧ I₂ = ((10 : ℝ) : ℂ) * kot (-(120 * π / 180)) ∧
    I₃ = ((5 : ℝ) : ℂ) * kot (120 * π / 180) := by
  have k := nic h
  have n := nic_n h
  have z : ∀ {I : ℂ} {r : ℝ}, ‖I‖ = r → 0 < r → I ≠ 0 := fun {I r} e hr => norm_pos_iff.1 (by rw [e]; exact hr)
  exact ⟨by rw [h.e1, fi_Z (z n.2.2.2.1 (by norm_num)), (arg_R (by norm_num)).1], by rw [h.e2, fi_Z (z n.2.2.2.2.1 (by norm_num)), (arg_R (by norm_num)).1],
    by rw [h.e3, fi_Z (z n.2.2.2.2.2 (by norm_num)), (arg_R (by norm_num)).1], by rw [k.1, kot0, mul_one], by rw [k.2.1]; congr 2; ring, by rw [k.2.2.1]; congr 2; ring⟩
example : ∃ U I : ℂ, fi U I = 0 := by obtain ⟨U, _, _, I, _, _, _, h⟩ := nic_je; exact ⟨U, I, (n3_koti h).1⟩
/-- trditev: UNI-UMFE-ET2/trifazni-sistemi#n3-komponente
besedilo: »V komponentah: $\underline{I}_1 = 10\,\mathrm{A}$, $\underline{I}_2 = (-5 - \mathrm j\, 8{,}66)\,\mathrm{A}$, $\underline{I}_3 = (-2{,}5 + \mathrm j\, 4{,}33)\,\mathrm{A}$.« -/
theorem n3_komponente {U₁ U₂ U₃ I₁ I₂ I₃ In : ℂ} (h : Nic U₁ U₂ U₃ I₁ I₂ I₃ In) : I₁ = ((10 : ℝ) : ℂ) ∧ I₂.re = -5 ∧ |I₂.im - -8.66| < 0.005 ∧ I₃.re = -2.5 ∧ |I₃.im - 4.33| < 0.005 := by
  have k := nic h
  have r := r3
  rw [k.2.1, k.2.2.1, km, kp, Complex.re_ofReal_mul, Complex.im_ofReal_mul, Complex.re_ofReal_mul, Complex.im_ofReal_mul, re_ab, re_ab, im_ab, im_ab]
  refine ⟨k.1, by norm_num, ?_, by norm_num, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith [r.1, r.2]
example : ∃ I : ℂ, I.re = -5 := by obtain ⟨_, _, _, _, I, _, _, h⟩ := nic_je; exact ⟨I, (n3_komponente h).2.1⟩
/-- trditev: UNI-UMFE-ET2/trifazni-sistemi#n3-nicelni
besedilo: »Tok v ničelnem vodniku je vsota kazalcev: $\underline{I}_{\mathrm N} = (10 - 5 - 2{,}5)\,\mathrm{A} + \mathrm j\,(-8{,}66 + 4{,}33)\,\mathrm{A} = (2{,}5 - \mathrm j\, 4{,}33)\,\mathrm{A}$.« -/
theorem n3_nicelni {U₁ U₂ U₃ I₁ I₂ I₃ In : ℂ} (h : Nic U₁ U₂ U₃ I₁ I₂ I₃ In) : In = I₁ + I₂ + I₃ ∧ In.re = 10 - 5 - 2.5 ∧ In.re = 2.5 ∧ In.im = I₂.im + I₃.im ∧ |In.im - -4.33| < 0.005 ∧ (-8.66 : ℝ) + 4.33 = -4.33 := by
  have k := (nic h).2.2.2
  have r := r3
  refine ⟨h.n, by rw [k, re_ab]; norm_num, by rw [k, re_ab], by rw [h.n, Complex.add_im, Complex.add_im, (nic h).1, Complex.ofReal_im, zero_add], ?_, by norm_num⟩
  rw [k, im_ab, abs_lt]; constructor <;> linarith [r.1, r.2]
example : ∃ I : ℂ, I.re = 2.5 := by obtain ⟨_, _, _, _, _, _, I, h⟩ := nic_je; exact ⟨I, (n3_nicelni h).2.2.1⟩
/-- Vsota v polarni obliki je natanko 5∠−60°.
pomozno -/
theorem nic_p {U₁ U₂ U₃ I₁ I₂ I₃ In : ℂ} (h : Nic U₁ U₂ U₃ I₁ I₂ I₃ In) : In = ((5 : ℝ) : ℂ) * kot (-(π / 3)) := by
  rw [(nic h).2.2.2, kot_ab, Real.cos_neg, Real.sin_neg, Real.cos_pi_div_three, Real.sin_pi_div_three, show (2.5 : ℝ) = 5 * (1 / 2) by norm_num]; push_cast; ring
/-- Velikost je natanko 5 A.
trditev: UNI-UMFE-ET2/trifazni-sistemi#n3-velikost
besedilo: »Velikost: $I_{\mathrm N} = \sqrt{2{,}5^2 + 4{,}33^2}\,\mathrm{A} \approx 5\,\mathrm{A}$, kot $-60^\circ$.« -/
theorem n3_velikost {U₁ U₂ U₃ I₁ I₂ I₃ In : ℂ} (h : Nic U₁ U₂ U₃ I₁ I₂ I₃ In) : ‖In‖ = 5 ∧ |√(2.5 ^ 2 + 4.33 ^ 2) - (5 : ℝ)| < 0.005 ∧ Complex.arg In * 180 / π = -60 := by
  have p := Real.pi_pos
  have k := arg_rk (r := 5) (θ := -(π / 3)) (by norm_num) (by linarith) (by linarith)
  rw [nic_p h]
  exact ⟨k.2.1, bl (mkr 4.999 5 (mto _) (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num), by rw [k.1]; field_simp; norm_num⟩
example : ∃ I : ℂ, ‖I‖ = 5 := by obtain ⟨_, _, _, _, _, _, I, h⟩ := nic_je; exact ⟨I, (n3_velikost h).1⟩
/-- trditev: UNI-UMFE-ET2/trifazni-sistemi#n3-hitreje
besedilo: »Hitrejša pot: $\underline{I}_3$ zapišemo kot $10\,\mathrm{A} \angle 120^\circ - 5\,\mathrm{A} \angle 120^\circ$. Trije enaki tokovi po $10\,\mathrm{A}$ dajo vsoto nič, ostane $-5\,\mathrm{A} \angle 120^\circ = 5\,\mathrm{A} \angle -60^\circ$.« -/
theorem n3_hitreje {U₁ U₂ U₃ I₁ I₂ I₃ In : ℂ} (h : Nic U₁ U₂ U₃ I₁ I₂ I₃ In) : I₃ = 10 * kot (2 * π / 3) - 5 * kot (2 * π / 3) ∧ 10 + 10 * kot (-(2 * π / 3)) + 10 * kot (2 * π / 3) = 0 ∧ In = -(5 * kot (2 * π / 3)) ∧
    -(5 * kot (2 * π / 3)) = 5 * kot (-(π / 3)) := by
  have k := nic h
  have e : In = -(5 * kot (2 * π / 3)) := by rw [h.n, k.1, k.2.1, k.2.2.1]; push_cast; linear_combination (10 : ℂ) * vsota0
  exact ⟨by rw [k.2.2.1]; push_cast; ring, by linear_combination (10 : ℂ) * vsota0, e, by rw [← e, nic_p h]; push_cast; rfl⟩
example : ∃ I : ℂ, I = -(5 * kot (2 * π / 3)) := by obtain ⟨_, _, _, _, _, _, I, h⟩ := nic_je; exact ⟨I, (n3_hitreje h).2.2.1⟩
/-- Skupna moč; trifazni izraz s tokom katerega koli vodnika da drugo vrednost.
trditev: UNI-UMFE-ET2/trifazni-sistemi#n3-moc
besedilo: »b) Bremena niso enaka, zato moči faz seštejemo posebej: $P = 230\,\mathrm{V} \cdot 10\,\mathrm{A} + 230\,\mathrm{V} \cdot 10\,\mathrm{A} + 230\,\mathrm{V} \cdot 5\,\mathrm{A} = 5750\,\mathrm{W}$. Izraz $\sqrt{3}\, U_{\mathrm{m}} I_{\mathrm{v}} \cos\varphi$ tu ne velja, ker tokovi v vodnikih niso enaki.« -/
theorem n3_moc {U₁ U₂ U₃ I₁ I₂ I₃ In : ℂ} (h : Nic U₁ U₂ U₃ I₁ I₂ I₃ In) : Pm U₁ I₁ + Pm U₂ I₂ + Pm U₃ I₃ = 230 * 10 + 230 * 10 + 230 * 5 ∧ Pm U₁ I₁ + Pm U₂ I₂ + Pm U₃ I₃ = 5750 ∧
    √3 * ‖U₁ - U₂‖ * ‖I₁‖ * cos (fi U₁ I₁) ≠ 5750 ∧ √3 * ‖U₁ - U₂‖ * ‖I₃‖ * cos (fi U₃ I₃) ≠ 5750 ∧ ‖I₃‖ ≠ ‖I₁‖ := by
  have n := nic_n h
  have k := n3_koti h
  have p : Pm U₁ I₁ + Pm U₂ I₂ + Pm U₃ I₃ = 230 * 10 + 230 * 10 + 230 * 5 := by
    rw [Pm, Pm, Pm, k.1, k.2.1, k.2.2.1, n.1, n.2.1, n.2.2.1, n.2.2.2.1, n.2.2.2.2.1, n.2.2.2.2.2, Real.cos_zero]; ring
  refine ⟨p, by rw [p]; norm_num, ?_, ?_, by rw [n.2.2.2.1, n.2.2.2.2.2]; norm_num⟩
  · rw [(sis h.s).2.2.2.1, n.1, n.2.2.2.1, k.1, Real.cos_zero, ← mul_assoc, q3]; norm_num
  · rw [(sis h.s).2.2.2.1, n.1, n.2.2.2.2.2, k.2.2.1, Real.cos_zero, ← mul_assoc, q3]; norm_num
example : ∃ U₁ U₂ U₃ I₁ I₂ I₃ : ℂ, Pm U₁ I₁ + Pm U₂ I₂ + Pm U₃ I₃ = 5750 := by obtain ⟨_, _, _, _, _, _, _, h⟩ := nic_je; exact ⟨_, _, _, _, _, _, (n3_moc h).2.1⟩
/-- trditev: UNI-UMFE-ET2/trifazni-sistemi#n3-enaki
besedilo: »c) Pri enakih grelnikih so tokovi enako veliki in zamaknjeni za $120^\circ$. Taki kazalci tvorijo enakostranični trikotnik, zato je njihova vsota nič: $1 + \left(-\tfrac{1}{2} - \mathrm j \tfrac{\sqrt{3}}{2}\right) + \left(-\tfrac{1}{2} + \mathrm j \tfrac{\sqrt{3}}{2}\right) = 0$.« -/
theorem n3_enaki {Z U₁ U₂ U₃ I₁ I₂ I₃ : ℂ} (hU : U₁ ≠ 0) (s : Sis U₁ U₂ U₃) (h : Zvezda Z U₁ U₂ U₃ I₁ I₂ I₃) : ‖I₂‖ = ‖I₁‖ ∧ ‖I₃‖ = ‖I₁‖ ∧ Sis I₁ I₂ I₃ ∧ I₁ + I₂ + I₃ = 0 ∧
    ‖I₁ - I₂‖ = ‖I₂ - I₃‖ ∧ ‖I₂ - I₃‖ = ‖I₃ - I₁‖ ∧ (1 : ℂ) + (-(1 / 2) - Complex.I * (√3 / 2)) + (-(1 / 2) + Complex.I * (√3 / 2)) = 0 := by
  have k := zv hU s h
  have m := sis k.2.2.1
  exact ⟨k.2.2.2.2.1, k.2.2.2.2.2.1, k.2.2.1, m.2.2.2.2.2.2.1, m.2.2.2.2.2.2.2.1.symm, m.2.2.2.2.2.2.2.1.trans m.2.2.2.2.2.2.2.2.symm, by ring⟩
example := n3_enaki one_ne_zero (sis_je 1) (zv_je one_ne_zero 1)
/-- trditev: UNI-UMFE-ET2/trifazni-sistemi#n3-odgovor
besedilo: »v faznih vodnikih teče $10\,\mathrm{A}$, $10\,\mathrm{A}$ in $5\,\mathrm{A}$, v ničelnem vodniku $5\,\mathrm{A}$ (ne $25\,\mathrm{A}$ in ne nič); skupna moč je $5{,}75\,\mathrm{kW}$« -/
theorem n3_odgovor {U₁ U₂ U₃ I₁ I₂ I₃ In : ℂ} (h : Nic U₁ U₂ U₃ I₁ I₂ I₃ In) : ‖I₁‖ = 10 ∧ ‖I₂‖ = 10 ∧ ‖I₃‖ = 5 ∧ ‖In‖ = 5 ∧ ‖I₁‖ + ‖I₂‖ + ‖I₃‖ = 25 ∧ In ≠ 0 ∧ Pm U₁ I₁ + Pm U₂ I₂ + Pm U₃ I₃ = 5.75 * 10 ^ 3 := by
  have n := nic_n h
  have v := (n3_velikost h).1
  exact ⟨n.2.2.2.1, n.2.2.2.2.1, n.2.2.2.2.2, v, by rw [n.2.2.2.1, n.2.2.2.2.1, n.2.2.2.2.2]; norm_num, norm_pos_iff.1 (by rw [v]; norm_num), by rw [(n3_moc h).2.1]; norm_num⟩
example : ∃ I : ℂ, ‖I‖ = 5 ∧ I ≠ 0 := by obtain ⟨_, _, _, _, _, _, I, h⟩ := nic_je; exact ⟨I, (n3_odgovor h).2.2.2.1, (n3_odgovor h).2.2.2.2.2.1⟩

/-! ## Na sliki, v stroki, bolj natančno -/
/-- Stranice trikotnika s konicami U₁, U₂, U₃ so medfazne napetosti; vse so enako dolge.
trditev: UNI-UMFE-ET2/trifazni-sistemi#slika-stranice
besedilo: »Vsaka stranica trikotnika je ena medfazna napetost. Daljica od konice na $4$ do konice na $12$ je $\underline{U}_{12} = \underline{U}_1 - \underline{U}_2$.« -/
theorem slika_stranice {U₁ U₂ U₃ : ℂ} (h : Sis U₁ U₂ U₃) : dist U₁ U₂ = ‖U₁ - U₂‖ ∧ dist U₂ U₃ = ‖U₂ - U₃‖ ∧ dist U₃ U₁ = ‖U₃ - U₁‖ ∧ dist U₁ U₂ = dist U₂ U₃ ∧ dist U₂ U₃ = dist U₃ U₁ ∧ U₂ + (U₁ - U₂) = U₁ := by
  have m := sis h
  simp only [dist_eq_norm]
  exact ⟨trivial, trivial, trivial, m.2.2.2.2.2.2.2.1.symm, m.2.2.2.2.2.2.2.1.trans m.2.2.2.2.2.2.2.2.symm, by ring⟩
example := slika_stranice (sis_je 1)
/-- Trikotnik, včrtan v krog s polmerom U.
trditev: UNI-UMFE-ET2/trifazni-sistemi#slika-stranica
besedilo: »Stranica trikotnika, včrtanega v krog s polmerom $U_{\mathrm{f}}$, je dolga $\sqrt{3}\, U_{\mathrm{f}}$.« -/
theorem slika_stranica {U₁ U₂ U₃ : ℂ} (h : Sis U₁ U₂ U₃) : dist U₁ 0 = ‖U₁‖ ∧ dist U₂ 0 = ‖U₁‖ ∧ dist U₃ 0 = ‖U₁‖ ∧ dist U₁ U₂ = √3 * ‖U₁‖ := by
  have m := sis h
  simp only [dist_eq_norm, sub_zero]
  exact ⟨trivial, m.2.2.2.2.1, m.2.2.2.2.2.1, m.2.2.2.1⟩
example := slika_stranica (sis_je 1)
/-- Tok generatorja; 2750 A je zaokroženo na desetice.
trditev: UNI-UMFE-ET2/trifazni-sistemi#generator
besedilo: »z navidezno močjo $50\,\mathrm{MVA}$ in medfazno napetostjo $10{,}5\,\mathrm{kV}$ daje v vsak vodnik tok $I_{\mathrm{v}} = S/(\sqrt{3}\, U_{\mathrm{m}}) \approx 2750\,\mathrm{A}$« -/
theorem generator {Um Iv S : ℝ} (hU : Um = 10.5 * 10 ^ 3) (hS : S = 50 * 10 ^ 6) (h : S = √3 * Um * Iv) : Iv = S / (√3 * Um) ∧ |Iv - 2750| < 5 := by
  have p := p3
  have e : Iv = S / (√3 * Um) := by rw [h, mul_div_cancel_left₀ _ (by rw [hU]; positivity)]
  refine ⟨e, ?_⟩
  rw [e, hS, hU]; exact bl (mdl (by norm_num) (by norm_num) (mto _) (mmn (by norm_num) (by norm_num) r3 (mto _))) (by norm_num) (by norm_num)
example := generator rfl rfl (show (50 * 10 ^ 6 : ℝ) = √3 * (10.5 * 10 ^ 3) * (50 * 10 ^ 6 / (√3 * (10.5 * 10 ^ 3))) by have := p3; field_simp)
/-- Medfazna napetost in tok v vodniku pri trikotu s kompleksnim računom.
trditev: UNI-UMFE-ET2/trifazni-sistemi#kompleksni-racun
besedilo: »Iz $\underline{U}_2 = \underline{U}_1 \angle -120^\circ$ sledi $\underline{U}_{12} = \underline{U}_1 \left(1 - \angle -120^\circ\right)$. Ker je $1 - \left(-\tfrac{1}{2} - \mathrm j \tfrac{\sqrt{3}}{2}\right) = \tfrac{3}{2} + \mathrm j \tfrac{\sqrt{3}}{2} = \sqrt{3} \angle 30^\circ$, je $\underline{U}_{12} = \sqrt{3}\, \underline{U}_1 \angle 30^\circ$. Dobimo velikost $\sqrt{3}\,U_{\mathrm{f}}$ in še zamik $30^\circ$, ki ga omenja razdelek o napakah. Pri trikotu je $\underline{I}_{31} = \underline{I}_{12} \angle 120^\circ$, zato enak račun da $\underline{I}_1 = \underline{I}_{12} - \underline{I}_{31} = \sqrt{3}\, \underline{I}_{12} \angle -30^\circ$.« -/
theorem kompleksni_racun {Z U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃ : ℂ} (hU : U₁ ≠ 0) (s : Sis U₁ U₂ U₃) (h : Trikot Z U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃) : U₁ - U₂ = U₁ * (1 - kot (-(2 * π / 3))) ∧
    1 - kot (-(2 * π / 3)) = 3 / 2 + Complex.I * (√3 / 2) ∧ 3 / 2 + Complex.I * (√3 / 2) = (√3 : ℂ) * kot (π / 6) ∧ U₁ - U₂ = (√3 : ℂ) * U₁ * kot (π / 6) ∧ ‖U₁ - U₂‖ = √3 * ‖U₁‖ ∧
      I₃₁ = I₁₂ * kot (2 * π / 3) ∧ I₁ = I₁₂ - I₃₁ ∧ I₁ = (√3 : ℂ) * I₁₂ * kot (-(π / 6)) := by
  have k := tr hU s h
  have m := sis s
  have a : 1 - kot (-(2 * π / 3)) = 3 / 2 + Complex.I * (√3 / 2) := by rw [km]; push_cast; ring
  exact ⟨by rw [s.dva]; ring, a, by rw [← a, raz30], by rw [m.1]; ring, m.2.2.2.1, mul_left_cancel₀ k.1 (by rw [← h.z31, m.2.2.1, h.z12]; ring), h.v1, by rw [k.2.2.2.2.2.1]; ring⟩
example := kompleksni_racun one_ne_zero (sis_je 1) (tr_je one_ne_zero _ _ _)
/-- trditev: UNI-UMFE-ET2/trifazni-sistemi#zveza-kosinusov
besedilo: »$2 \cos\alpha \cos\beta = \cos(\alpha - \beta) + \cos(\alpha + \beta)$« -/
theorem zveza_kosinusov (a b : ℝ) : 2 * cos a * cos b = cos (a - b) + cos (a + b) := by rw [Real.cos_sub, Real.cos_add]; ring
/-- Nihajoči členi treh faz (zamiki 0°, 240°, 480° ≡ 120°) dajo nič, ostane stalna moč.
trditev: UNI-UMFE-ET2/trifazni-sistemi#nihajoci-cleni
besedilo: »Nihajoči členi treh faz so zamaknjeni za $0^\circ$, $240^\circ$ in $480^\circ \equiv 120^\circ$. To so spet trije enaki kazalci s skupno vsoto nič. Ostane $p(t) = 3\, U_{\mathrm{f}} I_{\mathrm{f}} \cos\varphi = P$.« -/
theorem nihajoci (U Ik ω φ t : ℝ) : cos (2 * ω * t - φ) + cos (2 * ω * t - φ - 4 * π / 3) + cos (2 * ω * t - φ - 2 * (4 * π / 3)) = 0 ∧ cos (2 * ω * t - φ - 2 * (4 * π / 3)) = cos (2 * ω * t - φ - 2 * π / 3) ∧
    uk U ω 0 t * ik Ik ω φ 0 t + uk U ω 1 t * ik Ik ω φ 1 t + uk U ω 2 t * ik Ik ω φ 2 t = 3 * U * Ik * cos φ := ⟨(tri_cos _).1, (tri_cos _).2, stalna_moc _ _ _ _ _⟩

/-! ## Preveri se -/
/-- trditev: UNI-UMFE-ET2/trifazni-sistemi#kviz-zamik
besedilo: »Zamik $90^\circ$ je med sinusom in kosinusom. Tri napetosti si razdelijo periodo na tretjine: $360^\circ / 3 = 120^\circ$.« -/
theorem kviz_zamik {ω : ℝ} (hω : 0 < ω) : (∀ x, sin x = cos (x - 90 * π / 180)) ∧ (360 : ℝ) / 3 = 120 ∧ ω * (2 * π / ω / 3) = 120 * π / 180 := by
  refine ⟨fun x => ?_, by norm_num, by field_simp; norm_num⟩
  rw [show 90 * π / 180 = π / 2 by ring, Real.cos_sub_pi_div_two]
example := kviz_zamik one_pos
/-- Ista impedanca v trikotu in v zvezdi.
trditev: UNI-UMFE-ET2/trifazni-sistemi#kviz-trikrat
besedilo: »V trikotu je napetost na impedanci $\sqrt{3}$-krat večja, zato je tudi tok $\sqrt{3}$-krat večji. Moč je $\sqrt{3} \cdot \sqrt{3} = 3$-krat večja.« -/
theorem kviz_trikrat {Z U₁ U₂ U₃ F₁ F₂ F₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃ : ℂ} (hU : U₁ ≠ 0) (s : Sis U₁ U₂ U₃) (z : Zvezda Z U₁ U₂ U₃ F₁ F₂ F₃) (h : Trikot Z U₁ U₂ U₃ I₁₂ I₂₃ I₃₁ I₁ I₂ I₃) : ‖Z * I₁₂‖ = √3 * ‖Z * F₁‖ ∧
    ‖I₁₂‖ = √3 * ‖F₁‖ ∧ √3 * √3 = 3 ∧ Pm (U₁ - U₂) I₁₂ + Pm (U₂ - U₃) I₂₃ + Pm (U₃ - U₁) I₃₁ = 3 * (Pm U₁ F₁ + Pm U₂ F₂ + Pm U₃ F₃) := by
  have p := p2_primerjava hU s z h
  have a := (zv hU s z).2.2.2.2.2.2.2.1
  have b := (tr hU s h).2.2.2.2.2.2.2.2.2.2.1
  exact ⟨by rw [← h.z12, ← z.e1, p.1], p.2.1, q3, by rw [b.2.1, b.2.2, a.2.1, a.2.2, p.2.2.1]; ring⟩
example := kviz_trikrat one_ne_zero (sis_je 1) (zv_je one_ne_zero 1) (tr_je one_ne_zero _ _ _)
/-- Breme v zvezdi na 400 V, 10 A, cos φ = 0,8; vrednost 9600 W iz faktorja 3 ni prava.
trditev: UNI-UMFE-ET2/trifazni-sistemi#kviz-moc
besedilo: »$P = \sqrt{3} \cdot 400\,\mathrm{V} \cdot 10\,\mathrm{A} \cdot 0{,}8 \approx 5543\,\mathrm{W}$, enako kot $3 \cdot 230{,}9\,\mathrm{V} \cdot 10\,\mathrm{A} \cdot 0{,}8$.« -/
theorem kviz_moc {Z U₁ U₂ U₃ I₁ I₂ I₃ : ℂ} (o : Om U₁ U₂ U₃) (h : Zvezda Z U₁ U₂ U₃ I₁ I₂ I₃) (hI : ‖I₁‖ = 10) (hc : cos (Complex.arg Z) = 0.8) : Pm U₁ I₁ + Pm U₂ I₂ + Pm U₃ I₃ = √3 * 400 * 10 * 0.8 ∧
    |√3 * 400 * 10 * 0.8 - 5543| < 0.5 ∧ Pm U₁ I₁ + Pm U₂ I₂ + Pm U₃ I₃ = 3 * ‖U₁‖ * 10 * 0.8 ∧ |‖U₁‖ - 230.9| < 0.05 ∧ Pm U₁ I₁ + Pm U₂ I₂ + Pm U₃ I₃ ≠ 3 * 400 * 10 * 0.8 := by
  have u := om o
  have k := n2_zvezda u.2.2.1 o.sis h
  have p := k.2.1.trans k.2.2
  rw [o.nap, hI, hc] at p
  exact ⟨p, by rw [abs_lt]; constructor <;> linarith [r3.1, r3.2], by rw [k.2.1, ← k.1, hI, hc], bl u.2.1 (by norm_num) (by norm_num), by rw [p]; intro e; linarith [r3.2]⟩
example : ∃ U₁ U₂ U₃ I₁ I₂ I₃ : ℂ, Pm U₁ I₁ + Pm U₂ I₂ + Pm U₃ I₃ = √3 * 400 * 10 * 0.8 := by
  obtain ⟨U₁, U₂, U₃, o⟩ := om_je
  obtain ⟨Z, z, n, c, _⟩ := z_je (r := ‖U₁‖ / 10) (c := 0.8) (by linarith [(om o).2.1.1]) (by norm_num) (by norm_num)
  have t := zv_je z U₁
  rw [← o.sis.dva, ← o.sis.tri] at t
  exact ⟨_, _, _, _, _, _, (kviz_moc o t (by rw [(zv (om o).2.2.1 o.sis t).2.2.2.1, n]; have := (om o).2.1.1; field_simp) c).1⟩
/-- Trije upori po 23 Ω v zvezdi na 230 V; 17,4 A (400/23) in 5,8 A (10/√3) nista prava tokova.
trditev: UNI-UMFE-ET2/trifazni-sistemi#kviz-uporniki
besedilo: »$I_{\mathrm{f}} = 230\,\mathrm{V} / 23\,\Omega = 10\,\mathrm{A} = I_{\mathrm{v}}$.« -/
theorem kviz_uporniki {U₁ U₂ U₃ I₁ I₂ I₃ : ℂ} (hU : ‖U₁‖ = 230) (s : Sis U₁ U₂ U₃) (h : Zvezda (23 : ℝ) U₁ U₂ U₃ I₁ I₂ I₃) : ‖I₁‖ = 230 / 23 ∧ ‖I₁‖ = 10 ∧ ‖I₂‖ = 10 ∧ ‖I₃‖ = 10 ∧ ‖I₁‖ ≠ 400 / 23 ∧ ‖I₁‖ ≠ 10 / √3 := by
  have k := zv (norm_pos_iff.1 (by rw [hU]; norm_num)) s h
  have i : ‖I₁‖ = 10 := by rw [k.2.2.2.1, hU, (arg_R (by norm_num)).2.1]; norm_num
  exact ⟨by rw [i]; norm_num, i, k.2.2.2.2.1.trans i, k.2.2.2.2.2.1.trans i, by rw [i]; norm_num, by
    rw [i]; intro e; rw [eq_div_iff (by positivity)] at e; nlinarith [q3]⟩
example := kviz_uporniki (U₁ := 230) (by simp) (sis_je _) (zv_je (arg_R (by norm_num)).2.2 _)

end Evklid.Lekcije.UNI_UMFE_ET2.TrifazniSistemi
