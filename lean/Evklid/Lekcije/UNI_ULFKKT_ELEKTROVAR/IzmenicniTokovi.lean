/-
vir: content/lessons/UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi.md
sha256: 2af1b4cc1c114dc1ee0b34cb2eaee7058c1f5b20b90804bca06df5ff74c3503e
Model: veličine so realna števila v osnovnih enotah SI, enote so izpuščene; µF, mH, ms, kW so faktorji potenc 10, stopinje so φ·180/π. V času so
napetosti in tokovi funkcije ℝ → ℝ; zakona u = L·i' in i = C·u' ter Ohmov in Kirchhoffov zakon so predpostavke, »ustaljeno stanje« pomeni sinusen tok s krožno
frekvenco vira. `Uef` je efektivna vrednost (koren povprečja kvadrata čez periodo), `pov` povprečje čez periodo. Kazalci so kompleksna števila
z normo, enako efektivni vrednosti, j = `Complex.I`; `val` je časovni potek kazalca, zakoni elementov v kazalcih so izpeljani iz časovnih. `fi` = φ,
`Pm`, `Qm` sta moči UI cos φ in UI sin φ. »≈« je dokazan z mejo pol enote zadnjega zapisanega mesta; kjer lekcija naprej računa z zaokroženo
vrednostjo, je izid dokazan iz natančne.
Ni v Leanu: zgodba o mešalniku, delovanje števca, klešč in kablov; da zakoni veljajo za resnične elemente; prehodni pojav pri vklopu; risba in opis
risanja kazalcev kot navodilo; obremenitev kabla, izolacija in praznilni upori; uporaba v stroki (konduktometrija, impedančna spektroskopija,
obračun jalove energije); definicija navidezne moči kot tok kablov in definicije enot; izpitna vprašanja (izpeljave same so dokazane); besedila nalog (podatki so v izrekih).
-/
module

public import Mathlib

public section

set_option linter.unusedSimpArgs false

namespace Evklid.Lekcije.UNI_ULFKKT_ELEKTROVAR.IzmenicniTokovi

open Real

/-- Povprečje funkcije čez periodo T. -/
noncomputable def pov (T : ℝ) (f : ℝ → ℝ) : ℝ := 1 / T * ∫ t in (0 : ℝ)..T, f t
/-- Efektivna vrednost: koren povprečja kvadrata čez periodo. -/
noncomputable def Uef (T : ℝ) (u : ℝ → ℝ) : ℝ := √(1 / T * ∫ t in (0 : ℝ)..T, u t ^ 2)
/-- Časovni potek kazalca U (norma je efektivna vrednost): √2·Im(U·e^(jωt)). -/
noncomputable def val (ω : ℝ) (U : ℂ) (t : ℝ) : ℝ := √2 * (U * Complex.exp (Complex.I * (ω * t : ℝ))).im
/-- Zaporedna vezava v kazalcih: skupni tok Ik, napetosti na uporniku, tuljavi in kondenzatorju. -/
structure Zap (R L C ω : ℝ) (U Ik UR UL UC : ℂ) : Prop where
  zanka : U = UR + UL + UC
  upor : UR = R * Ik
  tuljava : UL = Complex.I * ω * L * Ik
  kond : Ik = Complex.I * ω * C * UC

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

/-- pomozno -/
theorem int_cos {ω φ : ℝ} (hω : 0 < ω) : ∫ t in (0 : ℝ)..2 * π / ω, cos (2 * ω * t - φ) = 0 := by
  have h : 2 * ω ≠ 0 := by positivity
  rw [intervalIntegral.integral_comp_mul_sub (fun x => cos x) h, integral_cos, show 2 * ω * (2 * π / ω) - φ = -φ + 2 * π + 2 * π by field_simp; ring,
    Real.sin_add_two_pi, Real.sin_add_two_pi]; simp
/-- Povprečje A − B·cos(2ωt − φ) čez periodo je A.
pomozno -/
theorem pov_cos {ω : ℝ} (hω : 0 < ω) (A B φ : ℝ) : pov (2 * π / ω) (fun t => A - B * cos (2 * ω * t - φ)) = A := by
  have p : 2 * π / ω ≠ 0 := by have := Real.pi_pos; positivity
  unfold pov
  rw [intervalIntegral.integral_sub (by simp) ((by fun_prop : Continuous fun t => B * cos (2 * ω * t - φ)).intervalIntegrable _ _),
    intervalIntegral.integral_const_mul, int_cos hω, intervalIntegral.integral_const, smul_eq_mul]; field_simp; ring
/-- pomozno -/
theorem uef_sin {ω Um : ℝ} (hω : 0 < ω) (hU : 0 ≤ Um) : Uef (2 * π / ω) (fun t => Um * sin (ω * t)) = Um / √2 := by
  have k := pov_cos hω (1 / 2 * Um ^ 2) (1 / 2 * Um ^ 2) 0
  unfold pov at k
  have e : ∀ t : ℝ, (Um * sin (ω * t)) ^ 2 = 1 / 2 * Um ^ 2 - 1 / 2 * Um ^ 2 * cos (2 * ω * t - 0) := fun t => by
    rw [sub_zero, mul_assoc 2, Real.cos_two_mul]; linear_combination Um ^ 2 * Real.sin_sq_add_cos_sq (ω * t)
  simp only [Uef, e, k]
  rw [show 1 / 2 * Um ^ 2 = Um ^ 2 / 2 by ring, Real.sqrt_div (sq_nonneg _), Real.sqrt_sq hU]
/-- pomozno -/
theorem val_eq (ω : ℝ) (U : ℂ) (t : ℝ) : val ω U t = √2 * (U.re * sin (ω * t) + U.im * cos (ω * t)) := by
  unfold val; rw [mul_comm Complex.I, Complex.exp_mul_I, ← Complex.ofReal_cos, ← Complex.ofReal_sin]; simp [-Complex.ofReal_cos, -Complex.ofReal_sin]
/-- Časovni potek določa kazalec.
pomozno -/
theorem val_inj {ω : ℝ} (hω : ω ≠ 0) {U V : ℂ} (h : ∀ t, val ω U t = val ω V t) : U = V := by
  have s : √2 ≠ 0 := by positivity
  have a := h 0
  have b := h (π / 2 / ω)
  rw [val_eq, val_eq] at a b
  rw [show ω * (π / 2 / ω) = π / 2 by field_simp] at b
  have a' := mul_left_cancel₀ s a
  have b' := mul_left_cancel₀ s b
  simp at a' b'
  exact Complex.ext b' a'
/-- Odvod sinusne količine: kazalec se pomnoži z jω.
pomozno -/
theorem val_odv (ω : ℝ) (U : ℂ) (t : ℝ) : HasDerivAt (val ω U) (val ω (Complex.I * ω * U) t) t := by
  have a : HasDerivAt (fun t => ω * t) ω t := by simpa using (hasDerivAt_id t).const_mul ω
  have d := ((a.sin.const_mul U.re).add (a.cos.const_mul U.im)).const_mul √2
  rw [show val ω U = fun t => √2 * (U.re * sin (ω * t) + U.im * cos (ω * t)) from funext (val_eq ω U), val_eq]
  refine d.congr_deriv ?_
  simp; ring
/-- pomozno -/
theorem val_k (ω : ℝ) (c : ℝ) (U : ℂ) (t : ℝ) : val ω (c * U) t = c * val ω U t := by rw [val_eq, val_eq]; simp; ring
/-- pomozno -/
theorem zap_z {R L C ω : ℝ} {U Ik UR UL UC : ℂ} (hC : 0 < C) (hω : 0 < ω) (h : Zap R L C ω U Ik UR UL UC) :
    U = ((R : ℂ) + Complex.I * ((ω * L - 1 / (ω * C) : ℝ) : ℂ)) * Ik ∧ UL = Complex.I * ((ω * L : ℝ) : ℂ) * Ik ∧ UC = -Complex.I * ((1 / (ω * C) : ℝ) : ℂ) * Ik := by
  obtain ⟨hc, hw⟩ : (C : ℂ) ≠ 0 ∧ (ω : ℂ) ≠ 0 := by exact_mod_cast And.intro hC.ne' hω.ne'
  have uc : UC = -Complex.I * ((1 / (ω * C) : ℝ) : ℂ) * Ik := by
    push_cast; rw [h.kond]; field_simp; linear_combination UC * Complex.I_sq
  refine ⟨?_, by rw [h.tuljava]; push_cast; ring, uc⟩
  rw [h.zanka, h.upor, h.tuljava, uc]; push_cast; ring
/-- pomozno -/
theorem zap_je {R L C ω : ℝ} (hC : 0 < C) (hω : 0 < ω) (Ik : ℂ) : Zap R L C ω (((R : ℂ) + Complex.I * ((ω * L - 1 / (ω * C) : ℝ) : ℂ)) * Ik) Ik (R * Ik)
    (Complex.I * ω * L * Ik) (-Complex.I * ((1 / (ω * C) : ℝ) : ℂ) * Ik) := by
  obtain ⟨hc, hw⟩ : (C : ℂ) ≠ 0 ∧ (ω : ℂ) ≠ 0 := by exact_mod_cast And.intro hC.ne' hω.ne'
  exact ⟨by push_cast; ring, rfl, rfl, by push_cast; field_simp; linear_combination Ik * Complex.I_sq⟩
/-- Breme z dano napetostjo obstaja.
pomozno -/
theorem br_je {R : ℝ} (hR : 0 < R) (X : ℝ) (U : ℂ) : U = ((R : ℂ) + Complex.I * (X : ℂ)) * (U / ((R : ℂ) + Complex.I * (X : ℂ))) := by
  rw [mul_div_cancel₀ _ (z_ne hR)]
/-- pomozno -/
theorem w50 : 314.159 ≤ 2 * π * 50 ∧ 2 * π * 50 ≤ 314.16 := by constructor <;> linarith [mpi.1, mpi.2]

/-! ## Sinusna napetost in efektivna vrednost -/
/-- Omrežje 50 Hz: ω ≈ 314; v eni sekundi je natanko 100 ničel sinusa (t = k/100), po vsaki stotinki ima napetost nasprotni predznak.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#omrezje
besedilo: »$\omega = 2\pi f \approx 314\,\mathrm{s^{-1}}$ krožna frekvenca. Smer toka se zamenja stokrat v sekundi.« -/
theorem omrezje : |2 * π * 50 - 314| < 0.5 ∧ {t : ℝ | 0 ≤ t ∧ t < 1 ∧ sin (2 * π * 50 * t) = 0}.ncard = 100 ∧
    ∀ Um t : ℝ, Um * sin (2 * π * 50 * (t + 1 / 100)) = -(Um * sin (2 * π * 50 * t)) := by
  have p := Real.pi_pos
  refine ⟨bl w50 (by norm_num) (by norm_num), ?_, fun Um t => ?_⟩
  · have e : {t : ℝ | 0 ≤ t ∧ t < 1 ∧ sin (2 * π * 50 * t) = 0} = ((Finset.range 100).image fun k : ℕ => (k : ℝ) / 100 : Finset ℝ) := by
      ext t
      simp only [Set.mem_ofPred_eq, Finset.coe_image, Set.mem_image, Finset.mem_coe, Finset.mem_range]
      constructor
      · rintro ⟨h0, h1, hs⟩
        obtain ⟨n, hn⟩ := Real.sin_eq_zero_iff.1 hs
        have ht : (n : ℝ) = 100 * t := mul_right_cancel₀ p.ne' (by rw [hn]; ring)
        have n0 : 0 ≤ n := by exact_mod_cast (by rw [ht]; linarith : (0 : ℝ) ≤ n)
        have n1 : n < 100 := by exact_mod_cast (by rw [ht]; linarith : (n : ℝ) < 100)
        refine ⟨n.toNat, by omega, ?_⟩
        have : ((n.toNat : ℕ) : ℝ) = n := by exact_mod_cast Int.toNat_of_nonneg n0
        rw [this, ht]; ring
      · rintro ⟨k, hk, rfl⟩
        have : (k : ℝ) < 100 := by exact_mod_cast hk
        exact ⟨by positivity, by linarith, by rw [show 2 * π * 50 * ((k : ℝ) / 100) = k * π by ring]; exact Real.sin_nat_mul_pi k⟩
    rw [e, Set.ncard_coe_finset, Finset.card_image_of_injective _ (fun a b h => by simpa using h), Finset.card_range]
  · rw [show 2 * π * 50 * (t + 1 / 100) = 2 * π * 50 * t + π by ring, Real.sin_add_pi]; ring

/-- Vrh +U_m (U_m ≠ 0) napetost v eni sekundi doseže natanko 50-krat, enkrat na periodo T = 1/50 = 20 ms.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#vrhovi
besedilo: »Petdesetkrat, enkrat na periodo $T = 1/f = 20\,\mathrm{ms}$« -/
theorem vrhovi {Um : ℝ} (hU : Um ≠ 0) : {t : ℝ | 0 ≤ t ∧ t < 1 ∧ Um * sin (2 * π * 50 * t) = Um}.ncard = 50 ∧ (1 : ℝ) / 50 = 20 * 10 ^ (-3 : ℤ) ∧
    ∀ t, Um * sin (2 * π * 50 * (t + 1 / 50)) = Um * sin (2 * π * 50 * t) := by
  have p := Real.pi_pos
  refine ⟨?_, by norm_num, fun t => by rw [show 2 * π * 50 * (t + 1 / 50) = 2 * π * 50 * t + 2 * π by ring, Real.sin_add_two_pi]⟩
  have e : {t : ℝ | 0 ≤ t ∧ t < 1 ∧ Um * sin (2 * π * 50 * t) = Um} = ((Finset.range 50).image fun k : ℕ => (k : ℝ) / 50 + 1 / 200 : Finset ℝ) := by
    ext t
    simp only [Set.mem_ofPred_eq, Finset.coe_image, Set.mem_image, Finset.mem_coe, Finset.mem_range]
    constructor
    · rintro ⟨h0, h1, hs⟩
      have hs' : sin (2 * π * 50 * t) = 1 := mul_left_cancel₀ hU (by rw [hs, mul_one])
      obtain ⟨n, hn⟩ := Real.sin_eq_one_iff.1 hs'
      have ht : (n : ℝ) = 50 * t - 1 / 4 := mul_right_cancel₀ (by positivity : 2 * π ≠ 0) (by linarith)
      have n0 : -1 < n := by exact_mod_cast (by rw [ht]; push_cast; linarith : ((-1 : ℤ) : ℝ) < n)
      have n1 : n < 50 := by exact_mod_cast (by rw [ht]; linarith : (n : ℝ) < 50)
      refine ⟨n.toNat, by omega, ?_⟩
      have : ((n.toNat : ℕ) : ℝ) = n := by exact_mod_cast Int.toNat_of_nonneg (by omega)
      rw [this, ht]; ring
    · rintro ⟨k, hk, rfl⟩
      have : (k : ℝ) ≤ 49 := by exact_mod_cast (by omega : k ≤ 49)
      refine ⟨by positivity, by linarith, ?_⟩
      rw [show 2 * π * 50 * ((k : ℝ) / 50 + 1 / 200) = π / 2 + k * (2 * π) by ring, Real.sin_add_nat_mul_two_pi, Real.sin_pi_div_two, mul_one]
  rw [e, Set.ncard_coe_finset, Finset.card_image_of_injective _ (fun a b h => by simpa using h), Finset.card_range]
example := vrhovi (Um := 325) (by norm_num)

/-- Efektivna vrednost je natanko tista enosmerna napetost, ki v istem grelcu R v času T sprosti enako toploto.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#efektivna
besedilo: »$$U = \sqrt{\frac{1}{T}\int_0^T u^2(t)\,\mathrm{d}t}.$$« -/
theorem efektivna {T R U : ℝ} {u : ℝ → ℝ} (hT : 0 < T) (hR : 0 < R) (hU : 0 ≤ U) :
    ∫ _t in (0 : ℝ)..T, U ^ 2 / R = ∫ t in (0 : ℝ)..T, u t ^ 2 / R ↔ U = √(1 / T * ∫ t in (0 : ℝ)..T, u t ^ 2) := by
  have n : 0 ≤ ∫ t in (0 : ℝ)..T, u t ^ 2 := intervalIntegral.integral_nonneg hT.le fun t _ => sq_nonneg _
  simp only [intervalIntegral.integral_div]
  rw [intervalIntegral.integral_const, smul_eq_mul, sub_zero, eq_comm (a := U),
    Real.sqrt_eq_iff_mul_self_eq (by positivity) hU]
  generalize ∫ t in (0 : ℝ)..T, u t ^ 2 = J
  constructor <;> intro h
  · field_simp at h ⊢; linarith
  · field_simp at h ⊢; linarith
example := efektivna (T := 1) (R := 1) (U := 1) (u := fun t => t) one_pos one_pos zero_le_one

/-- Efektivna vrednost sinusa: u² = ½U_m²(1 − cos 2ωt), integral kosinusa je nič, povprečje ½U_m², U = U_m/√2 (enako za tok).
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#efektivna-sinus
besedilo: »Za $u = U_\mathrm{m}\sin\omega t$ je $u^2 = U_\mathrm{m}^2 \sin^2\omega t = \tfrac12 U_\mathrm{m}^2\,(1 - \cos 2\omega t)$. Integral kosinusa čez celo periodo je nič, zato je povprečje $u^2$ enako $\tfrac12 U_\mathrm{m}^2$ in $U = U_\mathrm{m}/\sqrt{2}$. Enako za tok $I = I_\mathrm{m}/\sqrt{2}$« -/
theorem efektivna_sinus {ω Um Im : ℝ} (hω : 0 < ω) (hU : 0 ≤ Um) (hI : 0 ≤ Im) :
    (∀ t, (Um * sin (ω * t)) ^ 2 = Um ^ 2 * sin (ω * t) ^ 2 ∧ Um ^ 2 * sin (ω * t) ^ 2 = 1 / 2 * Um ^ 2 * (1 - cos (2 * ω * t))) ∧
      ∫ t in (0 : ℝ)..2 * π / ω, cos (2 * ω * t) = 0 ∧ pov (2 * π / ω) (fun t => (Um * sin (ω * t)) ^ 2) = 1 / 2 * Um ^ 2 ∧
      Uef (2 * π / ω) (fun t => Um * sin (ω * t)) = Um / √2 ∧ Uef (2 * π / ω) (fun t => Im * sin (ω * t)) = Im / √2 := by
  have e : ∀ t, Um ^ 2 * sin (ω * t) ^ 2 = 1 / 2 * Um ^ 2 * (1 - cos (2 * ω * t)) := fun t => by
    rw [mul_assoc 2, Real.cos_two_mul]; linear_combination Um ^ 2 * Real.sin_sq_add_cos_sq (ω * t)
  refine ⟨fun t => ⟨by ring, e t⟩, by simpa using int_cos (φ := 0) hω, ?_, uef_sin hω hU, uef_sin hω hI⟩
  have k := pov_cos hω (1 / 2 * Um ^ 2) (1 / 2 * Um ^ 2) 0
  rw [← k]; congr 1; funext t; rw [sub_zero, mul_pow, e]; ring
example := efektivna_sinus one_pos zero_le_one zero_le_one

/-- Vrh omrežne napetosti: amplituda sinusa z efektivno vrednostjo 230 V.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#vrh
besedilo: »$U_\mathrm{m} = 230\,\mathrm{V} \cdot \sqrt{2} \approx 325\,\mathrm{V}$« -/
theorem vrh {ω Um : ℝ} (hω : 0 < ω) (hU : 0 ≤ Um) (h : Uef (2 * π / ω) (fun t => Um * sin (ω * t)) = 230) : Um = 230 * √2 ∧ |Um - 325| < 0.5 := by
  have e : Um = 230 * √2 := by rw [uef_sin hω hU] at h; rw [← h]; field_simp
  refine ⟨e, ?_⟩
  rw [e]; exact bl (mmn (by norm_num) (by norm_num) (mto (230 : ℝ)) (mkr 1.414 1.415 (mto _) (by norm_num) (by norm_num) (by norm_num))) (by norm_num) (by norm_num)
example := vrh (ω := 1) (Um := 230 * √2) one_pos (by positivity) (by rw [uef_sin one_pos (by positivity)]; field_simp)

/-! ## Trije elementi -/
/-- Upornik: tok je v vsakem trenutku u/R, v fazi z napetostjo, amplituda U_m/R ni odvisna od ω.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#upornik
besedilo: »| upornik | $R$ | v fazi, $\varphi = 0$ | nič se ne spremeni |« -/
theorem upornik {R Um : ℝ} (ω ω' : ℝ) {u i : ℝ → ℝ} (hR : R ≠ 0) (hu : ∀ t, u t = Um * sin (ω * t)) (ohm : ∀ t, u t = R * i t) :
    (∀ t, i t = Um / R * sin (ω * t + 0)) ∧ ∀ i' : ℝ → ℝ, (∀ t, Um * sin (ω' * t) = R * i' t) → ∀ t, i' t = Um / R * sin (ω' * t) := by
  refine ⟨fun t => ?_, fun i' h t => ?_⟩
  · have := ohm t; rw [hu] at this; rw [add_zero]; field_simp; linarith
  · have := h t; field_simp; linarith
example := upornik (R := 2) (Um := 2) 1 2 (u := fun t => 2 * sin (1 * t)) (i := fun t => sin (1 * t)) two_ne_zero (fun _ => rfl) (fun _ => rfl)
example := (upornik (R := 2) (Um := 2) 1 2 (u := fun t => 2 * sin (1 * t)) (i := fun t => sin (1 * t)) two_ne_zero (fun _ => rfl) (fun _ => rfl)).2
  (fun t => sin (2 * t)) (fun _ => rfl)

/-- pomozno -/
theorem lin_odv (ω t : ℝ) : HasDerivAt (fun t => ω * t) ω t := by simpa using (hasDerivAt_id t).const_mul ω
/-- Sinusna funkcija z odvodom U_m·sin ωt / k je zamaknjena za −90°.
pomozno -/
theorem zaost {ω k Um A B : ℝ} {i : ℝ → ℝ} (hω : 0 < ω) (hk : 0 < k) (hi : ∀ t, i t = A * sin (ω * t) + B * cos (ω * t))
    (h : ∀ t, HasDerivAt i (Um * sin (ω * t) / k) t) (t : ℝ) : i t = Um / (ω * k) * sin (ω * t - π / 2) := by
  have e : ∀ t, Um * sin (ω * t) / k = A * (cos (ω * t) * ω) + B * (-sin (ω * t) * ω) := fun t => by
    have d := ((lin_odv ω t).sin.const_mul A).add ((lin_odv ω t).cos.const_mul B)
    have q := h t
    rw [show i = fun t => A * sin (ω * t) + B * cos (ω * t) from funext hi] at q
    exact q.unique d
  have a : A = 0 := by
    have := e 0; simp at this; exact this.resolve_right hω.ne'
  have b : B = -(Um / (ω * k)) := by
    have := e (π / 2 / ω)
    rw [show ω * (π / 2 / ω) = π / 2 by field_simp, sin_pi_div_two, cos_pi_div_two, a] at this
    field_simp at this ⊢; linarith
  rw [hi, a, b, Real.sin_sub_pi_div_two]; ring

/-- Tuljava: pri u = U_m sin ωt in u = L·i' je ustaljeni tok U_m/(ωL)·sin(ωt − 90°); X_L = ωL s frekvenco raste.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#tuljava
besedilo: »| tuljava | $X_L = \omega L$ | zaostaja za $90^\circ$ | $X_L$ raste |« -/
theorem tuljava {ω L Um A B : ℝ} {i : ℝ → ℝ} (hω : 0 < ω) (hL : 0 < L) (hi : ∀ t, i t = A * sin (ω * t) + B * cos (ω * t))
    (h : ∀ t, HasDerivAt i (Um * sin (ω * t) / L) t) : (∀ t, i t = Um / (ω * L) * sin (ω * t - π / 2)) ∧ StrictMono fun ω : ℝ => ω * L :=
  ⟨zaost hω hL hi h, fun _ _ hab => mul_lt_mul_of_pos_right hab hL⟩
example := tuljava (ω := 1) (L := 1) (Um := 1) (A := 0) (B := -1) (i := fun t => -cos (1 * t)) one_pos one_pos (fun t => by ring)
  (fun t => (lin_odv 1 t).cos.neg.congr_deriv (by ring))

/-- Kondenzator: pri u = U_m sin ωt in i = C·u' je tok ωC·U_m·sin(ωt + 90°) = U_m/X_C·…; X_C = 1/(ωC) s frekvenco pada.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#kondenzator
besedilo: »| kondenzator | $X_C = \dfrac{1}{\omega C}$ | prehiteva za $90^\circ$ | $X_C$ pada |« -/
theorem kondenzator {ω C Um : ℝ} {i : ℝ → ℝ} (_hω : 0 < ω) (hC : 0 < C) (h : ∀ t, HasDerivAt (fun t => Um * sin (ω * t)) (i t / C) t) :
    (∀ t, i t = Um / (1 / (ω * C)) * sin (ω * t + π / 2)) ∧ ∀ a b, 0 < a → a < b → 1 / (b * C) < 1 / (a * C) := by
  refine ⟨fun t => ?_, fun a b ha hab => one_div_lt_one_div_of_lt (by positivity) (mul_lt_mul_of_pos_right hab hC)⟩
  have e := (h t).unique ((lin_odv ω t).sin.const_mul Um)
  rw [Real.sin_add_pi_div_two]; field_simp at e ⊢; linarith
/-- pomozno -/
theorem kond_je (t : ℝ) : HasDerivAt (fun t => (1 : ℝ) * sin (1 * t)) (cos (1 * t) / 1) t := ((lin_odv 1 t).sin.const_mul 1).congr_deriv (by ring)
example := kondenzator (i := fun t => cos (1 * t)) one_pos one_pos kond_je
example := (kondenzator (i := fun t => cos (1 * t)) one_pos one_pos kond_je).2 1 2 one_pos one_lt_two

/-- Izpeljava za tuljavo (iz i = I_m sin ωt) in kondenzator (iz u = U_m sin ωt).
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#izpeljava-reaktanc
besedilo: »Za idealno tuljavo velja $u_L = L\,\dfrac{\mathrm{d}i}{\mathrm{d}t}$. Naj bo $i = I_\mathrm{m}\sin\omega t$; potem $u_L = \omega L I_\mathrm{m}\cos\omega t = \omega L I_\mathrm{m}\sin(\omega t + 90^\circ)$. Amplituda napetosti je $\omega L$-krat amplituda toka, torej $X_L = \omega L$, in napetost prehiteva tok za $90^\circ$ (tok zaostaja). Za kondenzator velja $i_C = C\,\dfrac{\mathrm{d}u}{\mathrm{d}t}$; iz $u = U_\mathrm{m}\sin\omega t$ dobimo $i = \omega C U_\mathrm{m}\sin(\omega t + 90^\circ)$, zato $X_C = \dfrac{1}{\omega C}$ in tok prehiteva napetost za $90^\circ$.« -/
theorem izpeljava_reaktanc {ω L C Im Um uL iC t : ℝ} {i u : ℝ → ℝ} (hω : 0 < ω) (hL : 0 < L) (hC : 0 < C) (hi : ∀ t, i t = Im * sin (ω * t))
    (hu : ∀ t, u t = Um * sin (ω * t)) (h1 : HasDerivAt i (uL / L) t) (h2 : HasDerivAt u (iC / C) t) :
    uL = ω * L * Im * cos (ω * t) ∧ ω * L * Im * cos (ω * t) = ω * L * Im * sin (ω * t + π / 2) ∧ iC = ω * C * Um * sin (ω * t + π / 2) ∧
      ω * C * Um = Um / (1 / (ω * C)) := by
  rw [show i = fun t => Im * sin (ω * t) from funext hi] at h1
  rw [show u = fun t => Um * sin (ω * t) from funext hu] at h2
  have a := h1.unique ((lin_odv ω t).sin.const_mul Im)
  have b := h2.unique ((lin_odv ω t).sin.const_mul Um)
  rw [div_eq_iff hL.ne'] at a
  rw [div_eq_iff hC.ne'] at b
  exact ⟨by rw [a]; ring, by rw [Real.sin_add_pi_div_two], by rw [b, Real.sin_add_pi_div_two]; ring, by field_simp⟩
example := izpeljava_reaktanc (uL := cos (1 * 0)) (iC := cos (1 * 0)) one_pos one_pos one_pos (fun _ => rfl) (fun _ => rfl) (kond_je 0) (kond_je 0)

/-- Stalna napetost: tok i = C·u' je nič; X_C raste čez vse meje, ko gre ω proti 0; pri 50 Hz in U_m ≠ 0 tok ni nič.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#baterija
besedilo: »Le v omrežju. Pri enosmerni napetosti je $\omega = 0$, zato je $X_C = \dfrac{1}{\omega C}$ neskončen: kondenzator se nabije in tok preneha. Pri $50\,\mathrm{Hz}$ se neprestano polni in prazni, zato tok teče.« -/
theorem baterija {C Um : ℝ} (hC : 0 < C) (hU : Um ≠ 0) : (∀ (U₀ i t : ℝ), HasDerivAt (fun _ => U₀) (i / C) t → i = 0) ∧
    Filter.Tendsto (fun ω : ℝ => 1 / (ω * C)) (nhdsWithin 0 (Set.Ioi 0)) Filter.atTop ∧
      ∀ i : ℝ → ℝ, (∀ t, HasDerivAt (fun t => Um * sin (2 * π * 50 * t)) (i t / C) t) → i 0 ≠ 0 := by
  have p := Real.pi_pos
  refine ⟨fun U₀ i t h => ?_, ?_, fun i h => ?_⟩
  · have := h.unique (hasDerivAt_const t U₀)
    rwa [div_eq_zero_iff, or_iff_left hC.ne'] at this
  · have : (fun ω : ℝ => 1 / (ω * C)) = fun ω => 1 / C * ω⁻¹ := by funext ω; rw [one_div, mul_inv, one_div, mul_comm]
    rw [this]; exact tendsto_inv_nhdsGT_zero.const_mul_atTop (by positivity)
  · rw [(kondenzator (by positivity) hC h).1 0]; simp [hU, hC.ne']
example := (baterija (C := 1) one_pos one_ne_zero).1 5 0 0 ((hasDerivAt_const (0 : ℝ) (5 : ℝ)).congr_deriv (by simp))
example := (baterija (C := 1) (Um := 1) one_pos one_ne_zero).2.2 (fun t => 2 * π * 50 * cos (2 * π * 50 * t))
  (fun t => ((lin_odv (2 * π * 50) t).sin.const_mul 1).congr_deriv (by ring))

/-! ## Impedanca -/
/-- Impedanca zaporedne vezave: razmerje efektivnih vrednosti napetosti in toka.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#impedanca
besedilo: »$$Z = \sqrt{R^2 + X^2}, \quad X = X_L - X_C$$« -/
theorem impedanca {R L C ω X : ℝ} {U Ik UR UL UC : ℂ} (hC : 0 < C) (hω : 0 < ω) (hI : Ik ≠ 0) (hX : X = ω * L - 1 / (ω * C)) (h : Zap R L C ω U Ik UR UL UC) :
    ‖U‖ / ‖Ik‖ = √(R ^ 2 + X ^ 2) := by
  rw [(zap_z hC hω h).1, norm_mul, norm_ab, ← hX, mul_div_cancel_right₀ _ (norm_ne_zero_iff.2 hI)]
example := impedanca (R := 1) (L := 1) one_pos one_pos one_ne_zero rfl (zap_je one_pos one_pos 1)

/-- Ohmov zakon z impedanco in fazni kot iz trikotnika R, X, Z.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#ohmov-zakon
besedilo: »$I = U/Z$. Fazni kot preberemo iz istega trikotnika: $\cos\varphi = R/Z$.« -/
theorem ohmov_zakon {R X Z : ℝ} {U Ik : ℂ} (hR : 0 < R) (hI : Ik ≠ 0) (hZ : Z = √(R ^ 2 + X ^ 2)) (h : U = ((R : ℂ) + Complex.I * (X : ℂ)) * Ik) :
    ‖Ik‖ = ‖U‖ / Z ∧ cos (fi U Ik) = R / Z := by
  rw [hZ]; exact ⟨(breme hR h).1, ((breme hR h).2.2.2 hI).1⟩
example := ohmov_zakon (R := 1) (X := 1) (Ik := 1) one_pos one_ne_zero rfl rfl

/-- pomozno -/
theorem res_iff {L C ω : ℝ} (hL : 0 < L) (hC : 0 < C) (hω : 0 < ω) : ω * L - 1 / (ω * C) = 0 ↔ ω = 1 / √(L * C) := by
  have q : 0 < L * C := mul_pos hL hC
  rw [sub_eq_zero, eq_div_iff (by positivity), eq_div_iff (by positivity), eq_comm (a := ω * √(L * C)),
    show ω * √(L * C) = √(ω ^ 2 * (L * C)) by rw [Real.sqrt_mul (sq_nonneg ω) (L * C), Real.sqrt_sq hω.le], eq_comm (a := (1 : ℝ)), Real.sqrt_eq_one]
  constructor <;> intro h <;> linarith
/-- pomozno -/
theorem fi_predznak {R X : ℝ} {U Ik : ℂ} (hR : 0 < R) (hI : Ik ≠ 0) (h : U = ((R : ℂ) + Complex.I * (X : ℂ)) * Ik) :
    (0 < fi U Ik ↔ 0 < X) ∧ (fi U Ik < 0 ↔ X < 0) ∧ (fi U Ik = 0 ↔ X = 0) := by
  rw [((breme hR h).2.2.2 hI).2.2]
  refine ⟨?_, ?_, ?_⟩
  · rw [Real.arctan_pos]; exact ⟨fun h => by have := mul_pos h hR; rwa [div_mul_cancel₀ _ hR.ne'] at this, fun h => div_pos h hR⟩
  · rw [Real.arctan_lt_zero]; exact ⟨fun h => by have := mul_neg_of_neg_of_pos h hR; rwa [div_mul_cancel₀ _ hR.ne'] at this, fun h => div_neg_of_neg_of_pos h hR⟩
  · rw [Real.arctan_eq_zero_iff, div_eq_zero_iff, or_iff_left hR.ne']

/-- Zaporedna vezava natančno: napetosti elementov, Pitagora, tan φ = X/R, predznak X, resonanca z najmanjšo Z, največjim tokom in φ = 0.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#zaporedna-vezava
besedilo: »$U_R = IR$ leži v smeri toka, $U_L = IX_L$ in $U_C = IX_C$ sta pravokotna nanj in nasprotno usmerjena, zato je njuna vsota $I(X_L - X_C)$. Po Pitagori $U = I\sqrt{R^2 + X^2}$, kar da $Z$, in $\tan\varphi = X/R$. Če je $X > 0$, je vezje induktivno (tok zaostaja), če je $X < 0$, kapacitivno (tok prehiteva). Pri $X_L = X_C$, torej pri **resonančni** krožni frekvenci $\omega_0 = 1/\sqrt{LC}$, je $Z = R$ najmanjša, tok največji in $\varphi = 0$.« -/
theorem zaporedna_vezava {R L C ω : ℝ} {U Ik UR UL UC : ℂ} (hR : 0 < R) (hL : 0 < L) (hC : 0 < C) (hω : 0 < ω) (hI : Ik ≠ 0) (h : Zap R L C ω U Ik UR UL UC) :
    UR = (R : ℂ) * Ik ∧ UL = Complex.I * ((ω * L : ℝ) : ℂ) * Ik ∧ UC = -Complex.I * ((1 / (ω * C) : ℝ) : ℂ) * Ik ∧
      UL + UC = Complex.I * ((ω * L - 1 / (ω * C) : ℝ) : ℂ) * Ik ∧ ‖U‖ = ‖Ik‖ * √(R ^ 2 + (ω * L - 1 / (ω * C)) ^ 2) ∧
      tan (fi U Ik) = (ω * L - 1 / (ω * C)) / R ∧ (0 < ω * L - 1 / (ω * C) ↔ 0 < fi U Ik) ∧ (ω * L - 1 / (ω * C) < 0 ↔ fi U Ik < 0) ∧
      (ω * L = 1 / (ω * C) ↔ ω = 1 / √(L * C)) ∧
      (ω = 1 / √(L * C) → √(R ^ 2 + (ω * L - 1 / (ω * C)) ^ 2) = R ∧ fi U Ik = 0 ∧
        ∀ w, 0 < w → w ≠ ω → R < √(R ^ 2 + (w * L - 1 / (w * C)) ^ 2) ∧ ‖U‖ / √(R ^ 2 + (w * L - 1 / (w * C)) ^ 2) < ‖Ik‖) := by
  have z := zap_z hC hω h
  have s := fi_predznak hR hI z.1
  have b := breme hR z.1
  have r := res_iff hL hC hω
  refine ⟨h.upor, z.2.1, z.2.2, ?_, ?_, ?_, s.1.symm, s.2.1.symm, by rw [← sub_eq_zero]; exact r, fun e => ?_⟩
  · rw [z.2.1, z.2.2]; push_cast; ring
  · rw [b.1]; have : 0 < √(R ^ 2 + (ω * L - 1 / (ω * C)) ^ 2) := by positivity
    field_simp
  · rw [(b.2.2.2 hI).2.2, Real.tan_arctan]
  · have x := r.2 e
    have a : √(R ^ 2 + (ω * L - 1 / (ω * C)) ^ 2) = R := by rw [x, show R ^ 2 + 0 ^ 2 = R ^ 2 by ring, Real.sqrt_sq hR.le]
    refine ⟨a, s.2.2.2 x, fun w hw hn => ?_⟩
    have j : w * L - 1 / (w * C) ≠ 0 := fun k => hn (((res_iff hL hC hw).1 k).trans e.symm)
    have g : R < √(R ^ 2 + (w * L - 1 / (w * C)) ^ 2) := Real.lt_sqrt_of_sq_lt (by have := sq_pos_of_ne_zero j; linarith)
    have n : 0 < ‖U‖ := by
      rw [z.1, norm_mul]; exact mul_pos (norm_pos_iff.2 (z_ne hR)) (norm_pos_iff.2 hI)
    exact ⟨g, by rw [b.1, a]; exact div_lt_div_of_pos_left n hR g⟩
example := zaporedna_vezava (R := 1) one_pos one_pos one_pos one_pos one_ne_zero (zap_je (L := 1) one_pos one_pos 1)
example := (zaporedna_vezava (R := 1) one_pos one_pos one_pos one_pos one_ne_zero (zap_je (L := 1) one_pos one_pos 1)).2.2.2.2.2.2.2.2.2 (by simp)

/-- Upornik 30 Ω in tuljava 40 Ω: Z = 50 Ω; velikost vsote napetosti je vsota velikosti (70·I) natanko tedaj, ko sta kazalca v isti smeri.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#pitagora
besedilo: »$50\,\Omega$. Kazalca sta pravokotna, zato velja Pitagora: $\sqrt{30^2 + 40^2} = 50$. Vsota $70\,\Omega$ bi veljala le, če bi bila napetosti v fazi.« -/
theorem pitagora {U UR UL Ik : ℂ} (hI : Ik ≠ 0) (h1 : UR = (30 : ℝ) * Ik) (h2 : UL = Complex.I * (40 : ℝ) * Ik) (h : U = UR + UL) :
    ‖U‖ / ‖Ik‖ = √(30 ^ 2 + 40 ^ 2) ∧ √(30 ^ 2 + 40 ^ 2) = (50 : ℝ) ∧ ‖U‖ ≠ 70 * ‖Ik‖ ∧
      ∀ A B : ℂ, ‖A‖ = 30 * ‖Ik‖ → ‖B‖ = 40 * ‖Ik‖ → (‖A + B‖ = 70 * ‖Ik‖ ↔ SameRay ℝ A B) := by
  have s : √(30 ^ 2 + 40 ^ 2) = (50 : ℝ) := by rw [show (30 : ℝ) ^ 2 + 40 ^ 2 = 50 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  have n : ‖U‖ = √(30 ^ 2 + 40 ^ 2) * ‖Ik‖ := by rw [h, h1, h2, ← add_mul, norm_mul, norm_ab]
  have p := norm_pos_iff.2 hI
  refine ⟨by rw [n, mul_div_cancel_right₀ _ p.ne'], s, by rw [n, s]; intro k; linarith, fun A B ha hb => ?_⟩
  rw [sameRay_iff_norm_add, ha, hb]; constructor <;> intro k <;> linarith
example := pitagora (Ik := 1) one_ne_zero rfl rfl rfl
example := (pitagora (Ik := 1) one_ne_zero rfl rfl rfl).2.2.2 30 40 (by simp) (by simp)

/-! ## Moči -/
/-- pomozno -/
theorem p_razstavi (U Ik ω φ t : ℝ) : √2 * U * sin (ω * t) * (√2 * Ik * sin (ω * t - φ)) = U * Ik * cos φ - U * Ik * cos (2 * ω * t - φ) := by
  have s : √2 * √2 = 2 := Real.mul_self_sqrt (by norm_num)
  have a := Real.cos_sub (ω * t) (ω * t - φ)
  have b := Real.cos_add (ω * t) (ω * t - φ)
  rw [show ω * t - (ω * t - φ) = φ by ring] at a
  rw [show ω * t + (ω * t - φ) = 2 * ω * t - φ by ring] at b
  rw [a, b]; linear_combination (U * Ik * sin (ω * t) * sin (ω * t - φ)) * s

/-- Pri faznem zamiku med 0 in π je trenutna moč p = u·i ob nekem času negativna; enako pri −π < φ < 0.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#negativna-moc
besedilo: »Moč v vsakem trenutku je $p = u \cdot i$. Ker sta $u$ in $i$ zamaknjena, je $p$ del periode negativna« -/
theorem negativna_moc {U Ik ω φ : ℝ} (hU : 0 < U) (hI : 0 < Ik) (hω : 0 < ω) (hφ : φ ≠ 0) (h1 : -π < φ) (h2 : φ < π) :
    ∃ t, √2 * U * sin (ω * t) * (√2 * Ik * sin (ω * t - φ)) < 0 := by
  refine ⟨φ / (2 * ω), ?_⟩
  rw [p_razstavi, show 2 * ω * (φ / (2 * ω)) - φ = 0 by field_simp; ring, Real.cos_zero]
  have c : cos φ < 1 := lt_of_le_of_ne (Real.cos_le_one φ) fun e => hφ
    ((Real.cos_eq_one_iff_of_lt_of_lt (by linarith [Real.pi_pos]) (by linarith [Real.pi_pos])).1 e)
  nlinarith [mul_pos hU hI]
example := negativna_moc one_pos one_pos one_pos one_ne_zero (by linarith [Real.pi_gt_three]) (by linarith [Real.pi_gt_three])

/-- Delovna moč je povprečje trenutne moči.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#delovna-moc
besedilo: »$P = U I \cos\varphi$ v vatih ($\mathrm{W}$): povprečje« -/
theorem delovna_moc {ω : ℝ} (U Ik φ : ℝ) (hω : 0 < ω) :
    pov (2 * π / ω) (fun t => √2 * U * sin (ω * t) * (√2 * Ik * sin (ω * t - φ))) = U * Ik * cos φ := by
  simp only [p_razstavi]; exact pov_cos hω _ _ _
example := delovna_moc 230 8 1 one_pos

/-- Jalova moč je amplituda dela trenutne moči, ki niha sem in tja: ima povprečje nič, preostanek ima isti predznak ves čas.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#jalova-moc
besedilo: »$Q = U I \sin\varphi$ v voltamperih reaktivnih ($\mathrm{var}$): energija, ki niha sem in tja« -/
theorem jalova_moc {ω : ℝ} (U Ik φ : ℝ) (hω : 0 < ω) :
    (∀ t, √2 * U * sin (ω * t) * (√2 * Ik * sin (ω * t - φ)) = U * Ik * cos φ * (1 - cos (2 * ω * t)) - U * Ik * sin φ * sin (2 * ω * t)) ∧
      pov (2 * π / ω) (fun t => U * Ik * sin φ * sin (2 * ω * t)) = 0 ∧ ∀ t, 0 ≤ 1 - cos (2 * ω * t) := by
  refine ⟨fun t => by rw [p_razstavi, Real.cos_sub]; ring, ?_, fun t => by linarith [Real.cos_le_one (2 * ω * t)]⟩
  have k := int_cos (φ := π / 2) hω
  simp only [Real.cos_sub_pi_div_two] at k
  rw [pov, intervalIntegral.integral_const_mul, k]; ring
example := jalova_moc 230 8 1 one_pos

/-- Trikotnik moči: S² = P² + Q², faktor moči P/S = cos φ (S ≠ 0).
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#trikotnik-moci
besedilo: »Moči tvorijo **trikotnik moči**: $P$ vodoravno, $Q$ navpično, $S$ hipotenuza, $S^2 = P^2 + Q^2$. Razmerje $\cos\varphi = P/S$ je **faktor moči**.« -/
theorem trikotnik_moci {U Ik φ P Q S : ℝ} (hP : P = U * Ik * cos φ) (hQ : Q = U * Ik * sin φ) (hS : S = U * Ik) (h : S ≠ 0) :
    S ^ 2 = P ^ 2 + Q ^ 2 ∧ cos φ = P / S := by
  refine ⟨by rw [hP, hQ, hS]; linear_combination (-(U * Ik) ^ 2) * Real.sin_sq_add_cos_sq φ, ?_⟩
  rw [hP, ← hS]; field_simp
example := trikotnik_moci (U := 230) (Ik := 8) (φ := 1) rfl rfl rfl (by norm_num)

/-- Izpeljava delovne moči; pri zaporedni vezavi P = I²R in Q = I²X.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#izpeljava-moci
besedilo: »Naj bo $u = \sqrt{2}\,U\sin\omega t$ in $i = \sqrt{2}\,I\sin(\omega t - \varphi)$. Z $\sin a \sin b = \tfrac12[\cos(a - b) - \cos(a + b)]$ dobimo $p = ui = UI\cos\varphi - UI\cos(2\omega t - \varphi)$. Drugi člen niha z dvojno frekvenco in ima povprečje čez periodo nič, zato $P = UI\cos\varphi$. Pri zaporedni vezavi z $U = IZ$ in $\cos\varphi = R/Z$ sledi $P = I^2 R$, enako $Q = I^2 X$: delovno moč troši le upornost.« -/
theorem izpeljava_moci {ω R X : ℝ} {U Ik : ℂ} (φ : ℝ) (hω : 0 < ω) (hR : 0 < R) (h : U = ((R : ℂ) + Complex.I * (X : ℂ)) * Ik) :
    (∀ a b, sin a * sin b = 1 / 2 * (cos (a - b) - cos (a + b))) ∧
      (∀ t, √2 * ‖U‖ * sin (ω * t) * (√2 * ‖Ik‖ * sin (ω * t - φ)) = ‖U‖ * ‖Ik‖ * cos φ - ‖U‖ * ‖Ik‖ * cos (2 * ω * t - φ)) ∧
      pov (2 * π / ω) (fun t => ‖U‖ * ‖Ik‖ * cos (2 * ω * t - φ)) = 0 ∧
      pov (2 * π / ω) (fun t => √2 * ‖U‖ * sin (ω * t) * (√2 * ‖Ik‖ * sin (ω * t - φ))) = ‖U‖ * ‖Ik‖ * cos φ ∧
      ‖U‖ * ‖Ik‖ * cos (fi U Ik) = ‖Ik‖ ^ 2 * R ∧ ‖U‖ * ‖Ik‖ * sin (fi U Ik) = ‖Ik‖ ^ 2 * X :=
  ⟨fun a b => by rw [Real.cos_sub, Real.cos_add]; ring, p_razstavi _ _ _ _, by rw [pov, intervalIntegral.integral_const_mul, int_cos hω]; ring,
    delovna_moc _ _ _ hω, (breme hR h).2.1, (breme hR h).2.2.1⟩
example := izpeljava_moci (R := 1) (X := 1) (Ik := 1) 1 one_pos one_pos rfl

/-- pomozno -/
theorem tul_fi {X : ℝ} {U Ik : ℂ} (hX : 0 < X) (hI : Ik ≠ 0) (h : U = Complex.I * (X : ℂ) * Ik) : fi U Ik = π / 2 ∧ ‖Ik‖ = ‖U‖ / X := by
  constructor
  · rw [fi, h, mul_div_cancel_right₀ _ hI, mul_comm, Complex.arg_real_mul _ hX, Complex.arg_I]
  · rw [h, norm_mul, norm_mul, Complex.norm_I, one_mul, Complex.norm_real, Real.norm_of_nonneg hX.le]; field_simp

/-- Čista tuljava ne prejema delovne moči.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#cista-tuljava
besedilo: »Nič, ker je $\varphi = 90^\circ$ in $\cos 90^\circ = 0$« -/
theorem cista_tuljava {X : ℝ} {U Ik : ℂ} (hX : 0 < X) (hI : Ik ≠ 0) (h : U = Complex.I * (X : ℂ) * Ik) : Pm U Ik = 0 ∧ fi U Ik = π / 2 ∧ cos (π / 2) = 0 := by
  have k := (tul_fi hX hI h).1
  exact ⟨by rw [Pm, k, Real.cos_pi_div_two, mul_zero], k, Real.cos_pi_div_two⟩
example := cista_tuljava (Ik := 1) one_pos one_ne_zero rfl

/-- Vzporedni kondenzator (tok jωCU) pusti P enako in zmanjša jalovo moč za ωCU².
pomozno -/
theorem kompen {U Ib : ℂ} (ω C : ℝ) : Pm U (Ib + Complex.I * ω * C * U) = Pm U Ib ∧ Qm U (Ib + Complex.I * ω * C * U) = Qm U Ib - ω * C * ‖U‖ ^ 2 := by
  have k := kompl U (Ib + Complex.I * ω * C * U)
  have e : U * (starRingEnd ℂ) (Ib + Complex.I * ω * C * U) = (Pm U Ib : ℂ) + Complex.I * ((Qm U Ib - ω * C * ‖U‖ ^ 2 : ℝ) : ℂ) := by
    have m : U * (starRingEnd ℂ) U = (‖U‖ : ℂ) ^ 2 := Complex.mul_conj' U
    simp only [map_add, map_mul, Complex.conj_I, Complex.conj_ofReal]
    have a := kompl U Ib
    push_cast; linear_combination a - Complex.I * ω * C * m
  rw [e] at k
  have p := congrArg Complex.re k
  have q := congrArg Complex.im k
  rw [re_ab, re_ab] at p
  rw [im_ab, im_ab] at q
  exact ⟨p.symm, q.symm⟩

/-- Kompenzacija: Q_C = U²/X_C = ωCU² (kondenzator ima nasprotno jalovo moč), P ostane; Q se zmanjša, z njo S in tok, če Q_C ne presega Q (brez prekompenzacije); potrebni Q_C za tan φ₂.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#kompenzacija
besedilo: »Kondenzator, vezan vzporedno k induktivnemu bremenu, ima jalovo moč nasprotnega predznaka, $Q_C = U^2/X_C = \omega C U^2$. Napetost na bremenu ostane ista, zato se $P$ ne spremeni; skupna jalova moč $Q - Q_C$ pa pade, z njo $S$ in tok v dovodu, dokler $Q_C$ ne preseže $Q$. Za dvig faktorja moči s $\cos\varphi_1$ na $\cos\varphi_2$ potrebujemo $Q_C = P(\tan\varphi_1 - \tan\varphi_2)$, ker je $Q = P\tan\varphi$.« -/
theorem kompenzacija {U Ib : ℂ} {ω C : ℝ} (hω : 0 < ω) (hC : 0 < C) (hU : U ≠ 0) (hP : 0 < Pm U Ib) (hQ : ω * C * ‖U‖ ^ 2 ≤ Qm U Ib) :
    Qm U (Complex.I * ω * C * U) = -(ω * C * ‖U‖ ^ 2) ∧ ‖U‖ ^ 2 / (1 / (ω * C)) = ω * C * ‖U‖ ^ 2 ∧ Pm U (Ib + Complex.I * ω * C * U) = Pm U Ib ∧
      Qm U (Ib + Complex.I * ω * C * U) = Qm U Ib - ω * C * ‖U‖ ^ 2 ∧ ‖Ib + Complex.I * ω * C * U‖ < ‖Ib‖ ∧ Qm U Ib = Pm U Ib * tan (fi U Ib) ∧
      ∀ φ₂, Qm U (Ib + Complex.I * ω * C * U) = Pm U Ib * tan φ₂ ↔ ω * C * ‖U‖ ^ 2 = Pm U Ib * (tan (fi U Ib) - tan φ₂) := by
  have k := kompen (U := U) (Ib := Ib) ω C
  have n := norm_pos_iff.2 hU
  have c := (kompen (U := U) (Ib := 0) ω C).2
  rw [zero_add, show Qm U 0 = 0 by simp [Qm], zero_sub] at c
  have t : Qm U Ib = Pm U Ib * tan (fi U Ib) := by
    have : cos (fi U Ib) ≠ 0 := fun h => by rw [Pm, h, mul_zero] at hP; exact lt_irrefl _ hP
    rw [Qm, Pm, Real.tan_eq_sin_div_cos]; field_simp
  refine ⟨c, by field_simp, k.1, k.2, ?_, t, fun φ₂ => by rw [k.2, mul_sub, ← t]; constructor <;> intro h <;> linarith⟩
  have a := trik U (Ib + Complex.I * ω * C * U)
  have b := trik U Ib
  rw [k.1, k.2] at a
  have q : 0 < ω * C * ‖U‖ ^ 2 := by positivity
  have l : (‖U‖ * ‖Ib + Complex.I * ω * C * U‖) ^ 2 < (‖U‖ * ‖Ib‖) ^ 2 := by rw [a, b]; nlinarith
  exact lt_of_mul_lt_mul_left (lt_of_pow_lt_pow_left₀ 2 (by positivity) l) n.le
/-- Breme 1 + j pri toku 1 ima P = Q = 1.
pomozno -/
theorem k_je : Pm (((1 : ℝ) : ℂ) + Complex.I * ((1 : ℝ) : ℂ)) 1 = 1 ∧ Qm (((1 : ℝ) : ℂ) + Complex.I * ((1 : ℝ) : ℂ)) 1 = 1 ∧
    ‖((1 : ℝ) : ℂ) + Complex.I * ((1 : ℝ) : ℂ)‖ ^ 2 = 2 := by
  have b := breme (R := 1) (X := 1) (U := ((1 : ℝ) : ℂ) + Complex.I * ((1 : ℝ) : ℂ)) (Ik := 1) one_pos (by rw [mul_one])
  refine ⟨by rw [b.2.1]; simp, by rw [b.2.2.1]; simp, by rw [norm_ab, Real.sq_sqrt (by norm_num)]; norm_num⟩
example := kompenzacija (ω := 1) (C := 1 / 2) one_pos (by norm_num) (z_ne one_pos) (by rw [k_je.1]; norm_num) (by rw [k_je.2.1, k_je.2.2]; norm_num)

/-! ## Primer 1: dušilka -/
/-- Tuljava na napetosti s frekvenco f: X_L = 2πfL, I = U/X_L.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#obrazci-dusilka
besedilo: »$X_L = 2\pi f L$, $\quad I = \dfrac{U}{X_L}$« -/
theorem obrazci_dusilka {f L : ℝ} {U Ik : ℂ} (hf : 0 < f) (hL : 0 < L) (h : U = Complex.I * ((2 * π * f : ℝ) : ℂ) * L * Ik) : ‖Ik‖ = ‖U‖ / (2 * π * f * L) := by
  have p := Real.pi_pos
  rw [h]; simp only [norm_mul, Complex.norm_I, Complex.norm_real, Real.norm_of_nonneg (by positivity : 0 ≤ 2 * π * f), Real.norm_of_nonneg hL.le]; field_simp
example := obrazci_dusilka (Ik := 1) one_pos one_pos rfl

/-- Korak 1: reaktanca dušilke.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#p1-reaktanca
besedilo: »$X_L = 2\pi \cdot 50\,\mathrm{Hz} \cdot 0{,}5\,\mathrm{H} \approx 157{,}1\,\Omega$.« -/
theorem p1_reaktanca : |2 * π * 50 * 0.5 - 157.1| < 0.05 := by
  have w := w50
  rw [abs_lt]; constructor <;> linarith [w.1, w.2]

/-- Korak 2: tok dušilke iz zakona tuljave.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#p1-tok
besedilo: »$I = \dfrac{230\,\mathrm{V}}{157{,}1\,\Omega} \approx 1{,}46\,\mathrm{A}$.« -/
theorem p1_tok {U Ik : ℂ} (hU : ‖U‖ = 230) (h : U = Complex.I * ((2 * π * 50 : ℝ) : ℂ) * (0.5 : ℝ) * Ik) :
    ‖Ik‖ = 230 / (2 * π * 50 * 0.5) ∧ |‖Ik‖ - 1.46| < 0.005 ∧ |230 / 157.1 - (1.46 : ℝ)| < 0.005 := by
  have k := obrazci_dusilka (by norm_num) (by norm_num) h
  rw [hU] at k
  refine ⟨k, ?_, by norm_num [abs_lt]⟩
  rw [k]; exact bl (mdl (by norm_num) (by norm_num) (mto (230 : ℝ)) (mmn (by norm_num) (by norm_num) w50 (mto (0.5 : ℝ)))) (by norm_num) (by norm_num)
/-- Tuljava z dano napetostjo.
pomozno -/
theorem tul_je {x : ℂ} (hx : x ≠ 0) (U : ℂ) : U = x * (U / x) := by field_simp
/-- pomozno -/
theorem dus_ne : Complex.I * ((2 * π * 50 : ℝ) : ℂ) * ((0.5 : ℝ) : ℂ) ≠ 0 := by
  have : (2 * π * 50 : ℝ) ≠ 0 := by have := Real.pi_pos; positivity
  exact mul_ne_zero (mul_ne_zero Complex.I_ne_zero (by exact_mod_cast this)) (by norm_num)
example := p1_tok (U := 230) (by simp) (tul_je dus_ne 230)

/-- Odgovor: reaktanca, tok in ničelna delovna moč, ker je φ = 90°.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#p1-odgovor
besedilo: »Odgovor: reaktanca je približno $157\,\Omega$, tok pa $1{,}46\,\mathrm{A}$. Delovna moč je kljub toku enaka nič, ker je $\varphi = 90^\circ$.« -/
theorem p1_odgovor {U Ik : ℂ} (hU : ‖U‖ = 230) (h : U = Complex.I * ((2 * π * 50 : ℝ) : ℂ) * (0.5 : ℝ) * Ik) :
    |2 * π * 50 * 0.5 - 157| < 0.5 ∧ |‖Ik‖ - 1.46| < 0.005 ∧ Pm U Ik = 0 ∧ fi U Ik = π / 2 := by
  have p := Real.pi_pos
  have i : Ik ≠ 0 := fun e => by rw [h, e] at hU; simp at hU
  have t := cista_tuljava (U := U) (X := 2 * π * 50 * 0.5) (by positivity) i (by rw [h]; push_cast; ring)
  exact ⟨by have w := w50; rw [abs_lt]; constructor <;> linarith [w.1, w.2], (p1_tok hU h).2.1, t.1, t.2.1⟩
example := p1_odgovor (U := 230) (by simp) (tul_je dus_ne 230)

/-! ## Primer 2: mešalnik -/
/-- Upor in tuljava zaporedno: Z, tok in faktor moči.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#obrazci-rl
besedilo: »$Z = \sqrt{R^2 + X_L^2}$, $\quad I = \dfrac{U}{Z}$, $\quad \cos\varphi = \dfrac{R}{Z}$« -/
theorem obrazci_rl {R XL : ℝ} {U UR UL Ik : ℂ} (hR : 0 < R) (hI : Ik ≠ 0) (h1 : UR = (R : ℂ) * Ik) (h2 : UL = Complex.I * (XL : ℂ) * Ik) (h : U = UR + UL) :
    ‖U‖ / ‖Ik‖ = √(R ^ 2 + XL ^ 2) ∧ ‖Ik‖ = ‖U‖ / √(R ^ 2 + XL ^ 2) ∧ cos (fi U Ik) = R / √(R ^ 2 + XL ^ 2) := by
  have e : U = ((R : ℂ) + Complex.I * (XL : ℂ)) * Ik := by rw [h, h1, h2]; ring
  exact ⟨by rw [e, norm_mul, norm_ab, mul_div_cancel_right₀ _ (norm_ne_zero_iff.2 hI)], (breme hR e).1, ((breme hR e).2.2.2 hI).1⟩
example := obrazci_rl (R := 36) (XL := 48) (Ik := 1) (by norm_num) one_ne_zero rfl rfl rfl

/-- Moči P, Q in S kot deli kompleksne moči: |P + jQ| = UI.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#obrazci-moci
besedilo: »$P = UI\cos\varphi$, $\quad Q = UI\sin\varphi$, $\quad S = UI$« -/
theorem obrazci_moci (U Ik : ℂ) : (U * (starRingEnd ℂ) Ik).re = ‖U‖ * ‖Ik‖ * cos (fi U Ik) ∧ (U * (starRingEnd ℂ) Ik).im = ‖U‖ * ‖Ik‖ * sin (fi U Ik) ∧
    ‖U * (starRingEnd ℂ) Ik‖ = ‖U‖ * ‖Ik‖ := by
  rw [kompl, re_ab, im_ab, ← kompl, norm_mul, Complex.norm_conj]; exact ⟨rfl, rfl, rfl⟩

/-- pomozno -/
theorem s60 : √(36 ^ 2 + 48 ^ 2) = (60 : ℝ) := by rw [show (36 : ℝ) ^ 2 + 48 ^ 2 = 60 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
/-- Mešalnik: vse iz U = (36 + 48j)·I in |U| = 230.
pomozno -/
theorem mes {U Ik : ℂ} (hU : ‖U‖ = 230) (h : U = (((36 : ℝ) : ℂ) + Complex.I * ((48 : ℝ) : ℂ)) * Ik) : ‖Ik‖ = 230 / 60 ∧ cos (fi U Ik) = 36 / 60 ∧
    sin (fi U Ik) = 48 / 60 ∧ fi U Ik = arctan (48 / 36) ∧ Pm U Ik = 230 * (230 / 60) * (36 / 60) ∧ Qm U Ik = 230 * (230 / 60) * (48 / 60) := by
  have b := breme (by norm_num) h
  rw [s60, hU] at b
  have i : Ik ≠ 0 := fun e => by rw [h, e] at hU; simp at hU
  have c := b.2.2.2 i
  exact ⟨b.1, c.1, c.2.1, c.2.2, by rw [Pm, hU, b.1, c.1], by rw [Qm, hU, b.1, c.2.1]⟩

/-- Korak 1: impedanca navitja kot |R + jX_L|.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#p2-impedanca
besedilo: »Kazalca $R$ in $X_L$ sta pravokotna: $Z = \sqrt{36^2 + 48^2}\,\Omega = 60\,\Omega$.« -/
theorem p2_impedanca : ‖((36 : ℝ) : ℂ) + Complex.I * ((48 : ℝ) : ℂ)‖ = √(36 ^ 2 + 48 ^ 2) ∧ √(36 ^ 2 + 48 ^ 2) = (60 : ℝ) ∧
    ((36 : ℝ) : ℂ).re * (Complex.I * ((48 : ℝ) : ℂ)).re + ((36 : ℝ) : ℂ).im * (Complex.I * ((48 : ℝ) : ℂ)).im = 0 := ⟨norm_ab _ _, s60, by simp⟩

/-- Korak 2: tok skozi navitje.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#p2-tok
besedilo: »$I = \dfrac{230\,\mathrm{V}}{60\,\Omega} \approx 3{,}83\,\mathrm{A}$« -/
theorem p2_tok {U Ik : ℂ} (hU : ‖U‖ = 230) (h : U = (((36 : ℝ) : ℂ) + Complex.I * ((48 : ℝ) : ℂ)) * Ik) : ‖Ik‖ = 230 / 60 ∧ |‖Ik‖ - 3.83| < 0.005 := by
  rw [(mes hU h).1]; norm_num [abs_lt]
example := p2_tok (U := 230) (by simp) (br_je (by norm_num) 48 230)

/-- pomozno -/
theorem st531 : |arctan (48 / 36) * 180 / π - 53.1| < 0.05 := by
  have := stv (x := 48 / 36) (a := 1 / 7) (b := 1 / 7) (d := 8.1) (e := 0.05) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (by norm_num)
  norm_num at this ⊢; exact this

/-- Korak 3: faktor moči, sinus in fazni kot.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#p2-faktor
besedilo: »Faktor moči: $\cos\varphi = \dfrac{36}{60} = 0{,}6$, zato $\sin\varphi = 0{,}8$ in $\varphi \approx 53{,}1^\circ$.« -/
theorem p2_faktor {U Ik : ℂ} (hU : ‖U‖ = 230) (h : U = (((36 : ℝ) : ℂ) + Complex.I * ((48 : ℝ) : ℂ)) * Ik) :
    cos (fi U Ik) = 36 / 60 ∧ (36 : ℝ) / 60 = 0.6 ∧ sin (fi U Ik) = 0.8 ∧ |fi U Ik * 180 / π - 53.1| < 0.05 := by
  have m := mes hU h
  exact ⟨m.2.1, by norm_num, by rw [m.2.2.1]; norm_num, by rw [m.2.2.2.1]; exact st531⟩
example := p2_faktor (U := 230) (by simp) (br_je (by norm_num) 48 230)

/-- Korak 4: navidezna moč.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#p2-navidezna
besedilo: »Navidezna moč: $S = 230\,\mathrm{V} \cdot 3{,}833\,\mathrm{A} \approx 882\,\mathrm{VA}$.« -/
theorem p2_navidezna {U Ik : ℂ} (hU : ‖U‖ = 230) (h : U = (((36 : ℝ) : ℂ) + Complex.I * ((48 : ℝ) : ℂ)) * Ik) :
    |‖U‖ * ‖Ik‖ - 882| < 0.5 ∧ |‖Ik‖ - 3.833| < 0.0005 ∧ |230 * 3.833 - (882 : ℝ)| < 0.5 := by
  rw [hU, (mes hU h).1]; norm_num [abs_lt]
example := p2_navidezna (U := 230) (by simp) (br_je (by norm_num) 48 230)

/-- Korak 5: delovna moč po obeh poteh, UI cos φ in I²R.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#p2-delovna
besedilo: »Delovna moč: $P = S \cos\varphi \approx 882 \cdot 0{,}6\,\mathrm{W} \approx 529\,\mathrm{W}$. Preverimo z $I^2 R = 3{,}833^2 \cdot 36 \approx 529\,\mathrm{W}$; toplota in delo nastajata le v »$R$-delu«.« -/
theorem p2_delovna {U Ik : ℂ} (hU : ‖U‖ = 230) (h : U = (((36 : ℝ) : ℂ) + Complex.I * ((48 : ℝ) : ℂ)) * Ik) : Pm U Ik = ‖U‖ * ‖Ik‖ * cos (fi U Ik) ∧
    |Pm U Ik - 529| < 0.5 ∧ |882 * 0.6 - (529 : ℝ)| < 0.5 ∧ Pm U Ik = ‖Ik‖ ^ 2 * 36 ∧ |3.833 ^ 2 * 36 - (529 : ℝ)| < 0.5 := by
  refine ⟨rfl, ?_, by norm_num [abs_lt], (breme (by norm_num) h).2.1, by norm_num [abs_lt]⟩
  rw [(mes hU h).2.2.2.2.1]; norm_num [abs_lt]
example := p2_delovna (U := 230) (by simp) (br_je (by norm_num) 48 230)

/-- Korak 6: jalova moč.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#p2-jalova
besedilo: »$Q = S \sin\varphi \approx 705\,\mathrm{var}$.« -/
theorem p2_jalova {U Ik : ℂ} (hU : ‖U‖ = 230) (h : U = (((36 : ℝ) : ℂ) + Complex.I * ((48 : ℝ) : ℂ)) * Ik) :
    Qm U Ik = ‖U‖ * ‖Ik‖ * sin (fi U Ik) ∧ |Qm U Ik - 705| < 0.5 := by
  refine ⟨rfl, ?_⟩
  rw [(mes hU h).2.2.2.2.2]; norm_num [abs_lt]
example := p2_jalova (U := 230) (by simp) (br_je (by norm_num) 48 230)

/-- Odgovor: vse količine mešalnika; v eni uri 0,53 kWh.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#p2-odgovor
besedilo: »tok je $3{,}83\,\mathrm{A}$, $\cos\varphi = 0{,}6$, $P \approx 529\,\mathrm{W}$, $Q \approx 705\,\mathrm{var}$, $S \approx 882\,\mathrm{VA}$. Sošolec je izračunal $S$; števec šteje $P$, zato v eni uri pokaže $0{,}53\,\mathrm{kWh}$« -/
theorem p2_odgovor {U Ik : ℂ} (hU : ‖U‖ = 230) (h : U = (((36 : ℝ) : ℂ) + Complex.I * ((48 : ℝ) : ℂ)) * Ik) : |‖Ik‖ - 3.83| < 0.005 ∧ cos (fi U Ik) = 0.6 ∧
    |Pm U Ik - 529| < 0.5 ∧ |Qm U Ik - 705| < 0.5 ∧ |‖U‖ * ‖Ik‖ - 882| < 0.5 ∧ |Pm U Ik * 1 / 1000 - 0.53| < 0.005 := by
  refine ⟨(p2_tok hU h).2, (p2_faktor hU h).1.trans (by norm_num), (p2_delovna hU h).2.1, (p2_jalova hU h).2, (p2_navidezna hU h).1, ?_⟩
  rw [(mes hU h).2.2.2.2.1]; norm_num [abs_lt]
example := p2_odgovor (U := 230) (by simp) (br_je (by norm_num) 48 230)

/-! ## Primer 3: kompresor -/
/-- pomozno -/
theorem fi_PQ {U Ik : ℂ} (hP : 0 < Pm U Ik) : fi U Ik = arctan (Qm U Ik / Pm U Ik) ∧ 0 < cos (fi U Ik) := by
  have s : 0 ≤ ‖U‖ * ‖Ik‖ := by positivity
  have c : 0 < cos (fi U Ik) := by
    by_contra h
    have := mul_nonpos_of_nonneg_of_nonpos s (not_lt.1 h)
    unfold Pm at hP; linarith
  have n : ‖U‖ * ‖Ik‖ ≠ 0 := fun h => by rw [Pm, h, zero_mul] at hP; exact lt_irrefl _ hP
  have r : 0 < (U / Ik).re := by
    rw [← Complex.norm_mul_cos_arg (U / Ik)]
    have : 0 < ‖U / Ik‖ := by rw [norm_div]; exact div_pos (lt_of_le_of_ne (norm_nonneg _) (left_ne_zero_of_mul n).symm) (lt_of_le_of_ne (norm_nonneg _) (right_ne_zero_of_mul n).symm)
    exact mul_pos this c
  have b := abs_lt.1 (Complex.abs_arg_lt_pi_div_two_iff.2 (Or.inl r))
  refine ⟨?_, c⟩
  rw [← Real.arctan_tan (x := fi U Ik) b.1 b.2, Real.tan_eq_sin_div_cos, Qm, Pm, mul_div_mul_left _ _ n]

/-- Količine iz meritev U, I, P: S, faktor moči, Q in nadomestno zaporedno vezje R, X_L.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#obrazci-meritev
besedilo: »$S = UI$, $\quad \cos\varphi = \dfrac{P}{S}$, $\quad Q = \sqrt{S^2 - P^2}$, $\quad R = \dfrac{P}{I^2}$, $\quad X_L = \dfrac{Q}{I^2}$« -/
theorem obrazci_meritev {R X : ℝ} {U Ik : ℂ} (hR : 0 < R) (hX : 0 ≤ X) (hI : Ik ≠ 0) (h : U = ((R : ℂ) + Complex.I * (X : ℂ)) * Ik) :
    cos (fi U Ik) = Pm U Ik / (‖U‖ * ‖Ik‖) ∧ Qm U Ik = √((‖U‖ * ‖Ik‖) ^ 2 - Pm U Ik ^ 2) ∧ R = Pm U Ik / ‖Ik‖ ^ 2 ∧ X = Qm U Ik / ‖Ik‖ ^ 2 := by
  have b := breme hR h
  have n := norm_pos_iff.2 hI
  have u : 0 < ‖U‖ := by rw [h, norm_mul]; exact mul_pos (norm_pos_iff.2 (z_ne hR)) n
  refine ⟨by rw [Pm]; field_simp, ?_, by rw [b.2.1]; field_simp, by rw [b.2.2.1]; field_simp⟩
  rw [trik, add_sub_cancel_left, Real.sqrt_sq (by rw [b.2.2.1]; positivity)]
example := obrazci_meritev (R := 1) (X := 1) (Ik := 1) one_pos zero_le_one one_ne_zero rfl

/-- Dovod po kompenzaciji: če je fazni kot φ₂, je Q_C = P(tan φ₁ − tan φ₂) = ωCU² in I₂ = P/(U cos φ₂).
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#obrazci-kompenzacija
besedilo: »kondenzator: $Q_C = P(\tan\varphi_1 - \tan\varphi_2) = \omega C U^2$, $\quad I_2 = \dfrac{P}{U\cos\varphi_2}$« -/
theorem obrazci_kompenzacija {U Ib I₂ : ℂ} {ω C : ℝ} (hP : 0 < Pm U Ib) (h : I₂ = Ib + Complex.I * ω * C * U) :
    Pm U Ib * (tan (fi U Ib) - tan (fi U I₂)) = ω * C * ‖U‖ ^ 2 ∧ ‖I₂‖ = Pm U Ib / (‖U‖ * cos (fi U I₂)) := by
  have k := kompen (U := U) (Ib := Ib) ω C
  rw [← h] at k
  have a := fi_PQ hP
  have hP2 : 0 < Pm U I₂ := by rw [k.1]; exact hP
  have b := fi_PQ hP2
  have u : ‖U‖ ≠ 0 := fun e => by rw [Pm, e, zero_mul, zero_mul] at hP; exact lt_irrefl _ hP
  constructor
  · rw [a.1, b.1, Real.tan_arctan, Real.tan_arctan, k.1, k.2]; field_simp; ring
  · rw [← k.1, Pm, eq_div_iff (mul_ne_zero u b.2.ne')]; ring
example := obrazci_kompenzacija (ω := 1) (C := 1 / 2) (by rw [k_je.1]; norm_num) rfl

/-- pomozno -/
theorem sq3 : 1312.05 ≤ √(1840 ^ 2 - 1290 ^ 2) ∧ √(1840 ^ 2 - 1290 ^ 2) ≤ 1312.06 := mkr _ _ (mto _) (by norm_num) (by norm_num) (by norm_num)
/-- Kompresor z izmerjenimi podatki obstaja.
pomozno -/
theorem p3_je : ∃ (U Ik : ℂ) (R X : ℝ), ‖U‖ = 230 ∧ ‖Ik‖ = 8 ∧ Pm U Ik = 1290 ∧ 0 ≤ Qm U Ik ∧ 0 < R ∧ U = ((R : ℂ) + Complex.I * (X : ℂ)) * Ik := by
  have b := breme (R := 1290 / 64) (X := √(1840 ^ 2 - 1290 ^ 2) / 64) (Ik := 8) (by norm_num) rfl
  have n8 : ‖(8 : ℂ)‖ = 8 := by simp
  refine ⟨_, 8, 1290 / 64, √(1840 ^ 2 - 1290 ^ 2) / 64, ?_, n8, ?_, ?_, by norm_num, rfl⟩
  · rw [norm_mul, norm_ab, n8, div_pow (√_), Real.sq_sqrt (by norm_num),
      show ((1290 : ℝ) / 64) ^ 2 + (1840 ^ 2 - 1290 ^ 2) / 64 ^ 2 = (1840 / 64) ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]; norm_num
  · rw [b.2.1, n8]; norm_num
  · rw [b.2.2.1]; positivity
/-- pomozno -/
theorem p3_vse {U Ik : ℂ} (hU : ‖U‖ = 230) (hI : ‖Ik‖ = 8) (hP : Pm U Ik = 1290) (hQ : 0 ≤ Qm U Ik) : cos (fi U Ik) = 1290 / 1840 ∧ Qm U Ik = √(1840 ^ 2 - 1290 ^ 2) := by
  have t := trik U Ik
  rw [hU, hI, hP] at t
  constructor
  · rw [Pm, hU, hI] at hP; linarith
  · rw [show (1840 : ℝ) ^ 2 - 1290 ^ 2 = Qm U Ik ^ 2 by linarith, Real.sqrt_sq hQ]

/-- Korak 1: navidezna moč.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#p3-navidezna
besedilo: »Navidezna moč: $S = 230\,\mathrm{V} \cdot 8\,\mathrm{A} = 1840\,\mathrm{VA}$.« -/
theorem p3_navidezna {U Ik : ℂ} (hU : ‖U‖ = 230) (hI : ‖Ik‖ = 8) : ‖U * (starRingEnd ℂ) Ik‖ = 230 * 8 ∧ (230 : ℝ) * 8 = 1840 := by
  rw [(obrazci_moci U Ik).2.2, hU, hI]; norm_num
example := p3_navidezna (U := 230) (Ik := 8) (by simp) (by simp)

/-- Korak 2: faktor moči in fazni kot.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#p3-faktor
besedilo: »Faktor moči: $\cos\varphi = \dfrac{1290}{1840} \approx 0{,}70$, torej $\varphi \approx 45{,}5^\circ$.« -/
theorem p3_faktor {U Ik : ℂ} (hU : ‖U‖ = 230) (hI : ‖Ik‖ = 8) (hP : Pm U Ik = 1290) (hQ : 0 ≤ Qm U Ik) :
    cos (fi U Ik) = 1290 / 1840 ∧ |1290 / 1840 - (0.70 : ℝ)| < 0.005 ∧ |fi U Ik * 180 / π - 45.5| < 0.05 := by
  have k := p3_vse hU hI hP hQ
  refine ⟨k.1, by norm_num [abs_lt], ?_⟩
  rw [(fi_PQ (by rw [hP]; norm_num)).1, k.2, hP]
  have s := sq3
  generalize √(1840 ^ 2 - 1290 ^ 2) = q at s
  have := stv (x := q / 1290) (a := 0.0084) (b := 0.0085) (d := 0.5) (e := 0.05) (by norm_num) (by norm_num) (by linarith [s.1]) (by
    rw [show (q / 1290 - 1) / (q / 1290 + 1) = (q - 1290) / (q + 1290) by field_simp, le_div_iff₀ (by linarith [s.1]), div_le_iff₀ (by linarith [s.1])]
    constructor <;> linarith [s.1, s.2]) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  norm_num at this ⊢; exact this
example : ∃ U Ik : ℂ, cos (fi U Ik) = 1290 / 1840 := by
  obtain ⟨U, Ik, R, X, a, b, c, d, e, f⟩ := p3_je
  exact ⟨U, Ik, (p3_faktor a b c d).1⟩

/-- Korak 3: jalova moč iz trikotnika moči.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#p3-jalova
besedilo: »Jalova moč iz trikotnika moči: $Q = \sqrt{1840^2 - 1290^2}\,\mathrm{var} \approx 1312\,\mathrm{var}$.« -/
theorem p3_jalova {U Ik : ℂ} (hU : ‖U‖ = 230) (hI : ‖Ik‖ = 8) (hP : Pm U Ik = 1290) (hQ : 0 ≤ Qm U Ik) : Qm U Ik = √(1840 ^ 2 - 1290 ^ 2) ∧ |Qm U Ik - 1312| < 0.5 := by
  have k := (p3_vse hU hI hP hQ).2
  exact ⟨k, by rw [k]; exact bl sq3 (by norm_num) (by norm_num)⟩
example : ∃ U Ik : ℂ, |Qm U Ik - 1312| < 0.5 := by
  obtain ⟨U, Ik, R, X, a, b, c, d, e, f⟩ := p3_je
  exact ⟨U, Ik, (p3_jalova a b c d).2⟩

/-- Korak 4: nadomestno zaporedno vezje; R in X_L sta z meritvami določena.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#p3-vezje
besedilo: »Nadomestno vezje: delovno moč troši le upornost, zato $R = \dfrac{1290\,\mathrm{W}}{(8\,\mathrm{A})^2} \approx 20{,}2\,\Omega$; jalova moč je v tuljavi, $X_L = \dfrac{1312}{64}\,\Omega \approx 20{,}5\,\Omega$.« -/
theorem p3_vezje {U Ik : ℂ} {R X : ℝ} (hU : ‖U‖ = 230) (hI : ‖Ik‖ = 8) (hP : Pm U Ik = 1290) (hQ : 0 ≤ Qm U Ik) (hR : 0 < R)
    (h : U = ((R : ℂ) + Complex.I * (X : ℂ)) * Ik) : R = 1290 / 8 ^ 2 ∧ |R - 20.2| < 0.05 ∧ X = Qm U Ik / 64 ∧ |X - 20.5| < 0.05 ∧ |1312 / 64 - (20.5 : ℝ)| < 0.05 := by
  have b := breme hR h
  have k := (p3_vse hU hI hP hQ).2
  have s := sq3
  rw [hP, hI] at b
  rw [← k] at s
  have r : R = 1290 / 8 ^ 2 := by linarith [b.2.1]
  have x : X = Qm U Ik / 64 := by linarith [b.2.2.1]
  exact ⟨r, by rw [r]; norm_num [abs_lt], x, by rw [x, abs_lt]; constructor <;> linarith [s.1, s.2], by norm_num [abs_lt]⟩
example : ∃ R : ℝ, |R - 20.2| < 0.05 := by
  obtain ⟨U, Ik, R, X, a, b, c, d, e, f⟩ := p3_je
  exact ⟨R, (p3_vezje a b c d e f).2.1⟩

/-- Korak 5: induktivnost iz X = 2πfL; preverba impedance z U/I.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#p3-induktivnost
besedilo: »Induktivnost: $L = \dfrac{X_L}{2\pi f} = \dfrac{20{,}5\,\Omega}{314{,}16\,\mathrm{s^{-1}}} \approx 0{,}0653\,\mathrm{H} = 65\,\mathrm{mH}$. Preverimo: $\sqrt{20{,}2^2 + 20{,}5^2} \approx 28{,}8\,\Omega \approx \dfrac{230}{8}$.« -/
theorem p3_induktivnost {U Ik : ℂ} {R X L : ℝ} (hU : ‖U‖ = 230) (hI : ‖Ik‖ = 8) (hP : Pm U Ik = 1290) (hQ : 0 ≤ Qm U Ik) (hR : 0 < R)
    (h : U = ((R : ℂ) + Complex.I * (X : ℂ)) * Ik) (hL : X = 2 * π * 50 * L) : L = X / (2 * π * 50) ∧ |L - 0.0653| < 0.00005 ∧ |L * 1000 - 65| < 0.5 ∧
      |√(20.2 ^ 2 + 20.5 ^ 2) - 28.8| < 0.05 ∧ √(R ^ 2 + X ^ 2) = 230 / 8 ∧ |230 / 8 - (28.8 : ℝ)| ≤ 0.05 := by
  have p : 2 * π * 50 ≠ 0 := by have := Real.pi_pos; positivity
  have l : L = X / (2 * π * 50) := by rw [hL]; field_simp
  have k := (p3_vse hU hI hP hQ).2
  have x := (p3_vezje hU hI hP hQ hR h).2.2.1
  rw [k] at x
  have s := sq3
  have xb : 20.5007 ≤ X ∧ X ≤ 20.501 := by rw [x]; constructor <;> linarith [s.1, s.2]
  have lb := mdl (by norm_num) (by norm_num) xb w50
  rw [← l] at lb
  refine ⟨l, bl lb (by norm_num) (by norm_num), ?_, bl (mkr 28.76 28.8 (mto _) (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num), ?_, by norm_num [abs_le]⟩
  · exact bl (mmn (by norm_num) (by norm_num) lb (mto (1000 : ℝ))) (by norm_num) (by norm_num)
  · have n := congrArg norm h
    rw [norm_mul, norm_ab, hU, hI] at n; linarith
example : ∃ L : ℝ, |L - 0.0653| < 0.00005 := by
  obtain ⟨U, Ik, R, X, a, b, c, d, e, f⟩ := p3_je
  exact ⟨X / (2 * π * 50), (p3_induktivnost a b c d e f (by have := Real.pi_pos; field_simp)).2.1⟩

/-- pomozno -/
theorem tan95 {φ : ℝ} (hs : 0 ≤ sin φ) (h : cos φ = 0.95) : tan φ = √(1 - 0.95 ^ 2) / 0.95 ∧ 0.32867 ≤ tan φ ∧ tan φ ≤ 0.32869 := by
  have t : tan φ = √(1 - 0.95 ^ 2) / 0.95 := by rw [Real.tan_eq_sin_div_cos, cos_v hs h, h]
  have b := mdl (by norm_num) (by norm_num) (mkr 0.312245 0.31225 (mto (1 - 0.95 ^ 2 : ℝ)) (by norm_num) (by norm_num) (by norm_num)) (mto (0.95 : ℝ))
  rw [← t] at b
  exact ⟨t, le_trans (by norm_num) b.1, b.2.trans (by norm_num)⟩
/-- pomozno -/
theorem kot95 : 0 ≤ sin (arccos 0.95) ∧ cos (arccos 0.95) = 0.95 :=
  ⟨by rw [Real.sin_arccos]; positivity, Real.cos_arccos (by norm_num) (by norm_num)⟩

/-- Korak 6: tan φ₂ in preostala jalova moč.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#p3-ostanek
besedilo: »Pri $\cos\varphi_2 = 0{,}95$ je $\tan\varphi_2 = \dfrac{\sqrt{1 - 0{,}95^2}}{0{,}95} \approx 0{,}329$, zato ostane $Q_2 = 1290 \cdot 0{,}329 \approx 424\,\mathrm{var}$.« -/
theorem p3_ostanek {φ₂ : ℝ} (hs : 0 ≤ sin φ₂) (h : cos φ₂ = 0.95) : tan φ₂ = √(1 - 0.95 ^ 2) / 0.95 ∧ |tan φ₂ - 0.329| < 0.0005 ∧ |1290 * tan φ₂ - 424| < 0.5 ∧
    |1290 * 0.329 - (424 : ℝ)| < 0.5 := by
  have t := tan95 hs h
  exact ⟨t.1, bl t.2 (by norm_num) (by norm_num), by rw [abs_lt]; constructor <;> linarith [t.2.1, t.2.2], by norm_num [abs_lt]⟩
example := p3_ostanek kot95.1 kot95.2

/-- Po kompenzaciji na cos φ₂ = 0,95: jalova moč kondenzatorja, kapacitivnost in tok dovoda.
pomozno -/
theorem p3_komp {U Ik I₂ : ℂ} {C : ℝ} (hU : ‖U‖ = 230) (hI : ‖Ik‖ = 8) (hP : Pm U Ik = 1290) (hQ : 0 ≤ Qm U Ik) (h : I₂ = Ik + Complex.I * (2 * π * 50 : ℝ) * C * U)
    (hc : cos (fi U I₂) = 0.95) (hs : 0 ≤ sin (fi U I₂)) : 888 ≤ 2 * π * 50 * C * 230 ^ 2 ∧ 2 * π * 50 * C * 230 ^ 2 ≤ 888.1 ∧
      2 * π * 50 * C * 230 ^ 2 = Qm U Ik - 1290 * tan (fi U I₂) ∧ ‖I₂‖ = 1290 / (230 * 0.95) := by
  have o := obrazci_kompenzacija (by rw [hP]; norm_num) h
  have k := (p3_vse hU hI hP hQ).2
  have t := (tan95 hs hc).2
  have s := sq3
  have q : Qm U Ik = 1290 * tan (fi U Ik) := by
    rw [(fi_PQ (by rw [hP]; norm_num : 0 < Pm U Ik)).1, Real.tan_arctan, hP]; field_simp
  rw [hP, hU, hc] at o
  rw [← k] at s
  have e : 2 * π * 50 * C * 230 ^ 2 = Qm U Ik - 1290 * tan (fi U I₂) := by rw [← o.1, q]; ring
  exact ⟨by rw [e]; linarith [s.1, t.2], by rw [e]; linarith [s.2, t.1], e, o.2⟩
/-- Ustrezni kondenzator obstaja.
pomozno -/
theorem p3_komp_je : ∃ (U Ik I₂ : ℂ) (C : ℝ), ‖U‖ = 230 ∧ ‖Ik‖ = 8 ∧ Pm U Ik = 1290 ∧ 0 ≤ Qm U Ik ∧ I₂ = Ik + Complex.I * (2 * π * 50 : ℝ) * C * U ∧
    cos (fi U I₂) = 0.95 ∧ 0 ≤ sin (fi U I₂) := by
  obtain ⟨U, Ik, R, X, a, b, c, d, e, f⟩ := p3_je
  have p : 2 * π * 50 ≠ 0 := by have := Real.pi_pos; positivity
  have t := tan95 kot95.1 kot95.2
  let C : ℝ := (Qm U Ik - 1290 * tan (arccos 0.95)) / (2 * π * 50 * 230 ^ 2)
  have k := kompen (U := U) (Ib := Ik) (2 * π * 50) C
  have q2 : Qm U (Ik + Complex.I * (2 * π * 50 : ℝ) * C * U) = 1290 * tan (arccos 0.95) := by
    rw [k.2, a]; simp only [C]; field_simp; ring
  rw [c] at k
  have g := (fi_PQ (U := U) (Ik := Ik + Complex.I * (2 * π * 50 : ℝ) * C * U) (by rw [k.1]; norm_num)).1
  have w : fi U (Ik + Complex.I * (2 * π * 50 : ℝ) * C * U) = arccos 0.95 := by
    rw [g, q2, k.1, mul_div_cancel_left₀ _ (by norm_num)]
    exact Real.arctan_tan (by linarith [Real.arccos_nonneg 0.95, Real.pi_pos]) (Real.arccos_lt_pi_div_two.2 (by norm_num))
  exact ⟨U, Ik, _, C, a, b, c, d, rfl, by rw [w]; exact kot95.2, by rw [w]; exact kot95.1⟩

/-- Korak 7: jalova moč kondenzatorja (P ostane 1290 W).
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#p3-kondenzator
besedilo: »Kondenzator prevzame razliko, ker $P$ ostane enaka: $Q_C = 1312 - 424 = 888\,\mathrm{var}$.« -/
theorem p3_kondenzator {U Ik I₂ : ℂ} {C : ℝ} (hU : ‖U‖ = 230) (hI : ‖Ik‖ = 8) (hP : Pm U Ik = 1290) (hQ : 0 ≤ Qm U Ik) (h : I₂ = Ik + Complex.I * (2 * π * 50 : ℝ) * C * U)
    (hc : cos (fi U I₂) = 0.95) (hs : 0 ≤ sin (fi U I₂)) : Pm U I₂ = Pm U Ik ∧ |2 * π * 50 * C * 230 ^ 2 - 888| < 0.5 ∧ (1312 : ℝ) - 424 = 888 := by
  have k := p3_komp hU hI hP hQ h hc hs
  exact ⟨by rw [h]; exact (kompen (2 * π * 50) C).1, bl ⟨k.1, k.2.1⟩ (by norm_num) (by norm_num), by norm_num⟩
example : ∃ C : ℝ, |2 * π * 50 * C * 230 ^ 2 - 888| < 0.5 := by
  obtain ⟨U, Ik, I₂, C, a, b, c, d, e, f, g⟩ := p3_komp_je
  exact ⟨C, (p3_kondenzator a b c d e f g).2.1⟩

/-- pomozno -/
theorem c_meje {C q₁ q₂ : ℝ} (h0 : 0 ≤ q₁) (h1 : q₁ ≤ 2 * π * 50 * C * 230 ^ 2) (h2 : 2 * π * 50 * C * 230 ^ 2 ≤ q₂) :
    q₁ / (314.16 * 230 ^ 2) ≤ C ∧ C ≤ q₂ / (314.159 * 230 ^ 2) := by
  have w := mmn (by norm_num) (by norm_num) w50 (mto ((230 : ℝ) ^ 2))
  have k := mdl h0 (by norm_num) ⟨h1, h2⟩ w
  have : 2 * π * 50 * C * 230 ^ 2 / (2 * π * 50 * 230 ^ 2) = C := by have := Real.pi_pos; field_simp
  rwa [this] at k

/-- Korak 8: kapacitivnost.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#p3-kapacitivnost
besedilo: »Kapacitivnost: $C = \dfrac{Q_C}{2\pi f U^2} = \dfrac{888}{314{,}16 \cdot 230^2}\,\mathrm{F} \approx 53\,\mu\mathrm{F}$.« -/
theorem p3_kapacitivnost {U Ik I₂ : ℂ} {C : ℝ} (hU : ‖U‖ = 230) (hI : ‖Ik‖ = 8) (hP : Pm U Ik = 1290) (hQ : 0 ≤ Qm U Ik) (h : I₂ = Ik + Complex.I * (2 * π * 50 : ℝ) * C * U)
    (hc : cos (fi U I₂) = 0.95) (hs : 0 ≤ sin (fi U I₂)) : C = (Qm U Ik - 1290 * tan (fi U I₂)) / (2 * π * 50 * 230 ^ 2) ∧
      |C - 53 * 10 ^ (-6 : ℤ)| < 0.5 * 10 ^ (-6 : ℤ) ∧ |888 / (314.16 * 230 ^ 2) - (53 : ℝ) * 10 ^ (-6 : ℤ)| < 0.5 * 10 ^ (-6 : ℤ) := by
  have k := p3_komp hU hI hP hQ h hc hs
  exact ⟨by rw [← k.2.2.1]; have := Real.pi_pos; field_simp, bl (c_meje (by norm_num) k.1 k.2.1) (by norm_num) (by norm_num), by norm_num [abs_lt]⟩
example : ∃ C : ℝ, |C - 53 * 10 ^ (-6 : ℤ)| < 0.5 * 10 ^ (-6 : ℤ) := by
  obtain ⟨U, Ik, I₂, C, a, b, c, d, e, f, g⟩ := p3_komp_je
  exact ⟨C, (p3_kapacitivnost a b c d e f g).2.1⟩

/-- Korak 9: tok dovoda po kompenzaciji (vsota tokov kompresorja in kondenzatorja).
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#p3-nov-tok
besedilo: »Nov tok: $I_2 = \dfrac{1290\,\mathrm{W}}{230\,\mathrm{V} \cdot 0{,}95} \approx 5{,}9\,\mathrm{A}$.« -/
theorem p3_nov_tok {U Ik I₂ : ℂ} {C : ℝ} (hU : ‖U‖ = 230) (hI : ‖Ik‖ = 8) (hP : Pm U Ik = 1290) (hQ : 0 ≤ Qm U Ik) (h : I₂ = Ik + Complex.I * (2 * π * 50 : ℝ) * C * U)
    (hc : cos (fi U I₂) = 0.95) (hs : 0 ≤ sin (fi U I₂)) : ‖I₂‖ = 1290 / (230 * 0.95) ∧ |‖I₂‖ - 5.9| < 0.05 := by
  have k := (p3_komp hU hI hP hQ h hc hs).2.2.2
  exact ⟨k, by rw [k]; norm_num [abs_lt]⟩
example : ∃ I₂ : ℂ, |‖I₂‖ - 5.9| < 0.05 := by
  obtain ⟨U, Ik, I₂, C, a, b, c, d, e, f, g⟩ := p3_komp_je
  exact ⟨I₂, (p3_nov_tok a b c d e f g).2⟩

/-- Popolna kompenzacija: Q v dovodu nič, S = P, tok P/U; do nje manjka še 0,3 A oziroma 26 µF glede na cos φ₂ = 0,95.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#popolna-kompenzacija
besedilo: »$C = \dfrac{Q_C}{2\pi f U^2} = \dfrac{1312}{2\pi \cdot 50 \cdot 230^2}\,\mathrm{F} \approx 79\,\mu\mathrm{F}$. Po kompenzaciji je $S = P$, zato $I = \dfrac{1290\,\mathrm{W}}{230\,\mathrm{V}} \approx 5{,}6\,\mathrm{A}$ namesto $8\,\mathrm{A}$« -/
theorem popolna {U Ik I₀ : ℂ} {C₀ : ℝ} (hU : ‖U‖ = 230) (hI : ‖Ik‖ = 8) (hP : Pm U Ik = 1290) (hQ : 0 ≤ Qm U Ik) (h0 : I₀ = Ik + Complex.I * (2 * π * 50 : ℝ) * C₀ * U)
    (hz : Qm U I₀ = 0) : C₀ = Qm U Ik / (2 * π * 50 * 230 ^ 2) ∧ |C₀ - 79 * 10 ^ (-6 : ℤ)| < 0.5 * 10 ^ (-6 : ℤ) ∧ ‖U‖ * ‖I₀‖ = Pm U I₀ ∧ ‖I₀‖ = 1290 / 230 ∧
      |‖I₀‖ - 5.6| < 0.05 ∧ |1290 / (230 * 0.95) - ‖I₀‖ - 0.3| < 0.05 ∧
      |1290 * (√(1 - 0.95 ^ 2) / 0.95) / (2 * π * 50 * 230 ^ 2) - 26 * 10 ^ (-6 : ℤ)| < 0.5 * 10 ^ (-6 : ℤ) := by
  have k := kompen (U := U) (Ib := Ik) (2 * π * 50) C₀
  rw [← h0, hz, hP, hU] at k
  have q := (p3_vse hU hI hP hQ).2
  have s := sq3
  rw [← q] at s
  have t := trik U I₀
  rw [hz, k.1, hU] at t
  have i : ‖I₀‖ = 1290 / 230 := by
    have : (230 * ‖I₀‖) ^ 2 = 1290 ^ 2 := by rw [t]; ring
    have := (pow_left_inj₀ (by positivity) (by norm_num) two_ne_zero).1 this
    linarith
  refine ⟨?_, bl (c_meje (q₁ := 1312.05) (q₂ := 1312.06) (by norm_num) (by linarith [k.2, s.1]) (by linarith [k.2, s.2])) (by norm_num) (by norm_num), by rw [k.1, i, hU]; norm_num, i,
    by rw [i]; norm_num [abs_lt], by rw [i]; norm_num [abs_lt], bl (mdl (by norm_num) (by norm_num) (mmn (by norm_num) (by norm_num) (mto (1290 : ℝ))
      (mdl (by norm_num) (by norm_num) (mkr (a := 0.0975) (b := 0.0975) 0.31224 0.31225 (by norm_num) (by norm_num) (by norm_num) (by norm_num)) (mto (0.95 : ℝ))))
      (mmn (by norm_num) (by norm_num) w50 (mto ((230 : ℝ) ^ 2)))) (by norm_num) (by norm_num)⟩
  rw [show Qm U Ik = 2 * π * 50 * C₀ * 230 ^ 2 by linarith [k.2]]; have := Real.pi_pos; field_simp
example : ∃ I₀ : ℂ, |‖I₀‖ - 5.6| < 0.05 := by
  obtain ⟨U, Ik, R, X, a, b, c, d, e, f⟩ := p3_je
  have k := (kompen (U := U) (Ib := Ik) (2 * π * 50) (Qm U Ik / (2 * π * 50 * 230 ^ 2))).2
  exact ⟨_, (popolna a b c d rfl (by rw [k, a]; have := Real.pi_pos; field_simp; ring)).2.2.2.2.1⟩

/-! ## Pogoste napake in povzetek -/
/-- Napaka: P = UI velja natanko pri φ = 0.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#napaka-ui
besedilo: »To velja le za grelce in žarnice z nitko, kjer je $\varphi = 0$« -/
theorem napaka_ui {U Ik : ℂ} (hU : U ≠ 0) (hI : Ik ≠ 0) : Pm U Ik = ‖U‖ * ‖Ik‖ ↔ fi U Ik = 0 := by
  have n : ‖U‖ * ‖Ik‖ ≠ 0 := mul_ne_zero (norm_ne_zero_iff.2 hU) (norm_ne_zero_iff.2 hI)
  have b := Complex.arg_mem_Ioc (U / Ik)
  constructor
  · intro h
    have c : cos (fi U Ik) = 1 := mul_left_cancel₀ n (by rw [mul_one]; exact h)
    exact (Real.cos_eq_one_iff_of_lt_of_lt (by unfold fi; linarith [b.1, Real.pi_pos]) (by unfold fi; linarith [b.2, Real.pi_pos])).1 c
  · intro h; rw [Pm, h, Real.cos_zero, mul_one]
example := napaka_ui (U := 1) (Ik := 1) one_ne_zero one_ne_zero

/-- Napaka: Z = R + X_L je pri R, X_L > 0 vedno prevelika.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#napaka-vsota
besedilo: »$Z = R + X_L$ je napačno, ker napetosti na $R$ in na $L$ nista v fazi. Kazalca sta pravokotna, zato $Z = \sqrt{R^2 + X^2}$.« -/
theorem napaka_vsota {R X : ℝ} (hR : 0 < R) (hX : 0 < X) : ‖(R : ℂ) + Complex.I * (X : ℂ)‖ = √(R ^ 2 + X ^ 2) ∧ √(R ^ 2 + X ^ 2) < R + X :=
  ⟨norm_ab R X, (Real.sqrt_lt' (by linarith)).2 (by nlinarith [mul_pos hR hX])⟩
example := napaka_vsota (R := 30) (X := 40) (by norm_num) (by norm_num)

/-- Napaka: X_C s frekvenco pada, X_L raste.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#napaka-frekvenca
besedilo: »$X_C = \dfrac{1}{\omega C}$ pada s frekvenco. S frekvenco raste $X_L$.« -/
theorem napaka_frekvenca {L C a b : ℝ} (hL : 0 < L) (hC : 0 < C) (ha : 0 < a) (hab : a < b) : 1 / (b * C) < 1 / (a * C) ∧ a * L < b * L :=
  ⟨one_div_lt_one_div_of_lt (by positivity) (mul_lt_mul_of_pos_right hab hC), mul_lt_mul_of_pos_right hab hL⟩
example := napaka_frekvenca (L := 1) (C := 1) one_pos one_pos one_pos one_lt_two

/-- Omrežje: vrh sinusa z efektivno vrednostjo U je √2·U, pri 230 V okoli 325 V.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#povzetek-omrezje
besedilo: »vrh $U_\mathrm{m} = \sqrt{2}\,U \approx 325\,\mathrm{V}$.« -/
theorem povzetek_omrezje {U Um : ℝ} (hU : 0 ≤ Um) (h : Uef (1 / 50) (fun t => Um * sin (2 * π * 50 * t)) = U) : Um = √2 * U ∧ (U = 230 → |Um - 325| < 0.5) := by
  have p := Real.pi_pos
  have e : (1 : ℝ) / 50 = 2 * π / (2 * π * 50) := by field_simp
  rw [e, uef_sin (by positivity) hU] at h
  have k : Um = √2 * U := by rw [← h]; field_simp
  refine ⟨k, fun u => ?_⟩
  rw [k, u]; exact bl (mmn (by norm_num) (by norm_num) (mkr 1.414 1.415 (mto _) (by norm_num) (by norm_num) (by norm_num)) (mto (230 : ℝ))) (by norm_num) (by norm_num)
example := povzetek_omrezje (U := Uef (1 / 50) (fun t => 1 * sin (2 * π * 50 * t))) (Um := 1) zero_le_one rfl
example := (povzetek_omrezje (U := 230) (Um := 230 * √2) (by positivity) (by
  have p := Real.pi_pos
  rw [show (1 : ℝ) / 50 = 2 * π / (2 * π * 50) by field_simp, uef_sin (by positivity) (by positivity)]; field_simp)).2 rfl

/-- Reaktanci in zamika 90° v kazalcih.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#povzetek-reaktanci
besedilo: »Reaktanci: $X_L = \omega L$ (tok zaostaja $90^\circ$), $X_C = 1/(\omega C)$ (tok prehiteva $90^\circ$).« -/
theorem povzetek_reaktanci {R L C ω : ℝ} {U Ik UR UL UC : ℂ} (hL : 0 < L) (hC : 0 < C) (hω : 0 < ω) (hI : Ik ≠ 0) (h : Zap R L C ω U Ik UR UL UC) :
    ‖UL‖ / ‖Ik‖ = ω * L ∧ fi UL Ik = π / 2 ∧ ‖UC‖ / ‖Ik‖ = 1 / (ω * C) ∧ fi UC Ik = -(π / 2) := by
  have z := zap_z hC hω h
  have n := norm_ne_zero_iff.2 hI
  have c : UC = ((1 / (ω * C) : ℝ) : ℂ) * -Complex.I * Ik := by rw [z.2.2]; ring
  have xc : 0 < 1 / (ω * C) := by positivity
  have t := tul_fi (by positivity) hI z.2.1
  refine ⟨?_, t.1, ?_, by rw [fi, c, mul_div_cancel_right₀ _ hI, Complex.arg_real_mul _ xc, Complex.arg_neg_I]⟩
  · rw [z.2.1, norm_mul, norm_mul, Complex.norm_I, one_mul, Complex.norm_real, Real.norm_of_nonneg (by positivity), mul_div_cancel_right₀ _ n]
  rw [c, norm_mul, norm_mul, norm_neg, Complex.norm_I, mul_one, Complex.norm_real, Real.norm_of_nonneg xc.le, mul_div_cancel_right₀ _ n]
example := povzetek_reaktanci (R := 1) (L := 1) one_pos one_pos one_pos one_ne_zero (zap_je one_pos one_pos 1)

/-- Impedanca, tok in faktor moči zaporednega vezja RLC.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#povzetek-impedanca
besedilo: »Impedanca: $Z = \sqrt{R^2 + (X_L - X_C)^2}$, $I = U/Z$, $\cos\varphi = R/Z$.« -/
theorem povzetek_impedanca {R L C ω Z : ℝ} {U Ik UR UL UC : ℂ} (hR : 0 < R) (hC : 0 < C) (hω : 0 < ω) (hI : Ik ≠ 0) (h : Zap R L C ω U Ik UR UL UC)
    (hZ : Z = ‖U‖ / ‖Ik‖) : Z = √(R ^ 2 + (ω * L - 1 / (ω * C)) ^ 2) ∧ ‖Ik‖ = ‖U‖ / Z ∧ cos (fi U Ik) = R / Z := by
  have k : Z = √(R ^ 2 + (ω * L - 1 / (ω * C)) ^ 2) := by rw [hZ]; exact impedanca hC hω hI rfl h
  have o := ohmov_zakon hR hI k (zap_z hC hω h).1
  exact ⟨k, o⟩
example := povzetek_impedanca (R := 1) (L := 1) one_pos one_pos one_pos one_ne_zero (zap_je one_pos one_pos 1) rfl

/-- Moči bremena v časovnem in kazalčnem opisu.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#povzetek-moci
besedilo: »Moči: $P = UI\cos\varphi$ (W), $Q = UI\sin\varphi$ (var), $S = UI$ (VA), $S^2 = P^2 + Q^2$.« -/
theorem povzetek_moci {ω : ℝ} (U Ik : ℂ) (hω : 0 < ω) :
    pov (2 * π / ω) (fun t => √2 * ‖U‖ * sin (ω * t) * (√2 * ‖Ik‖ * sin (ω * t - fi U Ik))) = ‖U‖ * ‖Ik‖ * cos (fi U Ik) ∧
      (U * (starRingEnd ℂ) Ik).im = ‖U‖ * ‖Ik‖ * sin (fi U Ik) ∧ (‖U‖ * ‖Ik‖) ^ 2 = Pm U Ik ^ 2 + Qm U Ik ^ 2 :=
  ⟨delovna_moc _ _ _ hω, (obrazci_moci U Ik).2.1, trik U Ik⟩
example := povzetek_moci 1 1 one_pos

/-- Kompenzacija zmanjša Q in tok, če Q_C ne presega Q (brez prekompenzacije); P ostane.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#povzetek-kompenzacija
besedilo: »Kompenzacija: vzporedni kondenzator zmanjša $Q$ in tok, dokler $Q_C$ ne preseže $Q$; $P$ ostane enaka.« -/
theorem povzetek_kompenzacija {U Ib : ℂ} {ω C : ℝ} (hω : 0 < ω) (hC : 0 < C) (hU : U ≠ 0) (hP : 0 < Pm U Ib) (hQ : ω * C * ‖U‖ ^ 2 ≤ Qm U Ib) :
    Qm U (Ib + Complex.I * ω * C * U) < Qm U Ib ∧ ‖Ib + Complex.I * ω * C * U‖ < ‖Ib‖ ∧ Pm U (Ib + Complex.I * ω * C * U) = Pm U Ib := by
  have k := kompenzacija hω hC hU hP hQ
  have : 0 < ω * C * ‖U‖ ^ 2 := by have := norm_pos_iff.2 hU; positivity
  exact ⟨by rw [k.2.2.2.1]; linarith, k.2.2.2.2.1, k.2.2.1⟩
example := povzetek_kompenzacija (ω := 1) (C := 1 / 2) one_pos (by norm_num) (z_ne one_pos) (by rw [k_je.1]; norm_num) (by rw [k_je.2.1, k_je.2.2]; norm_num)

/-! ## Naloga 1: zaporedni krog RLC -/
/-- pomozno -/
theorem n1_L : 62.8318 ≤ 2 * π * 50 * 0.20 ∧ 2 * π * 50 * 0.20 ≤ 62.832 := by constructor <;> linarith [w50.1, w50.2]
/-- pomozno -/
theorem n1_C : 31.8309 ≤ 1 / (2 * π * 50 * 10 ^ (-4 : ℤ)) ∧ 1 / (2 * π * 50 * 10 ^ (-4 : ℤ)) ≤ 31.8311 := by
  have k := mdl (by norm_num) (by norm_num) (mto (1 : ℝ)) (mmn (by norm_num) (by norm_num) w50 (mto ((10 : ℝ) ^ (-4 : ℤ))))
  exact ⟨le_trans (by norm_num) k.1, k.2.trans (by norm_num)⟩
/-- pomozno -/
theorem n1_X : 31.0007 ≤ 2 * π * 50 * 0.20 - 1 / (2 * π * 50 * 10 ^ (-4 : ℤ)) ∧ 2 * π * 50 * 0.20 - 1 / (2 * π * 50 * 10 ^ (-4 : ℤ)) ≤ 31.0011 := by
  constructor <;> linarith [n1_L.1, n1_L.2, n1_C.1, n1_C.2]
/-- pomozno -/
theorem n1_Z : 50.606 ≤ √(40 ^ 2 + (2 * π * 50 * 0.20 - 1 / (2 * π * 50 * 10 ^ (-4 : ℤ))) ^ 2) ∧
    √(40 ^ 2 + (2 * π * 50 * 0.20 - 1 / (2 * π * 50 * 10 ^ (-4 : ℤ))) ^ 2) ≤ 50.608 := by
  have x := n1_X
  generalize 2 * π * 50 * 0.20 - 1 / (2 * π * 50 * 10 ^ (-4 : ℤ)) = X at x
  rw [sq X]; exact mkr _ _ (mpl (mto _) (mmn (by norm_num) (by norm_num) x x)) (by norm_num) (by norm_num) (by norm_num)
/-- Vrednosti toka in moči vezja iz Kirchhoffovega zakona.
pomozno -/
theorem n1_vse {U Ik UR UL UC : ℂ} (hU : ‖U‖ = 230) (h : Zap 40 0.20 (10 ^ (-4 : ℤ)) (2 * π * 50) U Ik UR UL UC) :
    (4.5447 ≤ ‖Ik‖ ∧ ‖Ik‖ ≤ 4.545) ∧ Ik ≠ 0 ∧ ‖Ik‖ = 230 / √(40 ^ 2 + (2 * π * 50 * 0.20 - 1 / (2 * π * 50 * 10 ^ (-4 : ℤ))) ^ 2) ∧
      ‖UR‖ = 40 * ‖Ik‖ ∧ ‖UL‖ = 2 * π * 50 * 0.20 * ‖Ik‖ ∧ ‖UC‖ = 1 / (2 * π * 50 * 10 ^ (-4 : ℤ)) * ‖Ik‖ := by
  have p := Real.pi_pos
  have z := zap_z (by norm_num) (by positivity) h
  have b := (breme (by norm_num) z.1).1
  rw [hU] at b
  have i : 4.5447 ≤ ‖Ik‖ ∧ ‖Ik‖ ≤ 4.545 := by
    rw [b]
    have := mdl (by norm_num) (by norm_num) (mto (230 : ℝ)) n1_Z
    exact ⟨le_trans (by norm_num) this.1, this.2.trans (by norm_num)⟩
  refine ⟨i, norm_pos_iff.1 (by linarith [i.1]), b, by rw [h.upor, norm_mul, Complex.norm_real]; norm_num, ?_, ?_⟩
  · rw [z.2.1, norm_mul, norm_mul, Complex.norm_I, one_mul, Complex.norm_real, Real.norm_of_nonneg (by positivity)]
  · rw [z.2.2, norm_mul, norm_mul, norm_neg, Complex.norm_I, one_mul, Complex.norm_real, Real.norm_of_nonneg (by positivity)]
/-- pomozno -/
theorem n1_je : ∃ U Ik UR UL UC : ℂ, ‖U‖ = 230 ∧ Zap 40 0.20 (10 ^ (-4 : ℤ)) (2 * π * 50) U Ik UR UL UC := by
  have p := Real.pi_pos
  have z := zap_je (R := 40) (L := 0.20) (C := 10 ^ (-4 : ℤ)) (ω := 2 * π * 50) (by norm_num) (by positivity)
    (230 / (((40 : ℝ) : ℂ) + Complex.I * ((2 * π * 50 * 0.20 - 1 / (2 * π * 50 * 10 ^ (-4 : ℤ)) : ℝ) : ℂ)))
  exact ⟨_, _, _, _, _, by rw [mul_div_cancel₀ _ (z_ne (by norm_num))]; simp, z⟩
/-- Korak 1: ω, X_L in X_C.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#n1-reaktanci
besedilo: »$\omega = 2\pi \cdot 50\,\mathrm{Hz} \approx 314{,}16\,\mathrm{s^{-1}}$; $X_L = 314{,}16 \cdot 0{,}20\,\Omega \approx 62{,}83\,\Omega$; $X_C = \dfrac{1}{314{,}16 \cdot 100 \cdot 10^{-6}}\,\Omega \approx 31{,}83\,\Omega$.« -/
theorem n1_reaktanci : |2 * π * 50 - 314.16| < 0.005 ∧ |2 * π * 50 * 0.20 - 62.83| < 0.005 ∧ |1 / (2 * π * 50 * (100 * 10 ^ (-6 : ℤ))) - 31.83| < 0.005 := by
  rw [show (100 : ℝ) * 10 ^ (-6 : ℤ) = 10 ^ (-4 : ℤ) by norm_num]
  exact ⟨bl w50 (by norm_num) (by norm_num), bl n1_L (by norm_num) (by norm_num), bl n1_C (by norm_num) (by norm_num)⟩
/-- Korak 2: X > 0, tok zaostaja (φ > 0).
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#n1-induktivno
besedilo: »$X = X_L - X_C \approx 31{,}00\,\Omega > 0$, zato je vezje induktivno in tok zaostaja.« -/
theorem n1_induktivno {U Ik UR UL UC : ℂ} (hU : ‖U‖ = 230) (h : Zap 40 0.20 (10 ^ (-4 : ℤ)) (2 * π * 50) U Ik UR UL UC) :
    |2 * π * 50 * 0.20 - 1 / (2 * π * 50 * 10 ^ (-4 : ℤ)) - 31.00| < 0.005 ∧ 0 < 2 * π * 50 * 0.20 - 1 / (2 * π * 50 * 10 ^ (-4 : ℤ)) ∧ 0 < fi U Ik := by
  have x := n1_X
  have q : 0 < 2 * π * 50 * 0.20 - 1 / (2 * π * 50 * 10 ^ (-4 : ℤ)) := by linarith [x.1]
  exact ⟨bl x (by norm_num) (by norm_num), q, (fi_predznak (by norm_num) (n1_vse hU h).2.1 (zap_z (by norm_num) (by have := Real.pi_pos; positivity) h).1).1.2 q⟩
example : ∃ U Ik : ℂ, 0 < fi U Ik := by
  obtain ⟨U, Ik, _, _, _, a, b⟩ := n1_je
  exact ⟨U, Ik, (n1_induktivno a b).2.2⟩
/-- Korak 3: impedanca in tok.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#n1-tok
besedilo: »$Z = \sqrt{40^2 + 31{,}00^2}\,\Omega \approx 50{,}61\,\Omega$; $I = \dfrac{230}{50{,}61}\,\mathrm{A} \approx 4{,}545\,\mathrm{A}$.« -/
theorem n1_tok {U Ik UR UL UC : ℂ} (hU : ‖U‖ = 230) (h : Zap 40 0.20 (10 ^ (-4 : ℤ)) (2 * π * 50) U Ik UR UL UC) :
    |‖U‖ / ‖Ik‖ - 50.61| < 0.005 ∧ |√(40 ^ 2 + 31.00 ^ 2) - 50.61| < 0.005 ∧ |‖Ik‖ - 4.545| < 0.0005 ∧ |230 / 50.61 - (4.545 : ℝ)| < 0.0005 := by
  have k := n1_vse hU h
  have z := n1_Z
  refine ⟨?_, bl (mkr 50.606 50.607 (mto _) (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num), bl k.1 (by norm_num) (by norm_num), by norm_num [abs_lt]⟩
  rw [hU, k.2.2.1, div_div_cancel₀ (by norm_num)]; exact bl z (by norm_num) (by norm_num)
example : ∃ Ik : ℂ, |‖Ik‖ - 4.545| < 0.0005 := by
  obtain ⟨U, Ik, _, _, _, a, b⟩ := n1_je
  exact ⟨Ik, (n1_tok a b).2.2.1⟩
/-- Korak 4: faktor moči in fazni kot.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#n1-kot
besedilo: »$\cos\varphi = \dfrac{40}{50{,}61} \approx 0{,}790$, $\varphi \approx 37{,}8^\circ$.« -/
theorem n1_kot {U Ik UR UL UC : ℂ} (hU : ‖U‖ = 230) (h : Zap 40 0.20 (10 ^ (-4 : ℤ)) (2 * π * 50) U Ik UR UL UC) :
    |cos (fi U Ik) - 0.790| < 0.0005 ∧ |40 / 50.61 - (0.790 : ℝ)| < 0.0005 ∧ |fi U Ik * 180 / π - 37.8| < 0.05 := by
  have p := Real.pi_pos
  have b := (breme (by norm_num) (zap_z (by norm_num) (by positivity) h).1).2.2.2 (n1_vse hU h).2.1
  refine ⟨by rw [b.1]; exact bl (mdl (by norm_num) (by norm_num) (mto (40 : ℝ)) n1_Z) (by norm_num) (by norm_num), by norm_num [abs_lt], ?_⟩
  rw [b.2.2]
  have x := n1_X
  generalize 2 * π * 50 * 0.20 - 1 / (2 * π * 50 * 10 ^ (-4 : ℤ)) = X at x
  have := stm (x := X / 40) (a := 0.1267) (b := 0.1268) (d := 7.2) (e := 0.05) (by norm_num) (by norm_num) (by linarith [x.1]) (by
    rw [show (1 - X / 40) / (1 + X / 40) = (40 - X) / (40 + X) by field_simp, le_div_iff₀ (by linarith [x.1]), div_le_iff₀ (by linarith [x.1])]
    constructor <;> linarith [x.1, x.2]) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  norm_num at this ⊢; exact this
example : ∃ U Ik : ℂ, |fi U Ik * 180 / π - 37.8| < 0.05 := by
  obtain ⟨U, Ik, _, _, _, a, b⟩ := n1_je
  exact ⟨U, Ik, (n1_kot a b).2.2⟩
/-- Korak 5: moči vezja in preverba.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#n1-moci
besedilo: »$P = I^2 R = 4{,}545^2 \cdot 40\,\mathrm{W} \approx 826\,\mathrm{W}$; $Q = I^2 X = 4{,}545^2 \cdot 31{,}00\,\mathrm{var} \approx 640\,\mathrm{var}$; $S = 230 \cdot 4{,}545\,\mathrm{VA} \approx 1045\,\mathrm{VA}$. Preverimo: $\sqrt{826^2 + 640^2} \approx 1045$.« -/
theorem n1_moci {U Ik UR UL UC : ℂ} (hU : ‖U‖ = 230) (h : Zap 40 0.20 (10 ^ (-4 : ℤ)) (2 * π * 50) U Ik UR UL UC) : Pm U Ik = ‖Ik‖ ^ 2 * 40 ∧ |Pm U Ik - 826| < 0.5 ∧
    |Qm U Ik - 640| < 0.5 ∧ |‖U‖ * ‖Ik‖ - 1045| < 0.5 ∧ |√(826 ^ 2 + 640 ^ 2) - 1045| < 0.5 := by
  have b := breme (by norm_num) (zap_z (by norm_num) (by have := Real.pi_pos; positivity) h).1
  have i := (n1_vse hU h).1
  have i2 := mmn (by norm_num) (by norm_num) i i
  rw [← sq ‖Ik‖] at i2
  refine ⟨b.2.1, ?_, ?_, ?_, bl (mkr 1044.9 1045 (mto _) (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num)⟩
  · rw [b.2.1]; exact bl (mmn (by norm_num) (by norm_num) i2 (mto (40 : ℝ))) (by norm_num) (by norm_num)
  · rw [b.2.2.1]; exact bl (mmn (by norm_num) (by norm_num) i2 n1_X) (by norm_num) (by norm_num)
  · rw [hU]; exact bl (mmn (by norm_num) (by norm_num) (mto (230 : ℝ)) i) (by norm_num) (by norm_num)
example : ∃ U Ik : ℂ, |Pm U Ik - 826| < 0.5 := by
  obtain ⟨U, Ik, _, _, _, a, b⟩ := n1_je
  exact ⟨U, Ik, (n1_moci a b).2.1⟩
/-- Korak 6: napetosti na elementih.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#n1-napetosti
besedilo: »$U_R = IR \approx 181{,}8\,\mathrm{V}$, $U_L = IX_L \approx 285{,}6\,\mathrm{V}$, $U_C = IX_C \approx 144{,}7\,\mathrm{V}$.« -/
theorem n1_napetosti {U Ik UR UL UC : ℂ} (hU : ‖U‖ = 230) (h : Zap 40 0.20 (10 ^ (-4 : ℤ)) (2 * π * 50) U Ik UR UL UC) :
    |‖UR‖ - 181.8| < 0.05 ∧ |‖UL‖ - 285.6| < 0.05 ∧ |‖UC‖ - 144.7| < 0.05 := by
  have k := n1_vse hU h
  rw [k.2.2.2.1, k.2.2.2.2.1, k.2.2.2.2.2]
  exact ⟨bl (mmn (by norm_num) (by norm_num) (mto (40 : ℝ)) k.1) (by norm_num) (by norm_num), bl (mmn (by norm_num) (by norm_num) n1_L k.1) (by norm_num) (by norm_num),
    bl (mmn (by norm_num) (by norm_num) n1_C k.1) (by norm_num) (by norm_num)⟩
example : ∃ UL : ℂ, |‖UL‖ - 285.6| < 0.05 := by
  obtain ⟨_, _, _, UL, _, a, b⟩ := n1_je
  exact ⟨UL, (n1_napetosti a b).2.1⟩
/-- Korak 7: U_L > U, ker se kazalca U_L in U_C odštevata; vsota velikosti ni napetost vira.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#n1-odstevanje
besedilo: »$U_L > U$, ker se $U_L$ in $U_C$ kot kazalca odštevata: $\sqrt{181{,}8^2 + (285{,}6 - 144{,}7)^2} \approx 230\,\mathrm{V}$. Efektivnih napetosti na zaporednih elementih ne seštevamo kot števil.« -/
theorem n1_odstevanje {U Ik UR UL UC : ℂ} (hU : ‖U‖ = 230) (h : Zap 40 0.20 (10 ^ (-4 : ℤ)) (2 * π * 50) U Ik UR UL UC) :
    ‖U‖ < ‖UL‖ ∧ ‖UL + UC‖ = ‖UL‖ - ‖UC‖ ∧ ‖U‖ = √(‖UR‖ ^ 2 + (‖UL‖ - ‖UC‖) ^ 2) ∧ |√(181.8 ^ 2 + (285.6 - 144.7) ^ 2) - 230| < 0.5 ∧ ‖U‖ ≠ ‖UR‖ + ‖UL‖ + ‖UC‖ := by
  have p := Real.pi_pos
  have k := n1_vse hU h
  have n := n1_napetosti hU h
  have z := zap_z (by norm_num) (by positivity) h
  have x : 0 < 2 * π * 50 * 0.20 - 1 / (2 * π * 50 * 10 ^ (-4 : ℤ)) := by linarith [n1_X.1]
  have a := abs_lt.1 n.1
  have b := abs_lt.1 n.2.1
  have c := abs_lt.1 n.2.2
  refine ⟨by rw [hU]; linarith [b.1], ?_, ?_, bl (mkr 229.9 230.1 (mto _) (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num), by rw [hU]; intro e; linarith [a.1, b.1, c.1]⟩
  · have e : UL + UC = Complex.I * ((2 * π * 50 * 0.20 - 1 / (2 * π * 50 * 10 ^ (-4 : ℤ)) : ℝ) : ℂ) * Ik := by rw [z.2.1, z.2.2]; push_cast; ring
    rw [k.2.2.2.2.1, k.2.2.2.2.2, e, norm_mul, norm_mul, Complex.norm_I, one_mul, Complex.norm_real, Real.norm_of_nonneg x.le]; ring
  · rw [k.2.2.2.1, k.2.2.2.2.1, k.2.2.2.2.2, ← sub_mul, mul_pow, mul_pow, ← add_mul, Real.sqrt_mul (by positivity), Real.sqrt_sq (norm_nonneg _), k.2.2.1, hU]
    have : 0 < √(40 ^ 2 + (2 * π * 50 * 0.20 - 1 / (2 * π * 50 * 10 ^ (-4 : ℤ))) ^ 2) := by linarith [n1_Z.1]
    rw [mul_div_cancel₀ _ this.ne']
example : ∃ U UL : ℂ, ‖U‖ < ‖UL‖ := by
  obtain ⟨U, _, _, UL, _, a, b⟩ := n1_je
  exact ⟨U, UL, (n1_odstevanje a b).1⟩
/-- pomozno -/
theorem n1_LC : 0.004472 ≤ √(0.20 * 10 ^ (-4 : ℤ)) ∧ √(0.20 * 10 ^ (-4 : ℤ)) ≤ 0.0044722 := mkr _ _ (mto _) (by norm_num) (by norm_num) (by norm_num)
/-- Korak 8: tok je pri isti napetosti največji natanko pri 1/√(LC), kjer je Z = R; f₀ ≈ 35,6 Hz.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#n1-resonanca
besedilo: »Tok je največji pri resonanci, ko je $Z = R$: $f_0 = \dfrac{1}{2\pi\sqrt{LC}} = \dfrac{1}{2\pi\sqrt{0{,}20 \cdot 10^{-4}}}\,\mathrm{Hz} \approx 35{,}6\,\mathrm{Hz}$.« -/
theorem n1_resonanca : (∀ w, 0 < w → w ≠ 1 / √(0.20 * 10 ^ (-4 : ℤ)) → 230 / √(40 ^ 2 + (w * 0.20 - 1 / (w * 10 ^ (-4 : ℤ))) ^ 2) < 230 / 40) ∧
    √(40 ^ 2 + (1 / √(0.20 * 10 ^ (-4 : ℤ)) * 0.20 - 1 / (1 / √(0.20 * 10 ^ (-4 : ℤ)) * 10 ^ (-4 : ℤ))) ^ 2) = 40 ∧
      |1 / (2 * π * √(0.20 * 10 ^ (-4 : ℤ))) - 35.6| < 0.05 := by
  have q : (0 : ℝ) < 1 / √(0.20 * 10 ^ (-4 : ℤ)) := by positivity
  refine ⟨fun w hw hn => ?_, ?_, ?_⟩
  · have j : w * 0.20 - 1 / (w * 10 ^ (-4 : ℤ)) ≠ 0 := fun e => hn ((res_iff (by norm_num) (by norm_num) hw).1 e)
    exact div_lt_div_of_pos_left (by norm_num) (by norm_num) (Real.lt_sqrt_of_sq_lt (by have := sq_pos_of_ne_zero j; linarith))
  · rw [(res_iff (by norm_num) (by norm_num) q).2 rfl, show (40 : ℝ) ^ 2 + 0 ^ 2 = 40 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  · exact bl (mdl (by norm_num) (by norm_num) (mto (1 : ℝ)) (mmn (by norm_num) (by norm_num) (mmn (by norm_num) (by norm_num) (mto (2 : ℝ)) mpi) n1_LC)) (by norm_num) (by norm_num)
example := n1_resonanca.1 1 one_pos (by have := n1_LC; intro h; rw [eq_div_iff (by linarith [this.1])] at h; linarith [this.2])
/-- Korak 9: pri resonanci tok 5,75 A, moč in napetosti I₀√(L/C) (1322,5 W je v lekciji zaokroženo na 1323).
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#n1-pri-resonanci
besedilo: »Tedaj $I_0 = \dfrac{230}{40}\,\mathrm{A} = 5{,}75\,\mathrm{A}$, $P = 230 \cdot 5{,}75\,\mathrm{W} \approx 1323\,\mathrm{W}$; pri resonanci je $X_L = X_C = \omega_0 L = \sqrt{L/C}$, zato je na tuljavi in kondenzatorju po $I_0\sqrt{L/C} \approx 5{,}75 \cdot 44{,}7\,\mathrm{V} \approx 257\,\mathrm{V}$.« -/
theorem n1_pri_resonanci {ω : ℝ} {U Ik UR UL UC : ℂ} (hU : ‖U‖ = 230) (hω : ω = 1 / √(0.20 * 10 ^ (-4 : ℤ))) (h : Zap 40 0.20 (10 ^ (-4 : ℤ)) ω U Ik UR UL UC) :
    ‖Ik‖ = 5.75 ∧ |Pm U Ik - 1323| ≤ 0.5 ∧ ω * 0.20 = 1 / (ω * 10 ^ (-4 : ℤ)) ∧ ω * 0.20 = √(0.20 / 10 ^ (-4 : ℤ)) ∧ ‖UL‖ = ‖Ik‖ * √(0.20 / 10 ^ (-4 : ℤ)) ∧ ‖UC‖ = ‖UL‖ ∧
      |‖UL‖ - 257| < 0.5 ∧ |5.75 * 44.7 - (257 : ℝ)| < 0.5 := by
  have w : 0 < ω := by rw [hω]; positivity
  have z := zap_z (by norm_num) w h
  have x := (res_iff (by norm_num) (by norm_num) w).2 hω
  have e := sub_eq_zero.1 x
  have b := breme (by norm_num) z.1
  have i : ‖Ik‖ = 5.75 := by
    rw [b.1, x, hU, show (40 : ℝ) ^ 2 + 0 ^ 2 = 40 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]; norm_num
  have s : ω * 0.20 = √(0.20 / 10 ^ (-4 : ℤ)) := by
    rw [eq_comm, Real.sqrt_eq_iff_mul_self_eq (by norm_num) (by positivity)]
    nth_rw 2 [e]; field_simp
  have l : ‖UL‖ = ω * 0.20 * ‖Ik‖ := by rw [z.2.1, norm_mul, norm_mul, Complex.norm_I, one_mul, Complex.norm_real, Real.norm_of_nonneg (by positivity)]
  have c : ‖UC‖ = 1 / (ω * 10 ^ (-4 : ℤ)) * ‖Ik‖ := by
    rw [z.2.2, norm_mul, norm_mul, norm_neg, Complex.norm_I, one_mul, Complex.norm_real, Real.norm_of_nonneg (by positivity)]
  refine ⟨i, by rw [b.2.1, i]; norm_num [abs_le], e, s, by rw [l, s, mul_comm], by rw [c, ← e, l], ?_, by norm_num [abs_lt]⟩
  rw [l, s, i]
  exact bl (mmn (by norm_num) (by norm_num) (mkr 44.72 44.73 (mto _) (by norm_num) (by norm_num) (by norm_num)) (mto (5.75 : ℝ))) (by norm_num) (by norm_num)
example : ∃ UL : ℂ, |‖UL‖ - 257| < 0.5 := by
  have w : (0 : ℝ) < 1 / √(0.20 * 10 ^ (-4 : ℤ)) := by positivity
  have x := (res_iff (by norm_num) (by norm_num) w).2 rfl
  exact ⟨_, (n1_pri_resonanci (by rw [x, norm_mul, norm_ab, show (40 : ℝ) ^ 2 + 0 ^ 2 = 40 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]; norm_num) rfl
    (zap_je (by norm_num) w 5.75)).2.2.2.2.2.2.1⟩

/-! ## Naloga 2 in kazalčna slika -/
/-- Korak 1: produkt sinusnih potekov.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#n2-produkt
besedilo: »$p = ui = 2UI\sin\omega t\,\sin(\omega t - \varphi)$.« -/
theorem n2_produkt (U Ik ω φ t : ℝ) : √2 * U * sin (ω * t) * (√2 * Ik * sin (ω * t - φ)) = 2 * U * Ik * sin (ω * t) * sin (ω * t - φ) := by
  linear_combination (U * Ik * sin (ω * t) * sin (ω * t - φ)) * Real.mul_self_sqrt (by norm_num : (0 : ℝ) ≤ 2)
/-- Korak 2: identiteta in razstavljena trenutna moč.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#n2-razstavitev
besedilo: »Z $\sin a\sin b = \tfrac12[\cos(a - b) - \cos(a + b)]$ pri $a = \omega t$, $b = \omega t - \varphi$: $p = UI\cos\varphi - UI\cos(2\omega t - \varphi)$.« -/
theorem n2_razstavitev (U Ik ω φ t : ℝ) : (∀ a b, sin a * sin b = 1 / 2 * (cos (a - b) - cos (a + b))) ∧
    √2 * U * sin (ω * t) * (√2 * Ik * sin (ω * t - φ)) = U * Ik * cos φ - U * Ik * cos (2 * ω * t - φ) :=
  ⟨fun a b => by rw [Real.cos_sub, Real.cos_add]; ring, p_razstavi _ _ _ _ _⟩
/-- Korak 3: T = 2π/ω sta dve periodi nihajočega člena, njegov integral je nič; povprečje je UI cos φ.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#n2-povprecje
besedilo: »Povprečje čez periodo $T = 2\pi/\omega$: prvi člen je stalen, integral $\cos(2\omega t - \varphi)$ čez $T$ obsega dve celi periodi in je nič. Zato $P = \dfrac1T\displaystyle\int_0^T p\,\mathrm{d}t = UI\cos\varphi$.« -/
theorem n2_povprecje {ω T : ℝ} (U Ik φ : ℝ) (hω : 0 < ω) (hT : T = 2 * π / ω) : (∀ t, cos (2 * ω * (t + T / 2) - φ) = cos (2 * ω * t - φ)) ∧
    ∫ t in (0 : ℝ)..T, cos (2 * ω * t - φ) = 0 ∧ 1 / T * (∫ t in (0 : ℝ)..T, √2 * U * sin (ω * t) * (√2 * Ik * sin (ω * t - φ))) = U * Ik * cos φ := by
  subst hT
  refine ⟨fun t => ?_, int_cos hω, delovna_moc U Ik φ hω⟩
  rw [show 2 * ω * (t + 2 * π / ω / 2) - φ = 2 * ω * t - φ + 2 * π by field_simp; ring, Real.cos_add_two_pi]
example := n2_povprecje 1 1 1 one_pos rfl
/-- Korak 4: idealna tuljava (φ = 90°): povprečje nič, p(t) po četrtini periode spremeni predznak, torej je pozitivna in negativna enako dolgo.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#n2-tuljava
besedilo: »Idealna tuljava: $\varphi = 90^\circ$, zato $P = 0$; $p(t) = -UI\cos(2\omega t - 90^\circ)$ je polovico časa pozitivna, polovico negativna: energijo sprejme in vrne. Delovne moči ne troši.« -/
theorem n2_tuljava {ω : ℝ} (U Ik : ℝ) (hω : 0 < ω) : U * Ik * cos (π / 2) = 0 ∧
    (∀ t, √2 * U * sin (ω * t) * (√2 * Ik * sin (ω * t - π / 2)) = -(U * Ik * cos (2 * ω * t - π / 2))) ∧
      ∀ t, √2 * U * sin (ω * (t + 2 * π / ω / 4)) * (√2 * Ik * sin (ω * (t + 2 * π / ω / 4) - π / 2)) = -(√2 * U * sin (ω * t) * (√2 * Ik * sin (ω * t - π / 2))) := by
  have a : ∀ t, √2 * U * sin (ω * t) * (√2 * Ik * sin (ω * t - π / 2)) = -(U * Ik * cos (2 * ω * t - π / 2)) := fun t => by
    rw [p_razstavi, Real.cos_pi_div_two]; ring
  refine ⟨by rw [Real.cos_pi_div_two, mul_zero], a, fun t => ?_⟩
  rw [a, a, show 2 * ω * (t + 2 * π / ω / 4) - π / 2 = 2 * ω * t - π / 2 + π by field_simp; ring, Real.cos_add_pi]; ring
example := n2_tuljava 1 1 one_pos
/-- Korak 5: pri zaporednih R in L je P = I²R.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#n2-rl
besedilo: »Zaporedna $R$, $L$: $U = IZ$ in $\cos\varphi = R/Z$, zato $P = IZ \cdot I \cdot \dfrac{R}{Z} = I^2 R$.« -/
theorem n2_rl {R X Z : ℝ} {U Ik : ℂ} (hR : 0 < R) (hI : Ik ≠ 0) (hZ : Z = √(R ^ 2 + X ^ 2)) (h : U = ((R : ℂ) + Complex.I * (X : ℂ)) * Ik) :
    ‖U‖ = ‖Ik‖ * Z ∧ cos (fi U Ik) = R / Z ∧ Pm U Ik = ‖Ik‖ * Z * ‖Ik‖ * (R / Z) ∧ Pm U Ik = ‖Ik‖ ^ 2 * R := by
  have u : ‖U‖ = ‖Ik‖ * Z := by rw [h, norm_mul, norm_ab, hZ, mul_comm]
  have c := (ohmov_zakon hR hI hZ h).2
  exact ⟨u, c, by rw [Pm, u, c], (breme hR h).2.1⟩
example := n2_rl (R := 1) (X := 1) (Ik := 1) one_pos one_ne_zero rfl rfl
/-- Odgovor Naloge 2: povprečje moči, tuljava brez delovne moči, v vezju RL je vsa delovna moč na upornosti (moč U_R·I).
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#n2-odgovor
besedilo: »Odgovor: $P = UI\cos\varphi$ je časovno povprečje $p(t)$; idealna tuljava ne troši delovne moči, v vezju $RL$ se vsa delovna moč sprosti na upornosti, $P = I^2 R$.« -/
theorem n2_odgovor {ω R X : ℝ} {U Ik UR UL : ℂ} (hω : 0 < ω) (hR : 0 < R) (hX : 0 < X) (hI : Ik ≠ 0) (h1 : UR = (R : ℂ) * Ik) (h2 : UL = Complex.I * (X : ℂ) * Ik)
    (h : U = UR + UL) : pov (2 * π / ω) (fun t => √2 * ‖U‖ * sin (ω * t) * (√2 * ‖Ik‖ * sin (ω * t - fi U Ik))) = ‖U‖ * ‖Ik‖ * cos (fi U Ik) ∧ Pm UL Ik = 0 ∧
      Pm U Ik = Pm UR Ik ∧ Pm U Ik = ‖Ik‖ ^ 2 * R := by
  have b := (breme hR (show U = ((R : ℂ) + Complex.I * (X : ℂ)) * Ik by rw [h, h1, h2]; ring)).2.1
  have c := (breme (X := 0) hR (show UR = ((R : ℂ) + Complex.I * ((0 : ℝ) : ℂ)) * Ik by rw [h1]; simp)).2.1
  exact ⟨delovna_moc _ _ _ hω, (cista_tuljava hX hI h2).1, b.trans c.symm, b⟩
example := n2_odgovor (Ik := 1) one_pos one_pos one_pos one_ne_zero rfl rfl rfl
/-- Slika: kazalec napetosti na uporniku ima smer toka.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#slika-upornik
besedilo: »Napetost na uporniku $U_R = IR$ leži na isti vodoravnici, ker je v fazi s tokom.« -/
theorem slika_upornik {R : ℝ} {UR Ik : ℂ} (hR : 0 < R) (hI : Ik ≠ 0) (h : UR = (R : ℂ) * Ik) : ‖UR‖ = ‖Ik‖ * R ∧ fi UR Ik = 0 := by
  refine ⟨by rw [h, norm_mul, Complex.norm_real, Real.norm_of_nonneg hR.le, mul_comm], ?_⟩
  rw [fi, h, mul_div_cancel_right₀ _ hI, Complex.arg_ofReal_of_nonneg hR.le]
example := slika_upornik (Ik := 1) one_pos one_ne_zero rfl
/-- Slika: kazalec napetosti na tuljavi je zasukan za +90° glede na tok.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#slika-tuljava
besedilo: »Napetost na tuljavi $U_L = I X_L$ kaže navpično navzgor, ker ji tok sledi z zamikom $90^\circ$.« -/
theorem slika_tuljava {X : ℝ} {UL Ik : ℂ} (hX : 0 < X) (hI : Ik ≠ 0) (h : UL = Complex.I * (X : ℂ) * Ik) : ‖UL‖ = ‖Ik‖ * X ∧ fi UL Ik = π / 2 := by
  have k := tul_fi hX hI h
  exact ⟨by rw [k.2]; field_simp, k.1⟩
example := slika_tuljava (Ik := 1) one_pos one_ne_zero rfl
/-- Slika: kazalec napetosti na kondenzatorju je zasukan za −90°.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#slika-kondenzator
besedilo: »Napetost na kondenzatorju $U_C = I X_C$ bi kazala navpično navzdol.« -/
theorem slika_kondenzator {X : ℝ} {UC Ik : ℂ} (hX : 0 < X) (hI : Ik ≠ 0) (h : UC = -Complex.I * (X : ℂ) * Ik) : ‖UC‖ = ‖Ik‖ * X ∧ fi UC Ik = -(π / 2) := by
  constructor
  · rw [h, norm_mul, norm_mul, norm_neg, Complex.norm_I, one_mul, Complex.norm_real, Real.norm_of_nonneg hX.le, mul_comm]
  · rw [fi, h, mul_div_cancel_right₀ _ hI, mul_comm, Complex.arg_real_mul _ hX, Complex.arg_neg_I]
example := slika_kondenzator (Ik := 1) one_pos one_ne_zero rfl

/-! ## Bolj natančno: kompleksni zapis -/
/-- Kazalec U·e^(j0) pripada √2·U sin ωt; j² = −1; odvod časovnega poteka je potek kazalca jω·U.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#kompleksni-kazalec
besedilo: »Napetost $u(t) = \sqrt{2}\,U\sin(\omega t)$ zapišemo kot $\underline{U} = U\,e^{j0}$, kjer je $j^2 = -1$. Iz $u_L = L\,\dfrac{\mathrm{d}i}{\mathrm{d}t}$ sledi, da odvod sinusa pomeni množenje kazalca z $j\omega$« -/
theorem kompleksni_kazalec (U ω t : ℝ) (K : ℂ) : val ω (U * Complex.exp (Complex.I * 0)) t = √2 * U * sin (ω * t) ∧ Complex.I ^ 2 = -1 ∧
    HasDerivAt (val ω K) (val ω (Complex.I * ω * K) t) t := by
  refine ⟨?_, Complex.I_sq, val_odv ω K t⟩
  rw [mul_zero, Complex.exp_zero, mul_one, val_eq]; simp; ring
/-- Zakoni elementov v času (u = Ri, u = Li', i = Cu') so v kazalcih natanko U = RI, U = jωL·I, U = I/(jωC) = −(j/(ωC))·I.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#impedance-elementov
besedilo: »$$\underline{Z}_R = R, \quad \underline{Z}_L = j\omega L, \quad \underline{Z}_C = \frac{1}{j\omega C} = -\frac{j}{\omega C}$$« -/
theorem impedance_elementov {R L C ω : ℝ} {U Ik : ℂ} (hL : 0 < L) (hC : 0 < C) (hω : 0 < ω) :
    ((∀ t, val ω U t = R * val ω Ik t) ↔ U = R * Ik) ∧ ((∀ t, HasDerivAt (val ω Ik) (val ω U t / L) t) ↔ U = Complex.I * ω * L * Ik) ∧
      ((∀ t, HasDerivAt (val ω U) (val ω Ik t / C) t) ↔ U = 1 / (Complex.I * ω * C) * Ik) ∧ 1 / (Complex.I * ω * C) = -(Complex.I / (ω * C)) := by
  obtain ⟨hl, hc, hw⟩ : (L : ℂ) ≠ 0 ∧ (C : ℂ) ≠ 0 ∧ (ω : ℂ) ≠ 0 := by exact_mod_cast And.intro hL.ne' (And.intro hC.ne' hω.ne')
  have odv : ∀ {k : ℝ} (_ : 0 < k) (A B : ℂ), (∀ t, HasDerivAt (val ω A) (val ω B t / k) t) ↔ B = k * (Complex.I * ω * A) := fun {k} hk A B => by
    constructor
    · intro h
      refine val_inj hω.ne' fun t => ?_
      have := (h t).unique (val_odv ω A t)
      rw [val_k, ← this]; field_simp
    · intro h t
      rw [h, val_k, mul_div_cancel_left₀ _ hk.ne']; exact val_odv ω A t
  refine ⟨⟨fun h => val_inj hω.ne' fun t => by rw [h, val_k], fun h t => by rw [h, val_k]⟩, ?_, ?_, ?_⟩
  · rw [odv hL, show (L : ℂ) * (Complex.I * ω * Ik) = Complex.I * ω * L * Ik by ring]
  · rw [odv hC, one_div_mul_eq_div, eq_div_iff (mul_ne_zero (mul_ne_zero Complex.I_ne_zero hw) hc)]
    constructor <;> intro h
    · rw [h]; ring
    · rw [← h]; ring
  · rw [one_div, mul_assoc, mul_inv, Complex.inv_I]; field_simp
example := impedance_elementov (R := 1) (L := 1) (C := 1) (ω := 1) (U := 1) (Ik := 1) one_pos one_pos one_pos
/-- Zaporedne impedance se seštejejo, |Z| = √(R² + X²), arg Z = φ; pri vzporedni vezavi se seštejejo obratne vrednosti (Z₁, Z₂ ≠ 0).
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#sestevanje-impedanc
besedilo: »Zaporedne impedance seštevamo kot kompleksna števila: $\underline{Z} = R + j(X_L - X_C)$. Absolutna vrednost je $Z = \sqrt{R^2 + X^2}$, argument pa $\varphi$. Vzporedne vezave računamo kot upornike: $\dfrac{1}{\underline{Z}} = \dfrac{1}{\underline{Z}_1} + \dfrac{1}{\underline{Z}_2}$.« -/
theorem sestevanje {R XL XC : ℝ} {U Ik UR UL UC I₁ I₂ Is Z₁ Z₂ Zn : ℂ} (hI : Ik ≠ 0) (h1 : UR = (R : ℂ) * Ik) (h2 : UL = Complex.I * XL * Ik)
    (h3 : UC = -Complex.I * XC * Ik) (h : U = UR + UL + UC) (z1 : Z₁ ≠ 0) (z2 : Z₂ ≠ 0) (hU : U ≠ 0) (p1 : U = Z₁ * I₁) (p2 : U = Z₂ * I₂) (ps : Is = I₁ + I₂) (pn : U = Zn * Is) :
    U / Ik = (R : ℂ) + Complex.I * ((XL - XC : ℝ) : ℂ) ∧ ‖(R : ℂ) + Complex.I * ((XL - XC : ℝ) : ℂ)‖ = √(R ^ 2 + (XL - XC) ^ 2) ∧
      Complex.arg ((R : ℂ) + Complex.I * ((XL - XC : ℝ) : ℂ)) = fi U Ik ∧ 1 / Zn = 1 / Z₁ + 1 / Z₂ := by
  have e : U / Ik = (R : ℂ) + Complex.I * ((XL - XC : ℝ) : ℂ) := by rw [h, h1, h2, h3]; push_cast; field_simp; ring
  refine ⟨e, norm_ab _ _, by rw [← e, fi], ?_⟩
  have n : Zn ≠ 0 := fun k => hU (by rw [pn, k, zero_mul])
  have i1 : I₁ = U / Z₁ := by rw [p1]; field_simp
  have i2 : I₂ = U / Z₂ := by rw [p2]; field_simp
  have is : Is = U / Zn := by rw [pn]; field_simp
  rw [i1, i2, is] at ps
  exact mul_left_cancel₀ hU (by rw [mul_add, mul_one_div, mul_one_div, mul_one_div]; exact ps)
example := sestevanje (R := 1) (XL := 1) (XC := 1) (U := 1) (Ik := 1) (I₁ := 1) (I₂ := 1) (Is := 2) (Z₁ := 1) (Z₂ := 1) (Zn := 1 / 2) one_ne_zero rfl rfl rfl (by simp)
  one_ne_zero one_ne_zero one_ne_zero (by simp) (by simp) (by norm_num) (by norm_num)
/-- Kompleksna moč S = U·I*: realni del P, imaginarni Q, norma UI.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#kompleksna-moc
besedilo: »$\underline{S} = \underline{U}\,\underline{I}^{*} = P + jQ$: realni del je delovna moč $UI\cos\varphi$, imaginarni jalova $UI\sin\varphi$, absolutna vrednost navidezna moč $S$.« -/
theorem kompleksna_moc (U Ik : ℂ) : U * (starRingEnd ℂ) Ik = ((‖U‖ * ‖Ik‖ * cos (fi U Ik) : ℝ) : ℂ) + Complex.I * ((‖U‖ * ‖Ik‖ * sin (fi U Ik) : ℝ) : ℂ) ∧
    ‖U * (starRingEnd ℂ) Ik‖ = ‖U‖ * ‖Ik‖ := ⟨kompl U Ik, (obrazci_moci U Ik).2.2⟩

/-! ## Preveri se -/
/-- Kviz: UI je pri tuljavi navidezna moč, delovna je nič.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#kviz-navidezna
besedilo: »Pri $\varphi = 90^\circ$ je $P = UI\cos\varphi = 0$« -/
theorem kviz_navidezna {U Ik : ℂ} (h : fi U Ik = π / 2) : Pm U Ik = 0 ∧ Qm U Ik = ‖U‖ * ‖Ik‖ := by
  rw [Pm, Qm, h, Real.cos_pi_div_two, Real.sin_pi_div_two]; simp
example := kviz_navidezna (tul_fi (X := 1) (Ik := 1) one_pos one_ne_zero rfl).1
/-- Kviz: pri isti napetosti tok tuljave s frekvenco pada, tok kondenzatorja raste.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#kviz-frekvenca
besedilo: »$X_L = \omega L$ s frekvenco raste, zato tok pada. Narašča tok skozi kondenzator.« -/
theorem kviz_frekvenca {L C a b : ℝ} {U I₁ I₂ J₁ J₂ : ℂ} (hL : 0 < L) (hC : 0 < C) (ha : 0 < a) (hab : a < b) (hU : U ≠ 0) (h1 : U = Complex.I * ((a * L : ℝ) : ℂ) * I₁)
    (h2 : U = Complex.I * ((b * L : ℝ) : ℂ) * I₂) (h3 : J₁ = Complex.I * ((a * C : ℝ) : ℂ) * U) (h4 : J₂ = Complex.I * ((b * C : ℝ) : ℂ) * U) :
    a * L < b * L ∧ ‖I₂‖ < ‖I₁‖ ∧ ‖J₁‖ < ‖J₂‖ := by
  have hb := ha.trans hab
  have i : ∀ {x : ℝ} {i : ℂ}, 0 < x → U = Complex.I * ((x * L : ℝ) : ℂ) * i → ‖i‖ = ‖U‖ / (x * L) := fun {x i} hx h =>
    (tul_fi (by positivity) (fun e => hU (by rw [h, e, mul_zero])) h).2
  have j : ∀ {x : ℝ}, 0 < x → ‖Complex.I * ((x * C : ℝ) : ℂ) * U‖ = x * C * ‖U‖ := fun {x} hx => by
    rw [norm_mul, norm_mul, Complex.norm_I, one_mul, Complex.norm_real, Real.norm_of_nonneg (by positivity)]
  have l := mul_lt_mul_of_pos_right hab hL
  have u := norm_pos_iff.2 hU
  refine ⟨l, by rw [i ha h1, i hb h2]; exact div_lt_div_of_pos_left u (by positivity) l, ?_⟩
  rw [h3, h4, j ha, j hb]; exact mul_lt_mul_of_pos_right (mul_lt_mul_of_pos_right hab hC) u
example := kviz_frekvenca (L := 1) (C := 1) (a := 1) (b := 2) (U := 1) one_pos one_pos one_pos one_lt_two one_ne_zero (tul_je (by simp) 1) (tul_je (by simp) 1) rfl rfl
/-- Kviz: tok tuljave zaostaja za 90°, cos φ = 0, P = 0; moč menja predznak.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#kviz-tuljava
besedilo: »Tok zaostaja za $90^\circ$, zato je $\cos\varphi = 0$ in $P = 0$. Tuljava energijo v enem delu periode sprejme, v drugem vrne.« -/
theorem kviz_tuljava {X : ℝ} {U Ik : ℂ} (hX : 0 < X) (hI : Ik ≠ 0) (h : U = Complex.I * (X : ℂ) * Ik) : fi U Ik = π / 2 ∧ cos (fi U Ik) = 0 ∧ Pm U Ik = 0 ∧
    ∀ ω t : ℝ, 0 < ω → √2 * ‖U‖ * sin (ω * (t + 2 * π / ω / 4)) * (√2 * ‖Ik‖ * sin (ω * (t + 2 * π / ω / 4) - fi U Ik)) =
      -(√2 * ‖U‖ * sin (ω * t) * (√2 * ‖Ik‖ * sin (ω * t - fi U Ik))) := by
  have k := cista_tuljava hX hI h
  exact ⟨k.2.1, by rw [k.2.1, k.2.2], k.1, fun ω t hω => by rw [k.2.1]; exact (n2_tuljava ‖U‖ ‖Ik‖ hω).2.2 t⟩
example := kviz_tuljava (X := 1) (Ik := 1) one_pos one_ne_zero rfl
example := (kviz_tuljava (X := 1) (Ik := 1) one_pos one_ne_zero rfl).2.2.2 1 0 one_pos
/-- pomozno -/
theorem s50 : √(40 ^ 2 + 30 ^ 2) = (50 : ℝ) := by rw [show (40 : ℝ) ^ 2 + 30 ^ 2 = 50 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
/-- Kviz: tok skozi zaporedni upornik 40 Ω in tuljavo 30 Ω; 3,29 A (vsota) in 5,75 A (brez tuljave) nista prava.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#kviz-tok
besedilo: »$Z = \sqrt{40^2 + 30^2}\,\Omega = 50\,\Omega$, $I = \dfrac{230\,\mathrm{V}}{50\,\Omega} = 4{,}6\,\mathrm{A}$.« -/
theorem kviz_tok {U Ik : ℂ} (hU : ‖U‖ = 230) (h : U = (((40 : ℝ) : ℂ) + Complex.I * ((30 : ℝ) : ℂ)) * Ik) :
    √(40 ^ 2 + 30 ^ 2) = (50 : ℝ) ∧ ‖Ik‖ = 230 / 50 ∧ ‖Ik‖ = 4.6 ∧ ‖Ik‖ ≠ 230 / (40 + 30) ∧ ‖Ik‖ ≠ 230 / 40 := by
  have b := (breme (by norm_num) h).1
  rw [hU, s50] at b
  rw [b]; exact ⟨s50, rfl, by norm_num, by norm_num, by norm_num⟩
example := kviz_tok (U := 230) (by simp) (br_je (by norm_num) 30 230)
/-- Kviz: P in Q sta kateti trikotnika moči; S − P = 276 ni jalova moč.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#kviz-kateti
besedilo: »$P$ in $Q$ sta pravokotni stranici trikotnika moči, zato ju ne odštevamo. $Q = \sqrt{1380^2 - 1104^2}\,\mathrm{var} = 828\,\mathrm{var}$.« -/
theorem kviz_kateti {U Ik : ℂ} (hU : ‖U‖ = 230) (hI : ‖Ik‖ = 6) (hc : cos (fi U Ik) = 0.8) (hs : 0 ≤ sin (fi U Ik)) : Pm U Ik = 1104 ∧
    Qm U Ik = √(1380 ^ 2 - 1104 ^ 2) ∧ √(1380 ^ 2 - 1104 ^ 2) = (828 : ℝ) ∧ Qm U Ik ≠ 1380 - 1104 := by
  have s : √(1380 ^ 2 - 1104 ^ 2) = (828 : ℝ) := by rw [show (1380 : ℝ) ^ 2 - 1104 ^ 2 = 828 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  have q : Qm U Ik = 828 := by
    rw [Qm, hU, hI, cos_v hs hc, show (1 : ℝ) - 0.8 ^ 2 = 0.6 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]; norm_num
  exact ⟨by rw [Pm, hU, hI, hc]; norm_num, by rw [q, s], s, by rw [q]; norm_num⟩
/-- pomozno -/
theorem kk_je : ∃ U Ik : ℂ, ‖U‖ = 230 ∧ ‖Ik‖ = 6 ∧ cos (fi U Ik) = 0.8 ∧ 0 ≤ sin (fi U Ik) := by
  have s : √((92 / 3) ^ 2 + 23 ^ 2) = (115 / 3 : ℝ) := by rw [show ((92 : ℝ) / 3) ^ 2 + 23 ^ 2 = (115 / 3) ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  have b := (breme (R := 92 / 3) (X := 23) (Ik := 6) (by norm_num) rfl).2.2.2 (by norm_num)
  rw [s] at b
  exact ⟨(((92 / 3 : ℝ) : ℂ) + Complex.I * ((23 : ℝ) : ℂ)) * 6, 6, by rw [norm_mul, norm_ab, s]; norm_num, by norm_num, by rw [b.1]; norm_num, by rw [b.2.1]; norm_num⟩
example : ∃ U Ik : ℂ, Pm U Ik = 1104 := by
  obtain ⟨U, Ik, a, b, c, d⟩ := kk_je
  exact ⟨U, Ik, (kviz_kateti a b c d).1⟩
/-- Kviz: tok določa navidezna moč S = P/cos φ.
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#kviz-stroja
besedilo: »Tok določa navidezna moč $S = P/\cos\varphi$.« -/
theorem kviz_stroja {U Ik : ℂ} (hU : U ≠ 0) (hc : cos (fi U Ik) ≠ 0) : ‖U‖ * ‖Ik‖ = Pm U Ik / cos (fi U Ik) ∧ ‖Ik‖ = ‖U‖ * ‖Ik‖ / ‖U‖ := by
  have n := norm_ne_zero_iff.2 hU
  exact ⟨by rw [Pm]; field_simp, by field_simp⟩
example := kviz_stroja (U := 1) (Ik := 1) one_ne_zero (by simp [fi])
/-- Kviz: stroja s P = 1 kW pri 230 V in cos φ = 1 oziroma 0,5: tok I = P/(U cos φ), drugi dvakrat večji (8,7 A namesto 4,3 A).
trditev: UNI-ULFKKT-ELEKTROVAR/izmenicni-tokovi#kviz-dvakrat
besedilo: »$I = \dfrac{P}{U\cos\varphi}$. Pri $\cos\varphi = 0{,}5$ je tok dvakrat večji« -/
theorem kviz_dvakrat {U I₁ I₂ : ℂ} (hU : ‖U‖ = 230) (h1 : Pm U I₁ = 1000) (h2 : Pm U I₂ = 1000) (c1 : cos (fi U I₁) = 1) (c2 : cos (fi U I₂) = 0.5) :
    ‖I₂‖ = 1000 / (230 * 0.5) ∧ ‖I₂‖ = 2 * ‖I₁‖ ∧ |‖I₂‖ - 8.7| < 0.05 ∧ |‖I₁‖ - 4.3| < 0.05 := by
  rw [Pm, hU, c1] at h1
  rw [Pm, hU, c2] at h2
  have a : ‖I₁‖ = 1000 / 230 := by linarith
  have b : ‖I₂‖ = 1000 / (230 * 0.5) := by linarith
  rw [a, b]; norm_num [abs_lt]
/-- Tok k danim vrednostim: z X = R·√3 je cos φ = 0,5.
pomozno -/
theorem kd_je : ∃ U I₁ I₂ : ℂ, ‖U‖ = 230 ∧ Pm U I₁ = 1000 ∧ Pm U I₂ = 1000 ∧ cos (fi U I₁) = 1 ∧ cos (fi U I₂) = 0.5 := by
  have g : ∀ {R X c : ℝ}, 0 < R → 0 < c → √(R ^ 2 + X ^ 2) = R / c → 230 ^ 2 * c ^ 2 = 1000 * R →
      Pm 230 (230 / ((R : ℂ) + Complex.I * (X : ℂ))) = 1000 ∧ cos (fi 230 (230 / ((R : ℂ) + Complex.I * (X : ℂ)))) = c := fun {R X c} hR hc hz hp => by
    have b := breme hR (br_je hR X 230)
    have k := b.2.2.2 (div_ne_zero (by norm_num) (z_ne hR))
    have n : ‖(230 : ℂ)‖ = 230 := by simp
    refine ⟨?_, by rw [k.1, hz]; field_simp⟩
    rw [b.2.1, b.1, hz, n]; field_simp; linarith
  have a := g (R := 52.9) (X := 0) (c := 1) (by norm_num) one_pos (by rw [show (52.9 : ℝ) ^ 2 + 0 ^ 2 = 52.9 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]; norm_num) (by norm_num)
  have b := g (R := 13.225) (X := 13.225 * √3) (c := 0.5) (by norm_num) (by norm_num) (by
    rw [mul_pow, Real.sq_sqrt (by norm_num), show (13.225 : ℝ) ^ 2 + 13.225 ^ 2 * 3 = 26.45 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]; norm_num) (by norm_num)
  exact ⟨230, _, _, by simp, a.1, b.1, a.2, b.2⟩
example : ∃ I₁ I₂ : ℂ, ‖I₂‖ = 2 * ‖I₁‖ := by
  obtain ⟨U, I₁, I₂, a, b, c, d, e⟩ := kd_je
  exact ⟨I₁, I₂, (kviz_dvakrat a b c d e).2.1⟩

end Evklid.Lekcije.UNI_ULFKKT_ELEKTROVAR.IzmenicniTokovi
