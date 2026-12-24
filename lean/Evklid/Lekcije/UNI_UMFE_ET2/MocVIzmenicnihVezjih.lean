/-
vir: content/lessons/UNI-UMFE-ET2/moc-v-izmenicnih-vezjih.md
sha256: 449301c12ebe84480359abf148b93d690b62630212e20e51e45c45c7af845ed2
Model: veličine so realna števila v osnovnih enotah SI, enote so izpuščene; µF, kW, kWh so faktorji potenc 10, stopinje so φ·180/π. Napetosti in tokovi
so sinusni z isto krožno frekvenco (ustaljeno stanje), v času funkcije ℝ → ℝ, `pov` je povprečje čez periodo; kazalci so kompleksna števila z
normo, enako efektivni vrednosti, j = `Complex.I`. Predpostavke so Ohmov zakon v kazalcih (U = Z·I, kondenzator I = jωC·U) in Kirchhoffova zakona; moči, izrek
o ohranitvi, kompenzacija in prilagoditev so izpeljani. `fi` = φ = arg(U/I), `Pm`, `Qm` sta UI cos φ in UI sin φ. V izreku o ohranitvi je vezje
usmerjen graf s končno vozlišči in vejami, napetost veje je razlika potencialov (Kirchhoffov napetostni zakon). Popačeni tok je končna vsota
harmonikov. »≈« je dokazan z mejo pol enote zadnjega zapisanega mesta; kjer lekcija naprej računa z zaokroženo vrednostjo, je izid dokazan iz natančne.
Ni v Leanu: zgodba o ceni jalove energije in plačilih; fizikalni opis energije v poljih; da zakoni veljajo za resnične elemente in da je napetost omrežja
sinusna; definicije enot; risba trikotnika moči in kazalcev; slaba stran polne kompenzacije (cena kondenzatorja, prekompenzacija); uporaba v stroki
(regulator baterij, tablica transformatorja, antene, usmerniki, filtri); izkoristek elektrarn; neskončna Fourierova vrsta; izpitna vprašanja; besedila
nalog (podatki so v izrekih).
-/
module

public import Mathlib

public section

set_option linter.unusedSimpArgs false

namespace Evklid.Lekcije.UNI_UMFE_ET2.MocVIzmenicnihVezjih

open Real

/-- Povprečje funkcije čez periodo T. -/
noncomputable def pov (T : ℝ) (f : ℝ → ℝ) : ℝ := 1 / T * ∫ t in (0 : ℝ)..T, f t
/-- Trenutna moč pri u = √2·U cos ωt in i = √2·I cos(ωt − φ). -/
noncomputable def ptr (U Ik ω φ t : ℝ) : ℝ := √2 * U * cos (ω * t) * (√2 * Ik * cos (ω * t - φ))
/-- Moč na bremenu R + jX pri viru z napetostjo Ug in notranjo impedanco Rg + jXg. -/
noncomputable def Pbr (Ug Rg Xg R X : ℝ) : ℝ := Ug ^ 2 * R / ((Rg + R) ^ 2 + (Xg + X) ^ 2)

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

/-- Kosinus s celim večkratnikom krožne frekvence ima čez periodo integral nič.
pomozno -/
theorem int_c {ω : ℝ} (hω : 0 < ω) {m : ℤ} (hm : m ≠ 0) (b : ℝ) : ∫ t in (0 : ℝ)..2 * π / ω, cos (m * ω * t + b) = 0 := by
  have h : (m : ℝ) * ω ≠ 0 := mul_ne_zero (by exact_mod_cast hm) hω.ne'
  rw [intervalIntegral.integral_comp_mul_add (fun x => cos x) h, integral_cos, show (m : ℝ) * ω * (2 * π / ω) + b = b + m * (2 * π) by field_simp; ring,
    Real.sin_add_int_mul_two_pi]; simp
/-- pomozno -/
theorem pov_const {ω : ℝ} (hω : 0 < ω) (A : ℝ) : pov (2 * π / ω) (fun _ => A) = A := by
  have p := Real.pi_pos
  unfold pov; rw [intervalIntegral.integral_const, smul_eq_mul]; field_simp; ring
/-- pomozno -/
theorem pov_add {T : ℝ} {f g : ℝ → ℝ} (hf : Continuous f) (hg : Continuous g) : pov T (fun t => f t + g t) = pov T f + pov T g := by
  unfold pov; rw [intervalIntegral.integral_add (hf.intervalIntegrable _ _) (hg.intervalIntegrable _ _), mul_add]
/-- pomozno -/
theorem pov_mul {T : ℝ} (c : ℝ) (f : ℝ → ℝ) : pov T (fun t => c * f t) = c * pov T f := by
  unfold pov; rw [intervalIntegral.integral_const_mul]; ring
/-- pomozno -/
theorem pov_c {ω : ℝ} (hω : 0 < ω) {m : ℤ} (hm : m ≠ 0) (b : ℝ) : pov (2 * π / ω) (fun t => cos (m * ω * t + b)) = 0 := by
  unfold pov; rw [int_c hω hm, mul_zero]
/-- Breme z reaktanco X zaporedno z upornostjo R: obstoj toka pri dani napetosti.
pomozno -/
theorem br_je {R : ℝ} (hR : 0 < R) (X : ℝ) (U : ℂ) : U = ((R : ℂ) + Complex.I * (X : ℂ)) * (U / ((R : ℂ) + Complex.I * (X : ℂ))) :=
  (mul_div_cancel₀ _ (z_ne hR)).symm
/-- pomozno -/
theorem w50 : 314.159 ≤ 2 * π * 50 ∧ 2 * π * 50 ≤ 314.16 := by constructor <;> linarith [mpi.1, mpi.2]
/-- pomozno -/
theorem kor {a : ℝ} (b : ℝ) (hb : 0 ≤ b) (h : a = b ^ 2) : √a = b := by rw [h, Real.sqrt_sq hb]

/-! ## Moč pri enosmernem toku in trenutna moč -/
/-- Enosmerni vir: moč na bremenu je največja natanko pri R_L = R_g.
trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#enosmerni-vir
besedilo: »pri danem viru je največja, ko je $R_\mathrm{L} = R_g$« -/
theorem enosmerni_vir {Ug Rg R : ℝ} (hU : 0 < Ug) (hg : 0 < Rg) (hR : 0 < R) : (Ug / (Rg + R)) ^ 2 * R ≤ (Ug / (Rg + Rg)) ^ 2 * Rg ∧
    ((Ug / (Rg + R)) ^ 2 * R = (Ug / (Rg + Rg)) ^ 2 * Rg ↔ R = Rg) := by
  have e : (Ug / (Rg + Rg)) ^ 2 * Rg - (Ug / (Rg + R)) ^ 2 * R = Ug ^ 2 * (Rg - R) ^ 2 / (4 * Rg * (Rg + R) ^ 2) := by field_simp; ring
  constructor
  · have : 0 ≤ Ug ^ 2 * (Rg - R) ^ 2 / (4 * Rg * (Rg + R) ^ 2) := by positivity
    linarith
  · constructor
    · intro h
      rw [h, sub_self, eq_comm, div_eq_zero_iff] at e
      rcases e with e | e
      · have := pow_eq_zero_iff (two_ne_zero) |>.1 ((mul_eq_zero.1 e).resolve_left (by positivity)); linarith
      · exact absurd e (by positivity)
    · intro h; rw [h]
example := enosmerni_vir (R := 2) one_pos one_pos two_pos

/-- trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#zveza-kosinusov
besedilo: »$2\cos\alpha\cos\beta = \cos(\alpha - \beta) + \cos(\alpha + \beta)$« -/
theorem zveza_kosinusov (a b : ℝ) : 2 * cos a * cos b = cos (a - b) + cos (a + b) := by rw [Real.cos_sub, Real.cos_add]; ring

/-- Trenutna moč: stalni del in del z dvojno frekvenco.
trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#trenutna-moc
besedilo: »$$p = UI\cos\varphi + UI\cos(2\omega t - \varphi)$$« -/
theorem trenutna_moc (U Ik ω φ t : ℝ) : ptr U Ik ω φ t = U * Ik * cos φ + U * Ik * cos (2 * ω * t - φ) := by
  have k := zveza_kosinusov (ω * t) (ω * t - φ)
  rw [show ω * t - (ω * t - φ) = φ by ring, show ω * t + (ω * t - φ) = 2 * ω * t - φ by ring] at k
  rw [ptr]; linear_combination (U * Ik * cos (ω * t) * cos (ω * t - φ)) * Real.mul_self_sqrt (by norm_num : (0 : ℝ) ≤ 2) + U * Ik * k

/-- trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#kosinus-razlike
besedilo: »s $\cos(2\omega t - \varphi) = \cos 2\omega t\cos\varphi + \sin 2\omega t\sin\varphi$« -/
theorem kosinus_razlike (ω t φ : ℝ) : cos (2 * ω * t - φ) = cos (2 * ω * t) * cos φ + sin (2 * ω * t) * sin φ := Real.cos_sub _ _

/-- Razstavljena trenutna moč.
trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#razstavljena-moc
besedilo: »$$p = UI\cos\varphi\,(1 + \cos 2\omega t) + UI\sin\varphi\,\sin 2\omega t$$« -/
theorem razstavljena_moc (U Ik ω φ t : ℝ) : ptr U Ik ω φ t = U * Ik * cos φ * (1 + cos (2 * ω * t)) + U * Ik * sin φ * sin (2 * ω * t) := by
  rw [trenutna_moc, kosinus_razlike]; ring

/-- pomozno -/
theorem pov_sin2 {ω : ℝ} (hω : 0 < ω) : pov (2 * π / ω) (fun t => sin (2 * ω * t)) = 0 := by
  have := pov_c hω (m := 2) (by norm_num) (-(π / 2))
  simp only [← sub_eq_add_neg, Real.cos_sub_pi_div_two] at this
  exact_mod_cast this
/-- Prvi del ni nikoli negativen (cos φ ≥ 0), drugi ima povprečje nič in dvojno frekvenco.
trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#dela-moci
besedilo: »Prvi del nikoli ni negativen: to je energija, ki teče samo k bremenu. Drugi del ima povprečje nič« -/
theorem dela_moci {U Ik ω φ : ℝ} (hU : 0 ≤ U) (hI : 0 ≤ Ik) (hω : 0 < ω) (hc : 0 ≤ cos φ) : (∀ t, 0 ≤ U * Ik * cos φ * (1 + cos (2 * ω * t))) ∧
    pov (2 * π / ω) (fun t => U * Ik * sin φ * sin (2 * ω * t)) = 0 :=
  ⟨fun t => mul_nonneg (by positivity) (by linarith [Real.neg_one_le_cos (2 * ω * t)]), by rw [pov_mul, pov_sin2 hω, mul_zero]⟩
example := dela_moci (φ := 0) zero_le_one zero_le_one one_pos (by simp)

/-! ## Tri moči -/
/-- Povprečje trenutne moči v periodi je UI cos φ.
trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#delovna-moc
besedilo: »**delovna moč** $P = UI\cos\varphi$, povprečje $p(t)$ v periodi, enota vat ($\mathrm{W}$);« -/
theorem delovna_moc {ω : ℝ} (U Ik φ : ℝ) (hω : 0 < ω) : pov (2 * π / ω) (ptr U Ik ω φ) = U * Ik * cos φ := by
  have e : ptr U Ik ω φ = fun t => U * Ik * cos φ + U * Ik * cos ((2 : ℤ) * ω * t + -φ) := by
    funext t; rw [trenutna_moc]; push_cast; rfl
  rw [e, pov_add continuous_const (by fun_prop), pov_const hω, pov_mul, pov_c hω (by norm_num)]; ring
example := delovna_moc 230 4.6 1 one_pos

/-- Q je amplituda nihajočega dela; pri bremenu R + jX (R > 0) je Q > 0 natanko pri X > 0 in Q < 0 natanko pri X < 0.
trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#jalova-moc
besedilo: »**jalova moč** $Q = UI\sin\varphi$, amplituda nihajočega dela, enota var ($\mathrm{var}$); induktivno breme ima $Q > 0$, kapacitivno $Q < 0$;« -/
theorem jalova_moc {R X ω : ℝ} {U Ik : ℂ} (hR : 0 < R) (hI : Ik ≠ 0) (hω : 0 < ω) (h : U = ((R : ℂ) + Complex.I * (X : ℂ)) * Ik) :
    (∀ t, ptr ‖U‖ ‖Ik‖ ω (fi U Ik) t = ‖U‖ * ‖Ik‖ * cos (fi U Ik) * (1 + cos (2 * ω * t)) + Qm U Ik * sin (2 * ω * t)) ∧ (∀ t, |Qm U Ik * sin (2 * ω * t)| ≤ |Qm U Ik|) ∧
      Qm U Ik * sin (2 * ω * (π / (4 * ω))) = Qm U Ik ∧ (0 < Qm U Ik ↔ 0 < X) ∧ (Qm U Ik < 0 ↔ X < 0) := by
  have q := (breme hR h).2.2.1
  have n : 0 < ‖Ik‖ ^ 2 := by have := norm_pos_iff.2 hI; positivity
  refine ⟨fun t => razstavljena_moc _ _ _ _ _, fun t => ?_, ?_, ?_, ?_⟩
  · rw [abs_mul]; exact mul_le_of_le_one_right (abs_nonneg _) (Real.abs_sin_le_one _)
  · rw [show 2 * ω * (π / (4 * ω)) = π / 2 by field_simp; ring, Real.sin_pi_div_two, mul_one]
  · rw [q]; exact mul_pos_iff_of_pos_left n
  · rw [q]; constructor
    · intro h; by_contra k; exact absurd h (not_lt.2 (mul_nonneg n.le (not_lt.1 k)))
    · exact mul_neg_of_pos_of_neg n
example := jalova_moc (X := 1) (Ik := 1) one_pos one_ne_zero one_pos rfl

/-- Navidezna moč S = UI je zgornja meja delovne moči in velikost kompleksne moči.
trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#navidezna-moc
besedilo: »**navidezna moč** $S = UI$, enota voltamper ($\mathrm{VA}$);« -/
theorem navidezna_moc (U Ik : ℂ) : ‖U * (starRingEnd ℂ) Ik‖ = ‖U‖ * ‖Ik‖ ∧ Pm U Ik ≤ ‖U‖ * ‖Ik‖ :=
  ⟨by rw [norm_mul, Complex.norm_conj], mul_le_of_le_one_right (by positivity) (Real.cos_le_one _)⟩

/-- trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#faktor-moci
besedilo: »**faktor moči** $\lambda = P/S = \cos\varphi$.« -/
theorem faktor_moci {U Ik : ℂ} (h : ‖U‖ * ‖Ik‖ ≠ 0) : Pm U Ik / (‖U‖ * ‖Ik‖) = cos (fi U Ik) := by rw [Pm, mul_div_cancel_left₀ _ h]
example := faktor_moci (U := 1) (Ik := 1) (by simp)

/-- Trikotnik moči.
trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#trikotnik-moci
besedilo: »Velja $S^2 = P^2 + Q^2$« -/
theorem trikotnik_moci {U Ik φ P Q S : ℝ} (hP : P = U * Ik * cos φ) (hQ : Q = U * Ik * sin φ) (hS : S = U * Ik) : S ^ 2 = P ^ 2 + Q ^ 2 := by
  rw [hP, hQ, hS]; linear_combination (-(U * Ik) ^ 2) * Real.sin_sq_add_cos_sq φ
example := trikotnik_moci (U := 230) (Ik := 2) (φ := 1) rfl rfl rfl

/-- Trenutna moč je kdaj negativna natanko tedaj, ko cos φ ni 1; pri uporu je vedno p ≥ 0, čista tuljava in kondenzator (φ = ±90°) imata negativno moč.
trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#negativna-moc
besedilo: »Pri tuljavi in kondenzatorju (in pri vsakem bremenu z $\varphi \neq 0$). Negativna moč pomeni, da element v tistem delu periode vrača energijo, shranjeno v magnetnem ali električnem polju, nazaj viru. Pri uporu je $p \ge 0$ vedno, ker se energija le spreminja v toploto.« -/
theorem negativna_moc {U Ik ω : ℝ} (hU : 0 < U) (hI : 0 < Ik) (hω : 0 < ω) : (∀ φ, (∃ t, ptr U Ik ω φ t < 0) ↔ cos φ ≠ 1) ∧ (∀ t, 0 ≤ ptr U Ik ω 0 t) ∧
    (∀ φ, -π < φ → φ ≤ π → (cos φ ≠ 1 ↔ φ ≠ 0)) ∧ (∃ t, ptr U Ik ω (π / 2) t < 0) ∧ ∃ t, ptr U Ik ω (-(π / 2)) t < 0 := by
  have p : 0 < U * Ik := by positivity
  have a : ∀ φ, (∃ t, ptr U Ik ω φ t < 0) ↔ cos φ ≠ 1 := fun φ => by
    constructor
    · rintro ⟨t, ht⟩ h
      rw [trenutna_moc, h] at ht
      nlinarith [Real.neg_one_le_cos (2 * ω * t - φ)]
    · intro h
      have c := lt_of_le_of_ne (Real.cos_le_one φ) h
      refine ⟨(π + φ) / (2 * ω), ?_⟩
      rw [trenutna_moc, show 2 * ω * ((π + φ) / (2 * ω)) - φ = π by field_simp; ring, Real.cos_pi]; nlinarith
  refine ⟨a, fun t => ?_, fun φ h1 h2 => ?_, (a _).2 (by simp), (a _).2 (by simp)⟩
  · by_contra h; exact ((a 0).1 ⟨t, not_le.1 h⟩) Real.cos_zero
  · rw [not_iff_not, Real.cos_eq_one_iff_of_lt_of_lt (by linarith) (by linarith [Real.pi_pos])]
example := negativna_moc one_pos one_pos one_pos

/-! ## Kompleksna moč in njena ohranitev -/
/-- Kompleksna moč S = U·I* = P + jQ.
trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#kompleksna-moc
besedilo: »$$\underline S = \underline U\,\underline I^{*} = P + \mathrm{j} Q$$« -/
theorem kompleksna_moc (U Ik : ℂ) : U * (starRingEnd ℂ) Ik = ((‖U‖ * ‖Ik‖ * cos (fi U Ik) : ℝ) : ℂ) + Complex.I * ((‖U‖ * ‖Ik‖ * sin (fi U Ik) : ℝ) : ℂ) := kompl U Ik

/-- Kot kompleksne moči je razlika kotov napetosti in toka; pri bremenu R + jX je S = I²·Z, P = I²R, Q = I²X.
trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#moc-bremena
besedilo: »Konjugacija poskrbi, da je kot $\underline S$ ravno razlika kotov napetosti in toka, torej $\varphi$. Za breme z impedanco $\underline Z = R + \mathrm{j} X$ in tokom $\underline I$ je $\underline S = I^2\underline Z$, torej $P = I^2 R$ in $Q = I^2 X$.« -/
theorem moc_bremena {a b R X u i : ℝ} {U Ik : ℂ} (hu : 0 < u) (hi : 0 < i) (hU : U = u * Complex.exp (Complex.I * a)) (hI : Ik = i * Complex.exp (Complex.I * b))
    (hR : 0 < R) (h : U = ((R : ℂ) + Complex.I * (X : ℂ)) * Ik) : U * (starRingEnd ℂ) Ik = ((u * i : ℝ) : ℂ) * Complex.exp (Complex.I * (a - b : ℝ)) ∧ cos (fi U Ik) = cos (a - b) ∧
      sin (fi U Ik) = sin (a - b) ∧ Complex.arg (U * (starRingEnd ℂ) Ik) = fi U Ik ∧ U * (starRingEnd ℂ) Ik = ((‖Ik‖ ^ 2 : ℝ) : ℂ) * ((R : ℂ) + Complex.I * (X : ℂ)) ∧
        Pm U Ik = ‖Ik‖ ^ 2 * R ∧ Qm U Ik = ‖Ik‖ ^ 2 * X := by
  have e : U * (starRingEnd ℂ) Ik = ((u * i : ℝ) : ℂ) * Complex.exp (Complex.I * (a - b : ℝ)) := by
    rw [hU, hI, map_mul, Complex.conj_ofReal, ← Complex.exp_conj, map_mul, Complex.conj_I, Complex.conj_ofReal,
      show Complex.I * ((a - b : ℝ) : ℂ) = Complex.I * a + -Complex.I * b by push_cast; ring, Complex.exp_add]; push_cast; ring
  have n : ‖U‖ = u ∧ ‖Ik‖ = i := by
    constructor
    · rw [hU, norm_mul, mul_comm Complex.I, Complex.norm_exp_ofReal_mul_I, mul_one, Complex.norm_real, Real.norm_of_nonneg hu.le]
    · rw [hI, norm_mul, mul_comm Complex.I, Complex.norm_exp_ofReal_mul_I, mul_one, Complex.norm_real, Real.norm_of_nonneg hi.le]
  have m : Ik ≠ 0 := norm_pos_iff.1 (by rw [n.2]; exact hi)
  have g : U * (starRingEnd ℂ) Ik = ((‖Ik‖ ^ 2 : ℝ) : ℂ) * (U / Ik) := by push_cast; rw [← Complex.mul_conj']; field_simp
  have k := (kompl U Ik).symm.trans e
  have l : Complex.exp (Complex.I * (a - b : ℝ)) = (cos (a - b) : ℂ) + Complex.I * (sin (a - b) : ℂ) := by
    rw [mul_comm, Complex.exp_mul_I, ← Complex.ofReal_cos, ← Complex.ofReal_sin, mul_comm Complex.I]
  rw [l, Pm, Qm, n.1, n.2] at k
  have r := congrArg Complex.re k
  have s := congrArg Complex.im k
  rw [re_ab, Complex.re_ofReal_mul, re_ab] at r
  rw [im_ab, Complex.im_ofReal_mul, im_ab] at s
  have q : u * i ≠ 0 := by positivity
  have w := breme hR h
  refine ⟨e, mul_left_cancel₀ q r, mul_left_cancel₀ q s, ?_, ?_, w.2.1, w.2.2.1⟩
  · rw [g, Complex.arg_real_mul _ (by have := norm_pos_iff.2 m; positivity), fi]
  · rw [g, h, mul_div_cancel_right₀ _ m]
example := moc_bremena (a := 0) (b := 0) (R := 1) (X := 0) (u := 1) (i := 1) (U := 1) (Ik := 1) one_pos one_pos (by simp) (by simp) one_pos (by simp)

/-- Tellegenov izrek: v vezju z vozlišči N in vejami E (od s e do t e) so napetosti vej razlike potencialov, tokovi zadoščajo zakonu za vozlišča.
trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#tellegen
besedilo: »Po Tellegenovem izreku je vsota $\underline U_k\,\underline I_k^{*}$ po vseh vejah enaka nič, če napetosti zadoščajo Kirchhoffovemu napetostnemu zakonu, tokovi (in s tem tudi konjugirani tokovi) pa tokovnemu.« -/
theorem tellegen {N E : Type} [Fintype N] [DecidableEq N] [Fintype E] (s t : E → N) (v : N → ℂ) (u i : E → ℂ) (hu : ∀ e, u e = v (s e) - v (t e))
    (hi : ∀ n, ∑ e with s e = n, i e = ∑ e with t e = n, i e) : ∑ e, u e * (starRingEnd ℂ) (i e) = 0 := by
  have a : ∀ r : E → N, ∑ e, v (r e) * (starRingEnd ℂ) (i e) = ∑ n, v n * (starRingEnd ℂ) (∑ e with r e = n, i e) := fun r => by
    simp_rw [map_sum, Finset.mul_sum, Finset.sum_filter]
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun e _ => by rw [Finset.sum_ite_eq]; simp
  simp only [hu, sub_mul, Finset.sum_sub_distrib]
  rw [a, a, sub_eq_zero]
  exact Finset.sum_congr rfl fun n _ => by rw [hi]
/-- Zanka z dvema vozliščema: vir in breme.
pomozno -/
theorem zanka2 : ∀ n : Fin 2, ∑ e with (![0, 1] : Fin 2 → Fin 2) e = n, (1 : ℂ) = ∑ e with (![1, 0] : Fin 2 → Fin 2) e = n, (1 : ℂ) := by
  intro n; fin_cases n <;> simp [Finset.sum_filter, Fin.sum_univ_two] <;> decide
example := tellegen (![0, 1]) (![1, 0]) (![1, 0]) _ (fun _ => 1) (fun _ => rfl) zanka2

/-- Boucherotov izrek: moči, ki jih oddajo viri (veje V, oddana moč je −U·I*), so v vsoti enake močem, ki jih prejmejo ostale veje; isto velja ločeno za P in Q.
trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#boucherot
besedilo: »V vezju s sinusnimi viri iste frekvence je vsota kompleksnih moči, ki jih oddajo viri, enaka vsoti kompleksnih moči, ki jih prejmejo vsi elementi. Ločeno se torej ohranjata delovna in jalova moč.« -/
theorem boucherot {N E : Type} [Fintype N] [DecidableEq N] [Fintype E] [DecidableEq E] (s t : E → N) (v : N → ℂ) (u i : E → ℂ) (V : Finset E)
    (hu : ∀ e, u e = v (s e) - v (t e)) (hi : ∀ n, ∑ e with s e = n, i e = ∑ e with t e = n, i e) :
    ∑ e ∈ V, -(u e * (starRingEnd ℂ) (i e)) = ∑ e ∈ Vᶜ, u e * (starRingEnd ℂ) (i e) ∧ ∑ e ∈ V, -Pm (u e) (i e) = ∑ e ∈ Vᶜ, Pm (u e) (i e) ∧
      ∑ e ∈ V, -Qm (u e) (i e) = ∑ e ∈ Vᶜ, Qm (u e) (i e) := by
  have k := tellegen s t v u i hu hi
  rw [← Finset.sum_add_sum_compl V] at k
  have a : ∑ e ∈ V, -(u e * (starRingEnd ℂ) (i e)) = ∑ e ∈ Vᶜ, u e * (starRingEnd ℂ) (i e) := by rw [Finset.sum_neg_distrib]; linear_combination -k
  refine ⟨a, ?_, ?_⟩
  · have r := congrArg Complex.re a
    simpa only [kompl, Complex.re_sum, Complex.neg_re, re_ab] using r
  · have r := congrArg Complex.im a
    simpa only [kompl, Complex.im_sum, Complex.neg_im, im_ab] using r
example := boucherot (![0, 1]) (![1, 0]) (![1, 0]) _ (fun _ => 1) {1} (fun _ => rfl) zanka2

/-- Vzporedni bremeni: P in Q se seštejeta, S v splošnem ne (je kvečjemu vsota).
trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#navidezne-se-ne-sestevajo
besedilo: »navidezne moči $S$ se v splošnem *ne* seštevajo. Seštevamo $P$ in $Q$, šele iz vsot izračunamo $S$.« -/
theorem navidezne {U I₁ I₂ : ℂ} : Pm U (I₁ + I₂) = Pm U I₁ + Pm U I₂ ∧ Qm U (I₁ + I₂) = Qm U I₁ + Qm U I₂ ∧
    ‖U‖ * ‖I₁ + I₂‖ = √((Pm U I₁ + Pm U I₂) ^ 2 + (Qm U I₁ + Qm U I₂) ^ 2) ∧ ‖U‖ * ‖I₁ + I₂‖ ≤ ‖U‖ * ‖I₁‖ + ‖U‖ * ‖I₂‖ ∧
      ∃ I₃ I₄ : ℂ, ‖(1 : ℂ)‖ * ‖I₃ + I₄‖ ≠ ‖(1 : ℂ)‖ * ‖I₃‖ + ‖(1 : ℂ)‖ * ‖I₄‖ := by
  have k := kompl U (I₁ + I₂)
  rw [map_add, mul_add, kompl U I₁, kompl U I₂] at k
  have r := congrArg Complex.re k
  have s := congrArg Complex.im k
  rw [Complex.add_re, re_ab, re_ab, re_ab] at r
  rw [Complex.add_im, im_ab, im_ab, im_ab] at s
  refine ⟨r.symm, s.symm, ?_, ?_, 1, -1, by norm_num⟩
  · rw [r, s, ← trik, Real.sqrt_sq (by positivity)]
  · rw [← mul_add]; exact mul_le_mul_of_nonneg_left (norm_add_le _ _) (norm_nonneg _)

/-! ## Kompenzacija -/
/-- Vzporedni kondenzator z I_C = jωC·U: P ostane, Q se zmanjša za ωCU².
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

/-- Tok pri isti delovni moči: I = P/(U cos φ), slabši faktor moči pomeni večji tok.
pomozno -/
theorem tok_P {U Ik : ℂ} (hU : U ≠ 0) (hc : 0 < cos (fi U Ik)) : ‖Ik‖ = Pm U Ik / (‖U‖ * cos (fi U Ik)) := by
  have := norm_ne_zero_iff.2 hU
  rw [Pm]; field_simp
/-- Slabši faktor moči: večji tok, izgube so P²R/(U² cos²φ); kondenzator Q_C = −ωCU², P ostane, Q se zmanjša.
trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#kompenzacija
besedilo: »**Kompenzacija.** Za isto delovno moč pri slabšem faktorju moči teče večji tok, $I = P/(U\cos\varphi)$. Izgube v vodih so sorazmerne z $I^2$, torej z $1/\cos^2\varphi$. Vzporedni kondenzator ima jalovo moč $Q_C = -\omega C U^2$. Napetost bremena se ne spremeni, zato tudi $P$ ne; skupna jalova moč pa se zmanjša. Za dvig faktorja moči s $\cos\varphi_1$ na $\cos\varphi_2$ potrebujemo kondenzator z jalovo močjo« -/
theorem kompenzacija {U I₁ I₂ : ℂ} {ω C Rv : ℝ} (hU : U ≠ 0) (hP : 0 < Pm U I₁) (h12 : Pm U I₂ = Pm U I₁) (hc : 0 < cos (fi U I₁)) (hcc : cos (fi U I₁) < cos (fi U I₂))
    (hω : 0 < ω) (hC : 0 < C) : ‖I₁‖ = Pm U I₁ / (‖U‖ * cos (fi U I₁)) ∧ ‖I₂‖ < ‖I₁‖ ∧ ‖I₁‖ ^ 2 * Rv = Pm U I₁ ^ 2 * Rv / ‖U‖ ^ 2 * (1 / cos (fi U I₁) ^ 2) ∧
      Qm U (Complex.I * ω * C * U) = -ω * C * ‖U‖ ^ 2 ∧ Pm U (I₁ + Complex.I * ω * C * U) = Pm U I₁ ∧ Qm U (I₁ + Complex.I * ω * C * U) = Qm U I₁ - ω * C * ‖U‖ ^ 2 ∧
        Qm U (I₁ + Complex.I * ω * C * U) < Qm U I₁ := by
  have n := norm_pos_iff.2 hU
  have k := kompen (U := U) (Ib := I₁) ω C
  have c := (kompen (U := U) (Ib := 0) ω C).2
  rw [zero_add, show Qm U 0 = 0 by simp [Qm], zero_sub] at c
  have a := tok_P hU hc
  refine ⟨a, ?_, ?_, by rw [c]; ring, k.1, k.2, by rw [k.2]; linarith [show 0 < ω * C * ‖U‖ ^ 2 by positivity]⟩
  · rw [a, tok_P hU (hc.trans hcc), h12]; exact div_lt_div_of_pos_left hP (by positivity) (mul_lt_mul_of_pos_left hcc n)
  · nth_rw 1 [a]; field_simp
/-- Breme R + jX pri toku 1.
pomozno -/
theorem b1 (X : ℝ) {R : ℝ} (hR : 0 < R) : Pm ((R : ℂ) + Complex.I * (X : ℂ)) 1 = R ∧ Qm ((R : ℂ) + Complex.I * (X : ℂ)) 1 = X ∧ cos (fi ((R : ℂ) + Complex.I * (X : ℂ)) 1) = R / √(R ^ 2 + X ^ 2) ∧
    tan (fi ((R : ℂ) + Complex.I * (X : ℂ)) 1) = X / R := by
  have b := breme hR (show (R : ℂ) + Complex.I * (X : ℂ) = ((R : ℂ) + Complex.I * (X : ℂ)) * 1 by rw [mul_one])
  have c := b.2.2.2 one_ne_zero
  exact ⟨by rw [b.2.1]; simp, by rw [b.2.2.1]; simp, c.1, by rw [c.2.2, Real.tan_arctan]⟩
/-- pomozno -/
theorem faz_je : ∃ U I₁ I₂ : ℂ, U ≠ 0 ∧ 0 < Pm U I₁ ∧ Pm U I₂ = Pm U I₁ ∧ 0 < cos (fi U I₁) ∧ cos (fi U I₁) < cos (fi U I₂) := by
  have b := b1 1 one_pos
  have k := kompen (U := ((1 : ℝ) : ℂ) + Complex.I * ((1 : ℝ) : ℂ)) (Ib := 1) 1 (1 / 2)
  have z := z_ne (X := 1) one_pos
  have n : ‖((1 : ℝ) : ℂ) + Complex.I * ((1 : ℝ) : ℂ)‖ ^ 2 = 2 := by rw [norm_ab, Real.sq_sqrt (by norm_num)]; norm_num
  rw [n, b.1, b.2.1] at k
  have t := trik (((1 : ℝ) : ℂ) + Complex.I * ((1 : ℝ) : ℂ)) (1 + Complex.I * (1 : ℝ) * (1 / 2 : ℝ) * (((1 : ℝ) : ℂ) + Complex.I * ((1 : ℝ) : ℂ)))
  have p := k.1
  rw [k.1, k.2] at t
  have w : √((1 : ℝ) ^ 2 + 1 ^ 2) = √2 := by norm_num
  have q : 1 < √(2 : ℝ) := Real.lt_sqrt_of_sq_lt (by norm_num)
  refine ⟨_, 1, _, z, by rw [b.1]; exact one_pos, k.1.trans b.1.symm, by rw [b.2.2.1]; positivity, ?_⟩
  have s : ‖((1 : ℝ) : ℂ) + Complex.I * ((1 : ℝ) : ℂ)‖ * ‖1 + Complex.I * (1 : ℝ) * (1 / 2 : ℝ) * (((1 : ℝ) : ℂ) + Complex.I * ((1 : ℝ) : ℂ))‖ = 1 := by
    rw [← Real.sqrt_sq (mul_nonneg (norm_nonneg _) (norm_nonneg _)), t]; norm_num
  rw [Pm, s, one_mul] at p
  rw [p, b.2.2.1, w, div_lt_one (by positivity)]; exact q
example : ∃ I₁ I₂ : ℂ, ‖I₂‖ < ‖I₁‖ := by
  obtain ⟨U, I₁, I₂, a, b, c, d, e⟩ := faz_je
  exact ⟨I₁, I₂, (kompenzacija (ω := 1) (C := 1) (Rv := 1) a b c d e one_pos one_pos).2.1⟩

/-- Skupna jalova moč po kompenzaciji je P·tan φ₂ natanko pri kondenzatorju z jalovo močjo P(tan φ₁ − tan φ₂).
trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#jalova-kondenzatorja
besedilo: »$$\lvert Q_C \rvert = P\,(\tan\varphi_1 - \tan\varphi_2)$$« -/
theorem jalova_kondenzatorja {U Ib : ℂ} {ω C : ℝ} (φ₂ : ℝ) (hω : 0 < ω) (hC : 0 < C) (hP : 0 < Pm U Ib) : |Qm U (Complex.I * ω * C * U)| = ω * C * ‖U‖ ^ 2 ∧
    (Qm U (Ib + Complex.I * ω * C * U) = Pm U Ib * tan φ₂ ↔ |Qm U (Complex.I * ω * C * U)| = Pm U Ib * (tan (fi U Ib) - tan φ₂)) := by
  have c := (kompen (U := U) (Ib := 0) ω C).2
  rw [zero_add, show Qm U 0 = 0 by simp [Qm], zero_sub] at c
  have t : Qm U Ib = Pm U Ib * tan (fi U Ib) := by
    have : cos (fi U Ib) ≠ 0 := fun h => by rw [Pm, h, mul_zero] at hP; exact lt_irrefl _ hP
    rw [Qm, Pm, Real.tan_eq_sin_div_cos]; field_simp
  have a : |Qm U (Complex.I * ω * C * U)| = ω * C * ‖U‖ ^ 2 := by rw [c, abs_neg, abs_of_nonneg (by positivity)]
  exact ⟨a, by rw [a, (kompen ω C).2, mul_sub, ← t]; constructor <;> intro h <;> linarith⟩
example := jalova_kondenzatorja (Ib := 1) 0 one_pos one_pos (by rw [(b1 1 one_pos).1]; exact one_pos)

/-! ## Največji prenos delovne moči -/
/-- Moč na bremenu iz Kirchhoffovega zakona Ug = (Zg + ZL)·I.
pomozno -/
theorem moc_br {Rg Xg R X : ℝ} {Ug Ik : ℂ} (hg : 0 < Rg) (hR : 0 < R) (h : Ug = (((Rg : ℂ) + Complex.I * Xg) + ((R : ℂ) + Complex.I * X)) * Ik) :
    ‖Ik‖ = ‖Ug‖ / √((Rg + R) ^ 2 + (Xg + X) ^ 2) ∧ Pm (((R : ℂ) + Complex.I * X) * Ik) Ik = ‖Ik‖ ^ 2 * R ∧ Pm (((R : ℂ) + Complex.I * X) * Ik) Ik = Pbr ‖Ug‖ Rg Xg R X := by
  have a := (breme (R := Rg + R) (X := Xg + X) (U := Ug) (Ik := Ik) (by positivity) (by rw [h]; push_cast; ring)).1
  have b := (breme (U := ((R : ℂ) + Complex.I * X) * Ik) hR rfl).2.1
  refine ⟨a, b, ?_⟩
  rw [b, a, div_pow, Real.sq_sqrt (by positivity), Pbr]; ring
/-- pomozno -/
theorem raz {Ug Rg Xg R X : ℝ} (hg : 0 < Rg) (hR : 0 < R) : Ug ^ 2 / (4 * Rg) - Pbr Ug Rg Xg R X = Ug ^ 2 * ((Rg - R) ^ 2 + (Xg + X) ^ 2) / (4 * Rg * ((Rg + R) ^ 2 + (Xg + X) ^ 2)) := by
  have : 0 < (Rg + R) ^ 2 + (Xg + X) ^ 2 := by positivity
  rw [Pbr]; field_simp; ring
/-- pomozno -/
theorem maks {Ug Rg Xg R X : ℝ} (hU : 0 < Ug) (hg : 0 < Rg) (hR : 0 < R) : Pbr Ug Rg Xg R X ≤ Ug ^ 2 / (4 * Rg) ∧ (Pbr Ug Rg Xg R X = Ug ^ 2 / (4 * Rg) ↔ R = Rg ∧ X = -Xg) := by
  have e := raz (Ug := Ug) (Xg := Xg) (X := X) hg hR
  have d : 0 < 4 * Rg * ((Rg + R) ^ 2 + (Xg + X) ^ 2) := by positivity
  refine ⟨by have : 0 ≤ Ug ^ 2 * ((Rg - R) ^ 2 + (Xg + X) ^ 2) / (4 * Rg * ((Rg + R) ^ 2 + (Xg + X) ^ 2)) := by positivity
             linarith, fun h => ?_, fun h => ?_⟩
  · rw [h, sub_self, eq_comm, div_eq_zero_iff] at e
    have k := (mul_eq_zero.1 (e.resolve_right d.ne')).resolve_left (by positivity)
    have a : (Rg - R) ^ 2 = 0 := by linarith [sq_nonneg (Rg - R), sq_nonneg (Xg + X)]
    have b : (Xg + X) ^ 2 = 0 := by linarith
    constructor <;> linarith [pow_eq_zero_iff two_ne_zero |>.1 a, pow_eq_zero_iff two_ne_zero |>.1 b]
  · rw [h.1, h.2, sub_self, add_neg_cancel] at e; norm_num at e; rw [h.1, h.2]; linarith
/-- pomozno -/
theorem konj_iff {a b c d : ℝ} : (a : ℂ) + Complex.I * b = (starRingEnd ℂ) ((c : ℂ) + Complex.I * d) ↔ a = c ∧ b = -d := by
  constructor
  · intro h
    have r := congrArg Complex.re h
    have i := congrArg Complex.im h
    rw [Complex.conj_re, re_ab, re_ab] at r
    rw [Complex.conj_im, im_ab, im_ab] at i
    exact ⟨r, i⟩
  · rintro ⟨h, k⟩; rw [h, k]; simp
/-- Vir (Ug, Zg) z bremenom ZL v krogu: moč je največja natanko pri ZL = Zg*.
trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#najvecji-prenos
besedilo: »Vir z napetostjo $\underline U_g$ in notranjo impedanco $\underline Z_g = R_g + \mathrm{j} X_g$ odda bremenu $\underline Z_\mathrm{L} = R_\mathrm{L} + \mathrm{j} X_\mathrm{L}$ največjo delovno moč, ko je $\underline Z_\mathrm{L} = \underline Z_g^{*}$ (**konjugirana prilagoditev**« -/
theorem najvecji_prenos {Rg Xg R X : ℝ} {Ug Ik : ℂ} (hU : Ug ≠ 0) (hg : 0 < Rg) (hR : 0 < R) (h : Ug = (((Rg : ℂ) + Complex.I * Xg) + ((R : ℂ) + Complex.I * X)) * Ik) :
    Pm (((R : ℂ) + Complex.I * X) * Ik) Ik ≤ ‖Ug‖ ^ 2 / (4 * Rg) ∧
      (Pm (((R : ℂ) + Complex.I * X) * Ik) Ik = ‖Ug‖ ^ 2 / (4 * Rg) ↔ (R : ℂ) + Complex.I * X = (starRingEnd ℂ) ((Rg : ℂ) + Complex.I * Xg)) := by
  rw [(moc_br hg hR h).2.2, konj_iff]; exact maks (norm_pos_iff.2 hU) hg hR
example := najvecji_prenos (Rg := 1) (Xg := 1) (R := 1) (X := 1) (Ik := 1) (mul_ne_zero (fun h => by have := congrArg Complex.re h; norm_num at this) one_ne_zero) one_pos one_pos rfl

/-- trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#najvecja-moc
besedilo: »$$P_\mathrm{max} = \frac{U_g^2}{4R_g}$$« -/
theorem najvecja_moc {Ug Rg Xg : ℝ} (hU : 0 < Ug) (hg : 0 < Rg) : IsGreatest {P | ∃ R X, 0 < R ∧ P = Pbr Ug Rg Xg R X} (Ug ^ 2 / (4 * Rg)) :=
  ⟨⟨Rg, -Xg, hg, ((maks hU hg hg).2.2 ⟨rfl, rfl⟩).symm⟩, fun _ ⟨_, _, hR, h⟩ => h ▸ (maks hU hg hR).1⟩
example := najvecja_moc (Xg := 1) one_pos one_pos

/-- pomozno -/
theorem pbr0 (Ug Rg Xg R : ℝ) : Pbr Ug Rg Xg R (-Xg) = Ug ^ 2 * R / (Rg + R) ^ 2 := by rw [Pbr, add_neg_cancel]; norm_num
/-- Dokaz: tok in moč, pri vsakem R_L je najbolje X_L = −X_g, nato R_L = R_g.
trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#dokaz-prenosa
besedilo: »Tok je $I = U_g / \sqrt{(R_g + R_\mathrm{L})^2 + (X_g + X_\mathrm{L})^2}$, moč $P = I^2 R_\mathrm{L}$. Pri vsakem $R_\mathrm{L}$ je imenovalec najmanjši, ko je $X_\mathrm{L} = -X_g$; reaktanci se izničita. Ostane enosmerni problem $P = U_g^2 R_\mathrm{L} / (R_g + R_\mathrm{L})^2$, ki ima maksimum pri $R_\mathrm{L} = R_g$. Vstavimo in dobimo $P_\mathrm{max} = U_g^2 / (4R_g)$.« -/
theorem dokaz_prenosa {Rg Xg R X : ℝ} {Ug Ik : ℂ} (hU : Ug ≠ 0) (hg : 0 < Rg) (hR : 0 < R) (h : Ug = (((Rg : ℂ) + Complex.I * Xg) + ((R : ℂ) + Complex.I * X)) * Ik) :
    ‖Ik‖ = ‖Ug‖ / √((Rg + R) ^ 2 + (Xg + X) ^ 2) ∧ Pm (((R : ℂ) + Complex.I * X) * Ik) Ik = ‖Ik‖ ^ 2 * R ∧ (Rg + R) ^ 2 + (Xg + -Xg) ^ 2 ≤ (Rg + R) ^ 2 + (Xg + X) ^ 2 ∧
      ((Rg + R) ^ 2 + (Xg + X) ^ 2 = (Rg + R) ^ 2 + (Xg + -Xg) ^ 2 ↔ X = -Xg) ∧ Pbr ‖Ug‖ Rg Xg R (-Xg) = ‖Ug‖ ^ 2 * R / (Rg + R) ^ 2 ∧
        (∀ r, 0 < r → ‖Ug‖ ^ 2 * r / (Rg + r) ^ 2 ≤ ‖Ug‖ ^ 2 * Rg / (Rg + Rg) ^ 2 ∧ (‖Ug‖ ^ 2 * r / (Rg + r) ^ 2 = ‖Ug‖ ^ 2 * Rg / (Rg + Rg) ^ 2 → r = Rg)) ∧
          ‖Ug‖ ^ 2 * Rg / (Rg + Rg) ^ 2 = ‖Ug‖ ^ 2 / (4 * Rg) := by
  have a := moc_br hg hR h
  have e : ‖Ug‖ ^ 2 * Rg / (Rg + Rg) ^ 2 = ‖Ug‖ ^ 2 / (4 * Rg) := by field_simp; ring
  refine ⟨a.1, a.2.1, ?_, ?_, pbr0 _ _ _ _, fun r hr => ?_, e⟩
  · rw [add_neg_cancel]; nlinarith [sq_nonneg (Xg + X)]
  · rw [add_neg_cancel]; constructor
    · intro k
      have : (Xg + X) ^ 2 = 0 := by linarith
      linarith [pow_eq_zero_iff (two_ne_zero) |>.1 this]
    · rintro rfl; ring
  · have m := maks (Xg := Xg) (X := -Xg) (norm_pos_iff.2 hU) hg hr
    rw [pbr0] at m; rw [e]; exact ⟨m.1, fun k => (m.2.1 k).1⟩
example := dokaz_prenosa (Rg := 1) (Xg := 1) (R := 1) (X := 1) (Ik := 1) (mul_ne_zero (fun h => by have := congrArg Complex.re h; norm_num at this) one_ne_zero) one_pos one_pos rfl

/-- Pri R_L = R_g se na notranjem uporu porabi enaka moč kot na bremenu, izkoristek je polovica; pri R_g ≪ R_L je blizu 1.
trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#izkoristek
besedilo: »Pri $R_\mathrm{L} = R_g$ teče isti tok skozi enaka upora, zato se na notranjem uporu porabi enaka moč kot na bremenu: izkoristek je $50\,\%$« -/
theorem izkoristek {Rg R i : ℝ} (hg : 0 < Rg) (hR : 0 < R) (hi : 0 < i) : (R = Rg → i ^ 2 * Rg = i ^ 2 * R ∧ i ^ 2 * R / (i ^ 2 * Rg + i ^ 2 * R) = 0.5) ∧
    i ^ 2 * R / (i ^ 2 * Rg + i ^ 2 * R) = R / (Rg + R) ∧ (Rg < R → 0.5 < R / (Rg + R)) := by
  refine ⟨?_, by field_simp, fun h => by rw [lt_div_iff₀ (by positivity)]; linarith⟩
  rintro rfl; exact ⟨rfl, by field_simp; norm_num⟩
example := izkoristek (Rg := 1) (R := 1) (i := 1) one_pos one_pos one_pos

/-- Uvodna naloga: breme 6 − j8 dobi 6 W, to je največ; sam upor 6 Ω (in tudi 10 Ω) dobi manj.
trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#uvodna-naloga
besedilo: »Breme mora biti $\underline Z_\mathrm{L} = (6 - \mathrm{j} 8)\,\Omega$: upor $6\,\Omega$ zaporedno s kondenzatorjem z reaktanco $8\,\Omega$. Moč je $P_\mathrm{max} = 12^2 / (4 \cdot 6) = 6\,\mathrm{W}$. Breme $6\,\Omega$ brez kondenzatorja dobi manj, ker reaktanca vira ostane v krogu in zmanjša tok« -/
theorem uvodna : ((6 : ℝ) : ℂ) + Complex.I * ((-8 : ℝ) : ℂ) = (starRingEnd ℂ) (((6 : ℝ) : ℂ) + Complex.I * ((8 : ℝ) : ℂ)) ∧ Pbr 12 6 8 6 (-8) = 12 ^ 2 / (4 * 6) ∧ (12 : ℝ) ^ 2 / (4 * 6) = 6 ∧
    (∀ R X, 0 < R → Pbr 12 6 8 R X ≤ 6 ∧ (Pbr 12 6 8 R X = 6 → R = 6 ∧ X = -8)) ∧ Pbr 12 6 8 6 0 < 6 ∧ Pbr 12 6 8 10 0 < 6 ∧
      12 / √((6 + 6) ^ 2 + (8 + 0) ^ 2) < 12 / √((6 + 6) ^ 2 + (8 + -8) ^ 2 : ℝ) := by
  refine ⟨konj_iff.2 ⟨rfl, by norm_num⟩, by norm_num [Pbr], by norm_num, fun R X hR => ?_, by norm_num [Pbr], by norm_num [Pbr], ?_⟩
  · have := maks (Ug := 12) (Rg := 6) (Xg := 8) (X := X) (by norm_num) (by norm_num) hR
    rw [show (12 : ℝ) ^ 2 / (4 * 6) = 6 by norm_num] at this; exact ⟨this.1, this.2.1⟩
  · exact div_lt_div_of_pos_left (by norm_num) (by positivity) (Real.sqrt_lt_sqrt (by positivity) (by norm_num))
example := uvodna.2.2.2.1 1 1 one_pos

/-! ## Primer 1: breme 30 + j40 -/
/-- pomozno -/
theorem s5 : √(30 ^ 2 + 40 ^ 2) = (50 : ℝ) := kor 50 (by norm_num) (by norm_num)
/-- Obrazci za breme z impedanco R + jX.
trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#obrazci-bremena
besedilo: »$\lvert\underline Z\rvert = \sqrt{R^2 + X^2}$, $I = \dfrac{U}{\lvert\underline Z\rvert}$, $\underline S = I^2\underline Z$, $\cos\varphi = \dfrac{R}{\lvert\underline Z\rvert}$« -/
theorem obrazci_bremena {R X : ℝ} {U Ik : ℂ} (hR : 0 < R) (hI : Ik ≠ 0) (h : U = ((R : ℂ) + Complex.I * (X : ℂ)) * Ik) : ‖(R : ℂ) + Complex.I * (X : ℂ)‖ = √(R ^ 2 + X ^ 2) ∧
    ‖Ik‖ = ‖U‖ / ‖(R : ℂ) + Complex.I * (X : ℂ)‖ ∧ U * (starRingEnd ℂ) Ik = ((‖Ik‖ ^ 2 : ℝ) : ℂ) * ((R : ℂ) + Complex.I * (X : ℂ)) ∧
      cos (fi U Ik) = R / ‖(R : ℂ) + Complex.I * (X : ℂ)‖ := by
  have b := breme hR h
  refine ⟨norm_ab _ _, by rw [norm_ab]; exact b.1, ?_, by rw [norm_ab]; exact (b.2.2.2 hI).1⟩
  rw [h, mul_assoc, Complex.mul_conj']; push_cast; ring
example := obrazci_bremena (R := 1) (X := 1) (Ik := 1) one_pos one_ne_zero rfl
/-- pomozno -/
theorem p1 {U Ik : ℂ} (hU : ‖U‖ = 230) (h : U = (((30 : ℝ) : ℂ) + Complex.I * ((40 : ℝ) : ℂ)) * Ik) : ‖Ik‖ = 4.6 ∧ Pm U Ik = 634.8 ∧ Qm U Ik = 846.4 ∧ cos (fi U Ik) = 0.6 ∧
    fi U Ik = arctan (40 / 30) := by
  have b := breme (by norm_num) h
  rw [s5, hU] at b
  have i : ‖Ik‖ = 4.6 := by rw [b.1]; norm_num
  have c := b.2.2.2 (norm_pos_iff.1 (by rw [i]; norm_num))
  exact ⟨i, by rw [b.2.1, i]; norm_num, by rw [b.2.2.1, i]; norm_num, by rw [c.1]; norm_num, c.2.2⟩
/-- pomozno -/
theorem s531 : |arctan (40 / 30) * 180 / π - 53.1| < 0.05 := by
  have := stv (x := 40 / 30) (a := 1 / 7) (b := 1 / 7) (d := 8.1) (e := 0.05) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  norm_num at this ⊢; exact this
/-- trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#p1-impedanca
besedilo: »Velikost impedance: $\sqrt{30^2 + 40^2} = 50$, torej $\lvert\underline Z\rvert = 50\,\Omega$.« -/
theorem p1_impedanca : ‖((30 : ℝ) : ℂ) + Complex.I * ((40 : ℝ) : ℂ)‖ = √(30 ^ 2 + 40 ^ 2) ∧ √(30 ^ 2 + 40 ^ 2) = (50 : ℝ) := ⟨norm_ab _ _, s5⟩
/-- trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#p1-tok
besedilo: »Tok: $I = 230 / 50 = 4{,}6\,\mathrm{A}$; zaostaja za napetostjo za $\arctan(40/30) \approx 53{,}1^\circ$.« -/
theorem p1_tok {U Ik : ℂ} (hU : ‖U‖ = 230) (h : U = (((30 : ℝ) : ℂ) + Complex.I * ((40 : ℝ) : ℂ)) * Ik) : ‖Ik‖ = 230 / 50 ∧ ‖Ik‖ = 4.6 ∧ 0 < fi U Ik ∧ fi U Ik = arctan (40 / 30) ∧
    |fi U Ik * 180 / π - 53.1| < 0.05 := by
  have k := p1 hU h
  exact ⟨by rw [k.1]; norm_num, k.1, by rw [k.2.2.2.2]; exact Real.arctan_pos.2 (by norm_num), k.2.2.2.2, by rw [k.2.2.2.2]; exact s531⟩
example := p1_tok (U := 230) (by simp) (br_je (by norm_num) 40 230)
/-- trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#p1-kompleksna
besedilo: »Kompleksna moč: $I^2 = 21{,}16\,\mathrm{A^2}$, zato $P = 21{,}16 \cdot 30 = 634{,}8\,\mathrm{W}$ in $Q = 21{,}16 \cdot 40 = 846{,}4\,\mathrm{var}$.« -/
theorem p1_kompleksna {U Ik : ℂ} (hU : ‖U‖ = 230) (h : U = (((30 : ℝ) : ℂ) + Complex.I * ((40 : ℝ) : ℂ)) * Ik) : ‖Ik‖ ^ 2 = 21.16 ∧ Pm U Ik = 21.16 * 30 ∧ Pm U Ik = 634.8 ∧
    Qm U Ik = 21.16 * 40 ∧ Qm U Ik = 846.4 := by
  have k := p1 hU h
  exact ⟨by rw [k.1]; norm_num, by rw [k.2.1]; norm_num, k.2.1, by rw [k.2.2.1]; norm_num, k.2.2.1⟩
example := p1_kompleksna (U := 230) (by simp) (br_je (by norm_num) 40 230)
/-- trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#p1-navidezna
besedilo: »Navidezna moč: $S = 230 \cdot 4{,}6 = 1058\,\mathrm{VA}$. Kontrola: $\sqrt{634{,}8^2 + 846{,}4^2} = 1058$.« -/
theorem p1_navidezna {U Ik : ℂ} (hU : ‖U‖ = 230) (h : U = (((30 : ℝ) : ℂ) + Complex.I * ((40 : ℝ) : ℂ)) * Ik) : ‖U‖ * ‖Ik‖ = 230 * 4.6 ∧ ‖U‖ * ‖Ik‖ = 1058 ∧ √(634.8 ^ 2 + 846.4 ^ 2) = (1058 : ℝ) :=
  ⟨by rw [hU, (p1 hU h).1], by rw [hU, (p1 hU h).1]; norm_num, kor 1058 (by norm_num) (by norm_num)⟩
example := p1_navidezna (U := 230) (by simp) (br_je (by norm_num) 40 230)
/-- trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#p1-faktor
besedilo: »Faktor moči: $\cos\varphi = 30 / 50 = 0{,}6$.« -/
theorem p1_faktor {U Ik : ℂ} (hU : ‖U‖ = 230) (h : U = (((30 : ℝ) : ℂ) + Complex.I * ((40 : ℝ) : ℂ)) * Ik) : cos (fi U Ik) = 30 / 50 ∧ cos (fi U Ik) = 0.6 :=
  ⟨by rw [(p1 hU h).2.2.2.1]; norm_num, (p1 hU h).2.2.2.1⟩
example := p1_faktor (U := 230) (by simp) (br_je (by norm_num) 40 230)
/-- trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#p1-odgovor
besedilo: »Odgovor: teče $4{,}6\,\mathrm{A}$; $\underline S = (634{,}8 + \mathrm{j} 846{,}4)\,\mathrm{VA}$, $P = 635\,\mathrm{W}$, $Q = 846\,\mathrm{var}$, $S = 1058\,\mathrm{VA}$, $\cos\varphi = 0{,}6$ (induktivno).« -/
theorem p1_odgovor {U Ik : ℂ} (hU : ‖U‖ = 230) (h : U = (((30 : ℝ) : ℂ) + Complex.I * ((40 : ℝ) : ℂ)) * Ik) : ‖Ik‖ = 4.6 ∧
    U * (starRingEnd ℂ) Ik = ((634.8 : ℝ) : ℂ) + Complex.I * ((846.4 : ℝ) : ℂ) ∧ |Pm U Ik - 635| < 0.5 ∧ |Qm U Ik - 846| < 0.5 ∧ ‖U‖ * ‖Ik‖ = 1058 ∧ cos (fi U Ik) = 0.6 ∧ 0 < Qm U Ik := by
  have k := p1 hU h
  exact ⟨k.1, by rw [kompl, k.2.1, k.2.2.1], by rw [k.2.1]; norm_num [abs_lt], by rw [k.2.2.1]; norm_num [abs_lt], (p1_navidezna hU h).2.1, k.2.2.2.1, by rw [k.2.2.1]; norm_num⟩
example := p1_odgovor (U := 230) (by simp) (br_je (by norm_num) 40 230)

/-! ## Primer 2: tri vzporedna bremena -/
/-- tan φ iz cos φ = c pri induktivnem (sin φ ≥ 0) oziroma kapacitivnem bremenu.
pomozno -/
theorem tan_v {φ c : ℝ} (hc : cos φ = c) : (0 ≤ sin φ → tan φ = √(1 - c ^ 2) / c) ∧ (sin φ ≤ 0 → tan φ = -(√(1 - c ^ 2) / c)) := by
  refine ⟨fun h => by rw [Real.tan_eq_sin_div_cos, cos_v h hc, hc], fun h => ?_⟩
  have := cos_v (φ := -φ) (c := c) (by rw [Real.sin_neg]; linarith) (by rw [Real.cos_neg]; exact hc)
  rw [Real.sin_neg] at this
  rw [Real.tan_eq_sin_div_cos, hc, show sin φ = -√(1 - c ^ 2) by linarith]; ring
/-- pomozno -/
theorem Q_tan {U Ik : ℂ} (hc : cos (fi U Ik) ≠ 0) : Qm U Ik = Pm U Ik * tan (fi U Ik) := by rw [Qm, Pm, Real.tan_eq_sin_div_cos]; field_simp
/-- pomozno -/
theorem t75 : 0.88191 ≤ √(1 - 0.75 ^ 2) / 0.75 ∧ √(1 - 0.75 ^ 2) / 0.75 ≤ (0.88193 : ℝ) := by
  have := mkr (x := (1 : ℝ) - 0.75 ^ 2) 0.661437 0.661439 (mto _) (by norm_num) (by norm_num) (by norm_num)
  rw [le_div_iff₀ (by norm_num), div_le_iff₀ (by norm_num)]; constructor <;> linarith [this.1, this.2]
/-- pomozno -/
theorem t90 : 0.48432 ≤ √(1 - 0.9 ^ 2) / 0.9 ∧ √(1 - 0.9 ^ 2) / 0.9 ≤ (0.48433 : ℝ) := by
  have := mkr (x := (1 : ℝ) - 0.9 ^ 2) 0.435889 0.43589 (mto _) (by norm_num) (by norm_num) (by norm_num)
  rw [le_div_iff₀ (by norm_num), div_le_iff₀ (by norm_num)]; constructor <;> linarith [this.1, this.2]
/-- Tri bremena na isti napetosti U in tok v dovodu. -/
structure Tri (U I₁ I₂ I₃ : ℂ) : Prop where
  nap : ‖U‖ = 230
  P1 : Pm U I₁ = 2000
  c1 : cos (fi U I₁) = 1
  P2 : Pm U I₂ = 1500
  c2 : cos (fi U I₂) = 0.75
  ind : 0 < sin (fi U I₂)
  P3 : Pm U I₃ = 500
  c3 : cos (fi U I₃) = 0.9
  kap : sin (fi U I₃) < 0
/-- Breme z danima P in cos φ = c, tan φ = q: tok I = (P/230)·(1 − jq).
pomozno -/
theorem br_P {P c q : ℝ} (hP : 0 < P) (hc : 0 < c) (h : c ^ 2 * (1 + q ^ 2) = 1) : ∃ Ik : ℂ, Pm 230 Ik = P ∧ cos (fi 230 Ik) = c ∧ sin (fi 230 Ik) = c * q := by
  have r : 0 < 230 ^ 2 * c ^ 2 / P := by positivity
  have b := breme r (br_je r (230 ^ 2 * c ^ 2 / P * q) 230)
  have k := b.2.2.2 (div_ne_zero (by norm_num) (z_ne r))
  have z : √((230 ^ 2 * c ^ 2 / P) ^ 2 + (230 ^ 2 * c ^ 2 / P * q) ^ 2) = 230 ^ 2 * c / P := kor _ (by positivity) (by
    rw [show (230 ^ 2 * c ^ 2 / P) ^ 2 + (230 ^ 2 * c ^ 2 / P * q) ^ 2 = (230 ^ 2 * c / P) ^ 2 * (c ^ 2 * (1 + q ^ 2)) by ring, h, mul_one])
  rw [z] at b k
  have n : ‖(230 : ℂ)‖ = 230 := by simp
  refine ⟨_, ?_, by rw [k.1]; field_simp, by rw [k.2.1]; field_simp⟩
  rw [b.2.1, b.1, n]; field_simp
/-- pomozno -/
theorem tri_je : ∃ U I₁ I₂ I₃ : ℂ, Tri U I₁ I₂ I₃ := by
  have a : (0 : ℝ) < √(1 - 0.75 ^ 2) := Real.sqrt_pos.2 (by norm_num)
  have b : (0 : ℝ) < √(1 - 0.9 ^ 2) := Real.sqrt_pos.2 (by norm_num)
  obtain ⟨x, x1, x2, _⟩ := br_P (P := 2000) (c := 1) (q := 0) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨y, y1, y2, y3⟩ := br_P (P := 1500) (c := 0.75) (q := √(1 - 0.75 ^ 2) / 0.75) (by norm_num) (by norm_num) (by rw [div_pow, Real.sq_sqrt (by norm_num)]; norm_num)
  obtain ⟨z, z1, z2, z3⟩ := br_P (P := 500) (c := 0.9) (q := -(√(1 - 0.9 ^ 2) / 0.9)) (by norm_num) (by norm_num) (by rw [neg_sq, div_pow, Real.sq_sqrt (by norm_num)]; norm_num)
  exact ⟨230, x, y, z, by simp, x1, x2, y1, y2, by rw [y3]; positivity, z1, z2, by rw [z3, mul_neg]; exact neg_neg_of_pos (by positivity)⟩
/-- Obrazci za vzporedna bremena (poljubno mnogo, isti U).
trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#obrazci-vzporedno
besedilo: »$Q_k = P_k\tan\varphi_k$, $P = \sum P_k$, $Q = \sum Q_k$, $S = \sqrt{P^2 + Q^2}$, $I = \dfrac{S}{U}$« -/
theorem obrazci_vzporedno {n : ℕ} {U : ℂ} (i : Fin n → ℂ) (hU : U ≠ 0) (hc : ∀ k, cos (fi U (i k)) ≠ 0) : (∀ k, Qm U (i k) = Pm U (i k) * tan (fi U (i k))) ∧
    Pm U (∑ k, i k) = ∑ k, Pm U (i k) ∧ Qm U (∑ k, i k) = ∑ k, Qm U (i k) ∧ ‖U‖ * ‖∑ k, i k‖ = √((∑ k, Pm U (i k)) ^ 2 + (∑ k, Qm U (i k)) ^ 2) ∧
      ‖∑ k, i k‖ = ‖U‖ * ‖∑ k, i k‖ / ‖U‖ := by
  have k := kompl U (∑ k, i k)
  rw [map_sum, Finset.mul_sum] at k
  have r := congrArg Complex.re k
  have s := congrArg Complex.im k
  simp only [kompl, Complex.re_sum, Complex.im_sum, re_ab, im_ab] at r s
  have u := norm_ne_zero_iff.2 hU
  exact ⟨fun k => Q_tan (hc k), r.symm, s.symm, by rw [r, s, ← trik, Real.sqrt_sq (by positivity)], by field_simp⟩
example := obrazci_vzporedno (n := 2) (U := 1) (fun _ => 1) one_ne_zero (fun _ => by simp [fi])
/-- Vse vrednosti: jalove moči, vsota, navidezna moč, tok.
pomozno -/
theorem p2 {U I₁ I₂ I₃ : ℂ} (h : Tri U I₁ I₂ I₃) : (1322.86 ≤ Qm U I₂ ∧ Qm U I₂ ≤ 1322.9) ∧ (-242.17 ≤ Qm U I₃ ∧ Qm U I₃ ≤ -242.16) ∧ Qm U I₁ = 0 ∧ Pm U (I₁ + I₂ + I₃) = 4000 ∧
    Qm U (I₁ + I₂ + I₃) = Qm U I₂ + Qm U I₃ ∧ (4143.3 ≤ ‖U‖ * ‖I₁ + I₂ + I₃‖ ∧ ‖U‖ * ‖I₁ + I₂ + I₃‖ ≤ 4143.44) ∧ ‖I₁ + I₂ + I₃‖ = ‖U‖ * ‖I₁ + I₂ + I₃‖ / 230 := by
  have a : 1322.86 ≤ Qm U I₂ ∧ Qm U I₂ ≤ 1322.9 := by
    rw [Q_tan (by rw [h.c2]; norm_num), h.P2, (tan_v h.c2).1 h.ind.le]; constructor <;> linarith [t75.1, t75.2]
  have b : -242.17 ≤ Qm U I₃ ∧ Qm U I₃ ≤ -242.16 := by
    rw [Q_tan (by rw [h.c3]; norm_num), h.P3, (tan_v h.c3).2 h.kap.le]; constructor <;> linarith [t90.1, t90.2]
  have c : Qm U I₁ = 0 := by
    have s := Real.sin_sq_add_cos_sq (fi U I₁)
    rw [h.c1] at s
    rw [Qm, pow_eq_zero_iff (two_ne_zero) |>.1 (show sin (fi U I₁) ^ 2 = 0 by linarith), mul_zero]
  have n := navidezne (U := U) (I₁ := I₁ + I₂) (I₂ := I₃)
  have m := navidezne (U := U) (I₁ := I₁) (I₂ := I₂)
  have p : Pm U (I₁ + I₂ + I₃) = 4000 := by rw [n.1, m.1, h.P1, h.P2, h.P3]; norm_num
  have q : Qm U (I₁ + I₂ + I₃) = Qm U I₂ + Qm U I₃ := by rw [n.2.1, m.2.1, c]; ring
  refine ⟨a, b, c, p, q, ?_, by rw [h.nap]; field_simp⟩
  have t := trik U (I₁ + I₂ + I₃)
  rw [p, q] at t
  have o : 1080.69 ≤ Qm U I₂ + Qm U I₃ ∧ Qm U I₂ + Qm U I₃ ≤ 1080.74 := by constructor <;> linarith [a.1, a.2, b.1, b.2]
  rw [← Real.sqrt_sq (show 0 ≤ ‖U‖ * ‖I₁ + I₂ + I₃‖ by positivity), t, sq (Qm U I₂ + Qm U I₃)]
  exact mkr _ _ (mpl (mto _) (mmn (by norm_num) (by norm_num) o o)) (by norm_num) (by norm_num) (by norm_num)
/-- trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#p2-motor
besedilo: »Jalova moč motorja: $\tan(\arccos 0{,}75) \approx 0{,}8819$, $Q_2 = 1500 \cdot 0{,}8819 \approx 1322{,}9\,\mathrm{var}$.« -/
theorem p2_motor {U I₁ I₂ I₃ : ℂ} (h : Tri U I₁ I₂ I₃) : |tan (arccos 0.75) - 0.8819| < 0.00005 ∧ Qm U I₂ = 1500 * tan (arccos 0.75) ∧ |Qm U I₂ - 1322.9| < 0.05 := by
  have t : tan (arccos 0.75) = √(1 - 0.75 ^ 2) / 0.75 := Real.tan_arccos _
  exact ⟨by rw [t]; exact bl t75 (by norm_num) (by norm_num), by rw [Q_tan (by rw [h.c2]; norm_num), h.P2, (tan_v h.c2).1 h.ind.le, t], bl (p2 h).1 (by norm_num) (by norm_num)⟩
example : ∃ U I₂ : ℂ, |Qm U I₂ - 1322.9| < 0.05 := by obtain ⟨U, I₁, I₂, I₃, h⟩ := tri_je; exact ⟨U, I₂, (p2_motor h).2.2⟩
/-- trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#p2-razsvetljava
besedilo: »Razsvetljava je kapacitivna, zato je njena jalova moč negativna: $\tan(\arccos 0{,}9) \approx 0{,}4843$, $Q_3 \approx -242{,}2\,\mathrm{var}$.« -/
theorem p2_razsvetljava {U I₁ I₂ I₃ : ℂ} (h : Tri U I₁ I₂ I₃) : |tan (arccos 0.9) - 0.4843| < 0.00005 ∧ Qm U I₃ < 0 ∧ |Qm U I₃ - -242.2| < 0.05 := by
  have b := (p2 h).2.1
  exact ⟨by rw [Real.tan_arccos]; exact bl t90 (by norm_num) (by norm_num), by linarith [b.2], bl b (by norm_num) (by norm_num)⟩
example : ∃ U I₃ : ℂ, Qm U I₃ < 0 := by obtain ⟨U, I₁, I₂, I₃, h⟩ := tri_je; exact ⟨U, I₃, (p2_razsvetljava h).2.1⟩
/-- trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#p2-vsota
besedilo: »Po Boucherotovem izreku seštejemo ločeno: $P = 2000 + 1500 + 500 = 4000\,\mathrm{W}$ in $Q = 1322{,}9 - 242{,}2 = 1080{,}7\,\mathrm{var}$.« -/
theorem p2_vsota {U I₁ I₂ I₃ : ℂ} (h : Tri U I₁ I₂ I₃) : Pm U (I₁ + I₂ + I₃) = 2000 + 1500 + 500 ∧ Pm U (I₁ + I₂ + I₃) = 4000 ∧ |Qm U (I₁ + I₂ + I₃) - 1080.7| < 0.05 ∧
    (1322.9 : ℝ) - 242.2 = 1080.7 := by
  have k := p2 h
  refine ⟨by rw [k.2.2.2.1]; norm_num, k.2.2.2.1, ?_, by norm_num⟩
  rw [k.2.2.2.2.1]; exact bl (mpl k.1 k.2.1) (by norm_num) (by norm_num)
example : ∃ U I : ℂ, Pm U I = 4000 := by obtain ⟨U, I₁, I₂, I₃, h⟩ := tri_je; exact ⟨U, _, (p2_vsota h).2.1⟩
/-- trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#p2-navidezna
besedilo: »Navidezna moč: $S = \sqrt{4000^2 + 1080{,}7^2} \approx 4143\,\mathrm{VA}$; faktor moči $4000 / 4143 \approx 0{,}965$.« -/
theorem p2_navidezna {U I₁ I₂ I₃ : ℂ} (h : Tri U I₁ I₂ I₃) : |√(4000 ^ 2 + 1080.7 ^ 2) - 4143| < 0.5 ∧ |‖U‖ * ‖I₁ + I₂ + I₃‖ - 4143| < 0.5 ∧
    cos (fi U (I₁ + I₂ + I₃)) = 4000 / (‖U‖ * ‖I₁ + I₂ + I₃‖) ∧ |cos (fi U (I₁ + I₂ + I₃)) - 0.965| < 0.0005 := by
  have k := p2 h
  have s := k.2.2.2.2.2.1
  have c : cos (fi U (I₁ + I₂ + I₃)) = 4000 / (‖U‖ * ‖I₁ + I₂ + I₃‖) := by
    rw [eq_div_iff (by linarith [s.1]), ← k.2.2.2.1, Pm]; ring
  refine ⟨bl (mkr 4143 4143.45 (mto _) (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num), bl s (by norm_num) (by norm_num), c, ?_⟩
  rw [c]; exact bl (mdl (by norm_num) (by norm_num) (mto (4000 : ℝ)) s) (by norm_num) (by norm_num)
example : ∃ U I : ℂ, |‖U‖ * ‖I‖ - 4143| < 0.5 := by obtain ⟨U, I₁, I₂, I₃, h⟩ := tri_je; exact ⟨U, _, (p2_navidezna h).2.1⟩
/-- trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#p2-tok
besedilo: »Tok v dovodu: $I = 4143 / 230 \approx 18{,}01\,\mathrm{A}$.« -/
theorem p2_tok {U I₁ I₂ I₃ : ℂ} (h : Tri U I₁ I₂ I₃) : ‖I₁ + I₂ + I₃‖ = ‖U‖ * ‖I₁ + I₂ + I₃‖ / 230 ∧ |‖I₁ + I₂ + I₃‖ - 18.01| < 0.005 ∧ |4143 / 230 - (18.01 : ℝ)| < 0.005 := by
  have k := p2 h
  refine ⟨k.2.2.2.2.2.2, ?_, by norm_num [abs_lt]⟩
  rw [k.2.2.2.2.2.2]; exact bl (mdl (by norm_num) (by norm_num) k.2.2.2.2.2.1 (mto (230 : ℝ))) (by norm_num) (by norm_num)
example : ∃ I : ℂ, |‖I‖ - 18.01| < 0.005 := by obtain ⟨U, I₁, I₂, I₃, h⟩ := tri_je; exact ⟨_, (p2_tok h).2.1⟩
/-- pomozno -/
theorem p2_toki {U I₁ I₂ I₃ : ℂ} (h : Tri U I₁ I₂ I₃) : ‖I₁‖ = 2000 / 230 ∧ ‖I₂‖ = 1500 / (230 * 0.75) ∧ ‖I₃‖ = 500 / (230 * 0.9) := by
  have u : U ≠ 0 := norm_pos_iff.1 (by rw [h.nap]; norm_num)
  refine ⟨?_, ?_, ?_⟩
  · rw [tok_P u (by rw [h.c1]; norm_num), h.P1, h.c1, h.nap, mul_one]
  · rw [tok_P u (by rw [h.c2]; norm_num), h.P2, h.c2, h.nap]
  · rw [tok_P u (by rw [h.c3]; norm_num), h.P3, h.c3, h.nap]
/-- trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#p2-kontrola
besedilo: »Kontrola napake: tokovi posameznih bremen so $8{,}70\,\mathrm{A}$; $8{,}70\,\mathrm{A}$ in $2{,}42\,\mathrm{A}$, njihova vsota $19{,}81\,\mathrm{A}$ je večja od $18{,}01\,\mathrm{A}$. Tokovi niso v fazi, zato se velikosti ne seštevajo.« -/
theorem p2_kontrola {U I₁ I₂ I₃ : ℂ} (h : Tri U I₁ I₂ I₃) : |‖I₁‖ - 8.70| < 0.005 ∧ |‖I₂‖ - 8.70| < 0.005 ∧ |‖I₃‖ - 2.42| < 0.005 ∧ |‖I₁‖ + ‖I₂‖ + ‖I₃‖ - 19.81| < 0.005 ∧
    ‖I₁ + I₂ + I₃‖ < ‖I₁‖ + ‖I₂‖ + ‖I₃‖ := by
  have t := p2_toki h
  have b := abs_lt.1 (p2_tok h).2.1
  rw [t.1, t.2.1, t.2.2]
  exact ⟨by norm_num [abs_lt], by norm_num [abs_lt], by norm_num [abs_lt], by norm_num [abs_lt], by norm_num; linarith [b.2]⟩
example : ∃ I₁ I₂ I₃ : ℂ, ‖I₁ + I₂ + I₃‖ < ‖I₁‖ + ‖I₂‖ + ‖I₃‖ := by obtain ⟨U, I₁, I₂, I₃, h⟩ := tri_je; exact ⟨I₁, I₂, I₃, (p2_kontrola h).2.2.2.2⟩
/-- trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#p2-odgovor
besedilo: »Odgovor: $S \approx 4{,}14\,\mathrm{kVA}$, $\cos\varphi \approx 0{,}965$ (induktivno), po dovodu teče $18{,}0\,\mathrm{A}$.« -/
theorem p2_odgovor {U I₁ I₂ I₃ : ℂ} (h : Tri U I₁ I₂ I₃) : |‖U‖ * ‖I₁ + I₂ + I₃‖ - 4.14 * 10 ^ 3| < 0.005 * 10 ^ 3 ∧ |cos (fi U (I₁ + I₂ + I₃)) - 0.965| < 0.0005 ∧ 0 < Qm U (I₁ + I₂ + I₃) ∧
    |‖I₁ + I₂ + I₃‖ - 18.0| < 0.05 := by
  have k := p2 h
  have t := abs_lt.1 (p2_tok h).2.1
  exact ⟨bl k.2.2.2.2.2.1 (by norm_num) (by norm_num), (p2_navidezna h).2.2.2, by rw [k.2.2.2.2.1]; linarith [k.1.1, k.2.1.1], by rw [abs_lt]; constructor <;> linarith [t.1, t.2]⟩
example : ∃ I : ℂ, |‖I‖ - 18.0| < 0.05 := by obtain ⟨U, I₁, I₂, I₃, h⟩ := tri_je; exact ⟨_, (p2_odgovor h).2.2.2⟩

/-! ## Primer 3: kompenzacija obrata -/
/-- Obrazci: kondenzator za želeni φ₂, tok in izgube v vodu z upornostjo Rv.
trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#obrazci-kompenzacije
besedilo: »$\lvert Q_C \rvert = P(\tan\varphi_1 - \tan\varphi_2)$, $C = \dfrac{\lvert Q_C \rvert}{\omega U^2}$, $I = \dfrac{P}{U\cos\varphi}$, $P_\mathrm{v} = I^2 R_\mathrm{v}$« -/
theorem obrazci_kompenzacije {U Ib : ℂ} {ω C Rv : ℝ} (φ₂ : ℝ) (hω : 0 < ω) (hC : 0 < C) (hU : U ≠ 0) (hc : 0 < cos (fi U Ib)) (hP : 0 < Pm U Ib) (h : Qm U (Ib + Complex.I * ω * C * U) = Pm U Ib * tan φ₂) :
    |Qm U (Complex.I * ω * C * U)| = Pm U Ib * (tan (fi U Ib) - tan φ₂) ∧ C = |Qm U (Complex.I * ω * C * U)| / (ω * ‖U‖ ^ 2) ∧ ‖Ib‖ = Pm U Ib / (‖U‖ * cos (fi U Ib)) ∧
      Pm (Rv * Ib) Ib = ‖Ib‖ ^ 2 * Rv := by
  have j := jalova_kondenzatorja φ₂ hω hC hP
  have n := norm_pos_iff.2 hU
  refine ⟨j.2.1 h, by rw [j.1]; field_simp, tok_P hU hc, ?_⟩
  have k := congrArg Complex.re (kompl (Rv * Ib) Ib)
  rw [re_ab, mul_assoc, Complex.mul_conj', ← Complex.ofReal_pow, ← Complex.ofReal_mul, Complex.ofReal_re] at k
  rw [← k]; ring
example : ∃ U Ib : ℂ, ‖Ib‖ = Pm U Ib / (‖U‖ * cos (fi U Ib)) := by
  have b := b1 1 one_pos
  have n : ‖((1 : ℝ) : ℂ) + Complex.I * ((1 : ℝ) : ℂ)‖ ^ 2 = 2 := by rw [norm_ab, Real.sq_sqrt (by norm_num)]; norm_num
  exact ⟨_, 1, (obrazci_kompenzacije (ω := 1) (C := 1 / 2) (Rv := 1) 0 one_pos (by norm_num) (z_ne one_pos) (by rw [b.2.2.1]; positivity) (by rw [b.1]; exact one_pos)
    (by rw [(kompen _ _).2, n, b.2.1, Real.tan_zero]; norm_num)).2.2.1⟩
/-- pomozno -/
theorem t65 : 1.169129 ≤ √(1 - 0.65 ^ 2) / 0.65 ∧ √(1 - 0.65 ^ 2) / 0.65 ≤ (1.16913 : ℝ) := by
  have := mkr (x := (1 : ℝ) - 0.65 ^ 2) 0.7599341 0.7599343 (mto _) (by norm_num) (by norm_num) (by norm_num)
  rw [le_div_iff₀ (by norm_num), div_le_iff₀ (by norm_num)]; constructor <;> linarith [this.1, this.2]
/-- pomozno -/
theorem t95 : 0.328684 ≤ √(1 - 0.95 ^ 2) / 0.95 ∧ √(1 - 0.95 ^ 2) / 0.95 ≤ (0.328685 : ℝ) := by
  have := mkr (x := (1 : ℝ) - 0.95 ^ 2) 0.3122498 0.31225 (mto _) (by norm_num) (by norm_num) (by norm_num)
  rw [le_div_iff₀ (by norm_num), div_le_iff₀ (by norm_num)]; constructor <;> linarith [this.1, this.2]
/-- Obrat: breme Ib in vzporedni kondenzator C pri krožni frekvenci ω, po kompenzaciji je cos φ = 0,95 (induktivno). -/
structure Obrat (ω C : ℝ) (U Ib : ℂ) : Prop where
  nap : ‖U‖ = 230
  P : Pm U Ib = 6000
  c1 : cos (fi U Ib) = 0.65
  ind : 0 < sin (fi U Ib)
  c2 : cos (fi U (Ib + Complex.I * ω * C * U)) = 0.95
  ind2 : 0 < sin (fi U (Ib + Complex.I * ω * C * U))
/-- pomozno -/
theorem ob {ω C : ℝ} {U Ib : ℂ} (h : Obrat ω C U Ib) : Qm U Ib = 6000 * (√(1 - 0.65 ^ 2) / 0.65) ∧ Qm U (Ib + Complex.I * ω * C * U) = 6000 * (√(1 - 0.95 ^ 2) / 0.95) ∧
    ω * C * 230 ^ 2 = 6000 * (√(1 - 0.65 ^ 2) / 0.65 - √(1 - 0.95 ^ 2) / 0.95) ∧ ‖Ib‖ = 6000 / (230 * 0.65) ∧ ‖Ib + Complex.I * ω * C * U‖ = 6000 / (230 * 0.95) := by
  have k := kompen (U := U) (Ib := Ib) ω C
  have u : U ≠ 0 := norm_pos_iff.1 (by rw [h.nap]; norm_num)
  have a : Qm U Ib = 6000 * (√(1 - 0.65 ^ 2) / 0.65) := by rw [Q_tan (by rw [h.c1]; norm_num), h.P, (tan_v h.c1).1 h.ind.le]
  have b : Qm U (Ib + Complex.I * ω * C * U) = 6000 * (√(1 - 0.95 ^ 2) / 0.95) := by rw [Q_tan (by rw [h.c2]; norm_num), k.1, h.P, (tan_v h.c2).1 h.ind2.le]
  refine ⟨a, b, ?_, ?_, ?_⟩
  · have := k.2
    rw [a, b, h.nap] at this; linarith
  · rw [tok_P u (by rw [h.c1]; norm_num), h.P, h.c1, h.nap]
  · rw [tok_P u (by rw [h.c2]; norm_num), k.1, h.P, h.c2, h.nap]
/-- Tak obrat obstaja pri vsaki krožni frekvenci.
pomozno -/
theorem ob_je {ω : ℝ} (hω : 0 < ω) : ∃ C, 0 < C ∧ ∃ U Ib : ℂ, Obrat ω C U Ib := by
  have a : (0 : ℝ) < √(1 - 0.65 ^ 2) := Real.sqrt_pos.2 (by norm_num)
  have e : (0 : ℝ) < √(1 - 0.95 ^ 2) := Real.sqrt_pos.2 (by norm_num)
  obtain ⟨x, x1, x2, x3⟩ := br_P (P := 6000) (c := 0.65) (q := √(1 - 0.65 ^ 2) / 0.65) (by norm_num) (by norm_num) (by rw [div_pow, Real.sq_sqrt (by norm_num)]; norm_num)
  have d : 0 < 6000 * (√(1 - 0.65 ^ 2) / 0.65 - √(1 - 0.95 ^ 2) / 0.95) := by linarith [t65.1, t95.2]
  obtain ⟨C, hC, eC⟩ : ∃ C, 0 < C ∧ ω * C * 230 ^ 2 = 6000 * (√(1 - 0.65 ^ 2) / 0.65 - √(1 - 0.95 ^ 2) / 0.95) :=
    ⟨6000 * (√(1 - 0.65 ^ 2) / 0.65 - √(1 - 0.95 ^ 2) / 0.95) / (ω * 230 ^ 2), div_pos d (by positivity), by field_simp⟩
  have k := kompen (U := 230) (Ib := x) ω C
  have q : Qm 230 x = 6000 * (√(1 - 0.65 ^ 2) / 0.65) := by rw [Q_tan (by rw [x2]; norm_num), x1, (tan_v x2).1 (by rw [x3]; positivity)]
  have n : ‖(230 : ℂ)‖ = 230 := by simp
  have t := trik 230 (x + Complex.I * ω * C * 230)
  have k3 : Qm 230 (x + Complex.I * ω * C * 230) = 6000 * (√(1 - 0.95 ^ 2) / 0.95) := by rw [k.2, q, n, eC]; ring
  have k1 := k.1.trans x1
  rw [k1, k3] at t
  have s : ‖(230 : ℂ)‖ * ‖x + Complex.I * ω * C * 230‖ = 6000 / 0.95 := by
    rw [← Real.sqrt_sq (mul_nonneg (norm_nonneg _) (norm_nonneg _)), t]
    exact kor _ (by norm_num) (by rw [mul_pow, div_pow _ (0.95 : ℝ), Real.sq_sqrt (by norm_num)]; norm_num)
  rw [Pm, s] at k1
  rw [Qm, s] at k3
  refine ⟨C, hC, 230, x, n, x1, x2, by rw [x3]; positivity, by linarith, ?_⟩
  rw [show sin (fi 230 (x + Complex.I * ω * C * 230)) = √(1 - 0.95 ^ 2) from mul_left_cancel₀ (a := (6000 / 0.95 : ℝ)) (by norm_num) (by rw [k3]; ring)]; exact e
/-- pomozno -/
theorem ob50 : ∃ C, 0 < C ∧ ∃ U Ib : ℂ, Obrat (2 * π * 50) C U Ib := ob_je (by have := Real.pi_pos; positivity)
/-- trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#p3-tangensa
besedilo: »Tangensa: $\tan\varphi_1 \approx 1{,}1691$, $\tan\varphi_2 \approx 0{,}3287$. Jalova moč pred kompenzacijo je $6000 \cdot 1{,}1691 \approx 7015\,\mathrm{var}$, po njej $6000 \cdot 0{,}3287 \approx 1972\,\mathrm{var}$.« -/
theorem p3_tangensa {ω C : ℝ} {U Ib : ℂ} (h : Obrat ω C U Ib) : |tan (fi U Ib) - 1.1691| < 0.00005 ∧ |tan (fi U (Ib + Complex.I * ω * C * U)) - 0.3287| < 0.00005 ∧ |Qm U Ib - 7015| < 0.5 ∧
    |Qm U (Ib + Complex.I * ω * C * U) - 1972| < 0.5 := by
  have k := ob h
  rw [(tan_v h.c1).1 h.ind.le, (tan_v h.c2).1 h.ind2.le, k.1, k.2.1]
  have a := t65
  have b := t95
  refine ⟨bl a (by norm_num) (by norm_num), bl b (by norm_num) (by norm_num), ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith [a.1, a.2, b.1, b.2]
example : ∃ U Ib : ℂ, |Qm U Ib - 7015| < 0.5 := by obtain ⟨C, _, U, Ib, h⟩ := ob50; exact ⟨U, Ib, (p3_tangensa h).2.2.1⟩
/-- Razlika jalovih moči; 5043 var velja za natančna tangensa (6000 · 0,8404 = 5042,4).
trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#p3-jalova
besedilo: »Kondenzator mora prevzeti razliko: $\lvert Q_C \rvert = 6000 \cdot 0{,}8404 \approx 5043\,\mathrm{var}$.« -/
theorem p3_jalova {ω C : ℝ} {U Ib : ℂ} (h : Obrat ω C U Ib) (hω : 0 < ω) (hC : 0 < C) : |Qm U (Complex.I * ω * C * U)| = Qm U Ib - Qm U (Ib + Complex.I * ω * C * U) ∧
    |tan (fi U Ib) - tan (fi U (Ib + Complex.I * ω * C * U)) - 0.8404| < 0.00005 ∧ |(|Qm U (Complex.I * ω * C * U)|) - 5043| < 0.5 := by
  have k := ob h
  have j := (jalova_kondenzatorja (U := U) (Ib := Ib) 0 hω hC (by rw [h.P]; norm_num)).1
  rw [h.nap, k.2.2.1] at j
  rw [j, (tan_v h.c1).1 h.ind.le, (tan_v h.c2).1 h.ind2.le, k.1, k.2.1]
  have a := t65
  have b := t95
  refine ⟨by ring, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith [a.1, a.2, b.1, b.2]
example : ∃ (C : ℝ) (U : ℂ), |(|Qm U (Complex.I * (2 * π * 50 : ℝ) * C * U)|) - 5043| < 0.5 := by
  obtain ⟨C, c, U, Ib, h⟩ := ob50; exact ⟨C, U, (p3_jalova h (by have := Real.pi_pos; positivity) c).2.2⟩
/-- pomozno -/
theorem ob_C {f C : ℝ} {U Ib : ℂ} (hf : 0 < f) (h : Obrat (2 * π * f) C U Ib) : 5042.58 / (6.283186 * f * 230 ^ 2) ≤ C ∧ C ≤ 5042.76 / (6.283184 * f * 230 ^ 2) := by
  have p := Real.pi_pos
  have c : C = 6000 * (√(1 - 0.65 ^ 2) / 0.65 - √(1 - 0.95 ^ 2) / 0.95) / (2 * π * f * 230 ^ 2) := by
    rw [eq_div_iff (by positivity), ← (ob h).2.2.1]; ring
  have n : 5042.58 ≤ 6000 * (√(1 - 0.65 ^ 2) / 0.65 - √(1 - 0.95 ^ 2) / 0.95) ∧ 6000 * (√(1 - 0.65 ^ 2) / 0.65 - √(1 - 0.95 ^ 2) / 0.95) ≤ 5042.76 := by
    constructor <;> linarith [t65.1, t65.2, t95.1, t95.2]
  rw [c]
  refine mdl (by norm_num) (by positivity) n (mmn (by positivity) (by norm_num) (mmn (by norm_num) hf.le ?_ (mto f)) (mto _))
  constructor <;> linarith [mpi.1, mpi.2]
/-- trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#p3-kapacitivnost
besedilo: »Kapacitivnost: $\omega U^2 = 314{,}16 \cdot 52900 \approx 1{,}662 \cdot 10^7$, zato $C = 5043 / (1{,}662 \cdot 10^7)\,\mathrm{F} \approx 303\,\mu\mathrm{F}$.« -/
theorem p3_kapacitivnost {C : ℝ} {U Ib : ℂ} (h : Obrat (2 * π * 50) C U Ib) : |2 * π * 50 - 314.16| < 0.005 ∧ (230 : ℝ) ^ 2 = 52900 ∧ |2 * π * 50 * 230 ^ 2 - 1.662 * 10 ^ 7| < 0.0005 * 10 ^ 7 ∧
    |C - 303 * 10 ^ (-6 : ℤ)| < 0.5 * 10 ^ (-6 : ℤ) := by
  have c := ob_C (by norm_num) h
  refine ⟨bl w50 (by norm_num) (by norm_num), by norm_num, ?_, bl c (by norm_num) (by norm_num)⟩
  rw [abs_lt]; constructor <;> linarith [w50.1, w50.2]
example : ∃ C : ℝ, |C - 303 * 10 ^ (-6 : ℤ)| < 0.5 * 10 ^ (-6 : ℤ) := by obtain ⟨C, _, U, Ib, h⟩ := ob50; exact ⟨C, (p3_kapacitivnost h).2.2.2⟩
/-- trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#p3-toka
besedilo: »Tok pred kompenzacijo: $I_1 = 6000 / (230 \cdot 0{,}65) \approx 40{,}13\,\mathrm{A}$; po njej: $I_2 = 6000 / (230 \cdot 0{,}95) \approx 27{,}46\,\mathrm{A}$.« -/
theorem p3_toka {ω C : ℝ} {U Ib : ℂ} (h : Obrat ω C U Ib) : ‖Ib‖ = 6000 / (230 * 0.65) ∧ |‖Ib‖ - 40.13| < 0.005 ∧ ‖Ib + Complex.I * ω * C * U‖ = 6000 / (230 * 0.95) ∧
    |‖Ib + Complex.I * ω * C * U‖ - 27.46| < 0.005 := by
  have k := (ob h).2.2.2
  exact ⟨k.1, by rw [k.1]; norm_num [abs_lt], k.2, by rw [k.2]; norm_num [abs_lt]⟩
example : ∃ Ib : ℂ, |‖Ib‖ - 40.13| < 0.005 := by obtain ⟨C, _, U, Ib, h⟩ := ob50; exact ⟨Ib, (p3_toka h).2.1⟩
/-- trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#p3-izgube
besedilo: »Izgube v dovodu: $P_{\mathrm{v1}} = 40{,}13^2 \cdot 0{,}15 \approx 241{,}6\,\mathrm{W}$, $P_{\mathrm{v2}} = 27{,}46^2 \cdot 0{,}15 \approx 113{,}1\,\mathrm{W}$; razlika $\Delta P_\mathrm{v} \approx 128{,}5\,\mathrm{W}$.« -/
theorem p3_izgube {ω C : ℝ} {U Ib : ℂ} (h : Obrat ω C U Ib) : |‖Ib‖ ^ 2 * 0.15 - 241.6| < 0.05 ∧ |‖Ib + Complex.I * ω * C * U‖ ^ 2 * 0.15 - 113.1| < 0.05 ∧
    |‖Ib‖ ^ 2 * 0.15 - ‖Ib + Complex.I * ω * C * U‖ ^ 2 * 0.15 - 128.5| < 0.05 := by
  have k := (ob h).2.2.2
  rw [k.1, k.2]; norm_num [abs_lt]
example : ∃ Ib : ℂ, |‖Ib‖ ^ 2 * 0.15 - 241.6| < 0.05 := by obtain ⟨C, _, U, Ib, h⟩ := ob50; exact ⟨Ib, (p3_izgube h).1⟩
/-- Letni prihranek v kWh in evrih.
trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#p3-letno
besedilo: »$128{,}5\,\mathrm{W} \cdot 2000\,\mathrm{h} \approx 257\,\mathrm{kWh}$, kar je $257 \cdot 0{,}15 \approx 38{,}6$ evra« -/
theorem p3_letno {ω C : ℝ} {U Ib : ℂ} (h : Obrat ω C U Ib) : |(‖Ib‖ ^ 2 * 0.15 - ‖Ib + Complex.I * ω * C * U‖ ^ 2 * 0.15) * 2000 / 1000 - 257| < 0.5 ∧ |257 * 0.15 - (38.6 : ℝ)| ≤ 0.05 ∧
    |(‖Ib‖ ^ 2 * 0.15 - ‖Ib + Complex.I * ω * C * U‖ ^ 2 * 0.15) * 2000 / 1000 * 0.15 - 38.6| < 0.05 := by
  have k := (ob h).2.2.2
  rw [k.1, k.2]; norm_num [abs_lt, abs_le]
example : ∃ Ib J : ℂ, |(‖Ib‖ ^ 2 * 0.15 - ‖J‖ ^ 2 * 0.15) * 2000 / 1000 - 257| < 0.5 := by obtain ⟨C, _, U, Ib, h⟩ := ob50; exact ⟨Ib, _, (p3_letno h).1⟩
/-- Zadnji korak na cos φ = 1 zahteva še 1972 var (več kot tretjino prejšnjih 5043), tok pa se zmanjša le še za 1,37 A (prej za 12,7 A).
trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#p3-zadnji-del
besedilo: »zadnji del jalove moči zahteva sorazmerno veliko kondenzatorja za majhno zmanjšanje toka« -/
theorem p3_zadnji {ω C : ℝ} {U Ib : ℂ} (h : Obrat ω C U Ib) : 1 / 3 * (Qm U Ib - Qm U (Ib + Complex.I * ω * C * U)) < Qm U (Ib + Complex.I * ω * C * U) ∧ |6000 / 230 - (26.09 : ℝ)| < 0.005 ∧
    ‖Ib + Complex.I * ω * C * U‖ - 6000 / 230 < 1.4 ∧ 12.6 < ‖Ib‖ - ‖Ib + Complex.I * ω * C * U‖ := by
  have k := ob h
  rw [k.2.2.2.1, k.2.2.2.2, k.1, k.2.1]
  exact ⟨by linarith [t65.1, t65.2, t95.1, t95.2], by norm_num [abs_lt], by norm_num, by norm_num⟩
example : ∃ Ib J : ℂ, 12.6 < ‖Ib‖ - ‖J‖ := by obtain ⟨C, _, U, Ib, h⟩ := ob50; exact ⟨Ib, _, (p3_zadnji h).2.2.2⟩
/-- trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#p3-odgovor
besedilo: »potrebujemo približno $303\,\mu\mathrm{F}$; izgube v dovodu padejo za okoli $129\,\mathrm{W}$, kar na leto prihrani okoli $257\,\mathrm{kWh}$ oziroma $39$ evrov« -/
theorem p3_odgovor {C : ℝ} {U Ib : ℂ} (h : Obrat (2 * π * 50) C U Ib) : |C - 303 * 10 ^ (-6 : ℤ)| < 0.5 * 10 ^ (-6 : ℤ) ∧
    |‖Ib‖ ^ 2 * 0.15 - ‖Ib + Complex.I * (2 * π * 50 : ℝ) * C * U‖ ^ 2 * 0.15 - 129| < 0.5 ∧
      |(‖Ib‖ ^ 2 * 0.15 - ‖Ib + Complex.I * (2 * π * 50 : ℝ) * C * U‖ ^ 2 * 0.15) * 2000 / 1000 - 257| < 0.5 ∧
        |(‖Ib‖ ^ 2 * 0.15 - ‖Ib + Complex.I * (2 * π * 50 : ℝ) * C * U‖ ^ 2 * 0.15) * 2000 / 1000 * 0.15 - 39| < 0.5 := by
  refine ⟨(p3_kapacitivnost h).2.2.2, ?_⟩
  have k := (ob h).2.2.2
  rw [k.1, k.2]; norm_num [abs_lt]
example : ∃ C : ℝ, |C - 303 * 10 ^ (-6 : ℤ)| < 0.5 * 10 ^ (-6 : ℤ) := by obtain ⟨C, _, U, Ib, h⟩ := ob50; exact ⟨C, (p3_odgovor h).1⟩

/-! ## Primer 4: samo čisti upor -/
/-- Izpeljanka: vir in breme sta v krogu, breme je čisti upor r.
pomozno -/
theorem odv_pbr {Ug Rg Xg r : ℝ} (hg : 0 < Rg) (hr : 0 < r) : HasDerivAt (fun R => Ug ^ 2 * R / ((Rg + R) ^ 2 + Xg ^ 2))
    (Ug ^ 2 * ((Rg + r) ^ 2 + Xg ^ 2 - 2 * r * (Rg + r)) / ((Rg + r) ^ 2 + Xg ^ 2) ^ 2) r := by
  have n : (Rg + r) ^ 2 + Xg ^ 2 ≠ 0 := by positivity
  have a : HasDerivAt (fun R => Ug ^ 2 * R) (Ug ^ 2) r := by simpa using (hasDerivAt_id r).const_mul (Ug ^ 2)
  have b : HasDerivAt (fun R => (Rg + R) ^ 2 + Xg ^ 2) (2 * (Rg + r)) r := by simpa using (((hasDerivAt_id r).const_add Rg).pow 2).add_const (Xg ^ 2)
  convert a.div b n using 1; ring
/-- pomozno -/
theorem pogoj {Rg Xg r : ℝ} (hr : 0 < r) : (Rg + r) ^ 2 + Xg ^ 2 - 2 * r * (Rg + r) = Rg ^ 2 + Xg ^ 2 - r ^ 2 ∧ ((Rg + r) ^ 2 + Xg ^ 2 - 2 * r * (Rg + r) = 0 ↔ r = √(Rg ^ 2 + Xg ^ 2)) := by
  have e : (Rg + r) ^ 2 + Xg ^ 2 - 2 * r * (Rg + r) = Rg ^ 2 + Xg ^ 2 - r ^ 2 := by ring
  refine ⟨e, ?_⟩
  rw [e, sub_eq_zero, eq_comm (a := r), Real.sqrt_eq_iff_mul_self_eq (by positivity) hr.le, ← sq]
/-- Moč čistega upora v krogu z virom in pogoj dP/dR_L = 0.
trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#obrazec-upora
besedilo: »$P = \dfrac{U_g^2 R_\mathrm{L}}{(R_g + R_\mathrm{L})^2 + X_g^2}$, $\dfrac{\mathrm{d} P}{\mathrm{d} R_\mathrm{L}} = 0$« -/
theorem obrazec_upora {Rg Xg R : ℝ} {Ug Ik : ℂ} (hU : Ug ≠ 0) (hg : 0 < Rg) (hR : 0 < R) (h : Ug = (((Rg : ℂ) + Complex.I * Xg) + (R : ℂ)) * Ik) :
    Pm ((R : ℂ) * Ik) Ik = ‖Ug‖ ^ 2 * R / ((Rg + R) ^ 2 + Xg ^ 2) ∧ ∀ r, 0 < r → (HasDerivAt (fun R => ‖Ug‖ ^ 2 * R / ((Rg + R) ^ 2 + Xg ^ 2)) 0 r ↔ r = √(Rg ^ 2 + Xg ^ 2)) := by
  have a := (moc_br (Ug := Ug) (Ik := Ik) (Xg := Xg) (X := 0) hg hR (by rw [h]; simp)).2.2
  rw [Complex.ofReal_zero, mul_zero, add_zero, Pbr, add_zero] at a
  refine ⟨a, fun r hr => ?_⟩
  have d := odv_pbr (Ug := ‖Ug‖) (Xg := Xg) hg hr
  have n := norm_pos_iff.2 hU
  rw [← (pogoj (Rg := Rg) (Xg := Xg) hr).2]; constructor
  · intro k
    have := d.unique k
    rw [div_eq_zero_iff] at this
    exact (mul_eq_zero.1 (this.resolve_right (by positivity))).resolve_left (by positivity)
  · intro k; rw [k, mul_zero, zero_div] at d; exact d
example := obrazec_upora (Rg := 1) (Xg := 0) (R := 1) (Ug := 2) (Ik := 1) two_ne_zero one_pos one_pos (by norm_num)
example := (obrazec_upora (Rg := 1) (Xg := 0) (R := 1) (Ug := 2) (Ik := 1) two_ne_zero one_pos one_pos (by norm_num)).2 1 one_pos
/-- pomozno -/
theorem upor_maks {Ug Rg Xg R : ℝ} (hU : 0 < Ug) (hg : 0 < Rg) (hR : 0 < R) : Pbr Ug Rg Xg R 0 ≤ Pbr Ug Rg Xg (√(Rg ^ 2 + Xg ^ 2)) 0 ∧
    (Pbr Ug Rg Xg R 0 = Pbr Ug Rg Xg (√(Rg ^ 2 + Xg ^ 2)) 0 ↔ R = √(Rg ^ 2 + Xg ^ 2)) := by
  have z : 0 < √(Rg ^ 2 + Xg ^ 2) := by positivity
  have s := Real.sq_sqrt (show 0 ≤ Rg ^ 2 + Xg ^ 2 by positivity)
  generalize √(Rg ^ 2 + Xg ^ 2) = Z at z s
  have a : 0 < (Rg + R) ^ 2 + Xg ^ 2 := by positivity
  have b : 0 < (Rg + Z) ^ 2 + Xg ^ 2 := by positivity
  have e : Pbr Ug Rg Xg Z 0 - Pbr Ug Rg Xg R 0 = Ug ^ 2 * (Z * (R - Z) ^ 2) / (((Rg + Z) ^ 2 + Xg ^ 2) * ((Rg + R) ^ 2 + Xg ^ 2)) := by
    rw [Pbr, Pbr, add_zero]; field_simp; linear_combination (R - Z) * s
  refine ⟨by have : 0 ≤ Ug ^ 2 * (Z * (R - Z) ^ 2) / (((Rg + Z) ^ 2 + Xg ^ 2) * ((Rg + R) ^ 2 + Xg ^ 2)) := by positivity
             linarith, fun h => ?_, fun h => by rw [h]⟩
  rw [h, sub_self, eq_comm, div_eq_zero_iff] at e
  have k := (mul_eq_zero.1 ((mul_eq_zero.1 (e.resolve_right (by positivity))).resolve_left (by positivity))).resolve_left z.ne'
  linarith [pow_eq_zero_iff (two_ne_zero) |>.1 k]
/-- pomozno -/
theorem z10 : √(6 ^ 2 + 8 ^ 2) = (10 : ℝ) := kor 10 (by norm_num) (by norm_num)
/-- Pogoj za ekstrem da R_L = 10; tam je moč res največja.
trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#p4-pogoj
besedilo: »Odvod števca in imenovalca da pogoj $(R_g + R_\mathrm{L})^2 + X_g^2 - 2R_\mathrm{L}(R_g + R_\mathrm{L}) = 0$, torej $R_\mathrm{L}^2 = R_g^2 + X_g^2$ in $R_\mathrm{L} = \lvert\underline Z_g\rvert = 10\,\Omega$.« -/
theorem p4_pogoj : (∀ r : ℝ, 0 < r → ((6 + r) ^ 2 + 8 ^ 2 - 2 * r * (6 + r) = 0 ↔ r ^ 2 = 6 ^ 2 + 8 ^ 2) ∧ ((6 + r) ^ 2 + 8 ^ 2 - 2 * r * (6 + r) = 0 ↔ r = √(6 ^ 2 + 8 ^ 2))) ∧ √(6 ^ 2 + 8 ^ 2) = (10 : ℝ) ∧
    ‖((6 : ℝ) : ℂ) + Complex.I * ((8 : ℝ) : ℂ)‖ = 10 ∧ ∀ R, 0 < R → Pbr 12 6 8 R 0 ≤ Pbr 12 6 8 10 0 ∧ (Pbr 12 6 8 R 0 = Pbr 12 6 8 10 0 ↔ R = 10) := by
  refine ⟨fun r hr => ⟨by constructor <;> intro h <;> linarith, (pogoj hr).2⟩, z10, by rw [norm_ab, z10], fun R hR => ?_⟩
  have := upor_maks (Ug := 12) (Rg := 6) (Xg := 8) (by norm_num) (by norm_num) hR
  rwa [z10] at this
example := p4_pogoj.1 1 one_pos
example := p4_pogoj.2.2.2 1 one_pos
/-- pomozno -/
theorem z17 : 17.8885 ≤ √(16 ^ 2 + 8 ^ 2) ∧ √(16 ^ 2 + 8 ^ 2) ≤ (17.8886 : ℝ) := mkr _ _ (mto _) (by norm_num) (by norm_num) (by norm_num)
/-- trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#p4-impedanca
besedilo: »Celotna impedanca kroga je $(16 + \mathrm{j} 8)\,\Omega$, njena velikost $\sqrt{16^2 + 8^2} \approx 17{,}89\,\Omega$.« -/
theorem p4_impedanca : (((6 : ℝ) : ℂ) + Complex.I * ((8 : ℝ) : ℂ)) + 10 = ((16 : ℝ) : ℂ) + Complex.I * ((8 : ℝ) : ℂ) ∧ ‖((16 : ℝ) : ℂ) + Complex.I * ((8 : ℝ) : ℂ)‖ = √(16 ^ 2 + 8 ^ 2) ∧
    |√(16 ^ 2 + 8 ^ 2) - (17.89 : ℝ)| < 0.005 := ⟨by push_cast; ring, norm_ab _ _, bl z17 (by norm_num) (by norm_num)⟩
/-- Tok in moč pri najboljšem uporu; 4,5 W je natančno.
trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#p4-moc
besedilo: »$I = 12 / 17{,}89 \approx 0{,}671\,\mathrm{A}$, $P = 0{,}671^2 \cdot 10 \approx 4{,}5\,\mathrm{W}$. To je $75\,\%$ največje moči $6\,\mathrm{W}$: brez kompenzacije reaktance vira breme ne dobi vse moči.« -/
theorem p4_moc {Ug Ik : ℂ} (hU : ‖Ug‖ = 12) (h : Ug = (((16 : ℝ) : ℂ) + Complex.I * ((8 : ℝ) : ℂ)) * Ik) : ‖Ik‖ = 12 / √(16 ^ 2 + 8 ^ 2) ∧ |‖Ik‖ - 0.671| < 0.0005 ∧ ‖Ik‖ ^ 2 * 10 = 4.5 ∧
    |0.671 ^ 2 * 10 - (4.5 : ℝ)| < 0.05 ∧ (4.5 : ℝ) / 6 = 0.75 := by
  have b := (breme (by norm_num) h).1
  rw [hU] at b
  refine ⟨b, ?_, ?_, by norm_num [abs_lt], by norm_num⟩
  · rw [b]; exact bl (mdl (by norm_num) (by norm_num) (mto (12 : ℝ)) z17) (by norm_num) (by norm_num)
  · rw [b, div_pow, Real.sq_sqrt (by norm_num)]; norm_num
example := p4_moc (Ug := 12) (by simp) (br_je (by norm_num) 8 12)

/-! ## Pogoste napake -/
/-- Vsota velikosti tokov iz Primera 2 je 19,81, tok v dovodu pa 18,01; P in Q se seštejeta.
trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#napaka-sestevanje
besedilo: »Pri Primeru 2 bi vsota tokov dala $19{,}81\,\mathrm{A}$ namesto $18{,}01\,\mathrm{A}$. Seštevamo $P$ in $Q$ (ali kompleksne moči), nikoli $S$ ali velikosti tokov bremen z različnimi koti.« -/
theorem napaka_sestevanje {U I₁ I₂ I₃ : ℂ} (h : Tri U I₁ I₂ I₃) : |‖I₁‖ + ‖I₂‖ + ‖I₃‖ - 19.81| < 0.005 ∧ |‖I₁ + I₂ + I₃‖ - 18.01| < 0.005 ∧
    Pm U (I₁ + I₂ + I₃) = Pm U I₁ + Pm U I₂ + Pm U I₃ ∧ Qm U (I₁ + I₂ + I₃) = Qm U I₁ + Qm U I₂ + Qm U I₃ ∧ ‖U‖ * ‖I₁ + I₂ + I₃‖ < ‖U‖ * ‖I₁‖ + ‖U‖ * ‖I₂‖ + ‖U‖ * ‖I₃‖ := by
  have k := p2_kontrola h
  have n := navidezne (U := U) (I₁ := I₁ + I₂) (I₂ := I₃)
  have m := navidezne (U := U) (I₁ := I₁) (I₂ := I₂)
  refine ⟨k.2.2.2.1, (p2_tok h).2.1, by rw [n.1, m.1], by rw [n.2.1, m.2.1], ?_⟩
  rw [← mul_add, ← mul_add]; exact mul_lt_mul_of_pos_left k.2.2.2.2 (by rw [h.nap]; norm_num)
example : ∃ I₁ I₂ I₃ : ℂ, |‖I₁‖ + ‖I₂‖ + ‖I₃‖ - 19.81| < 0.005 := by obtain ⟨U, I₁, I₂, I₃, h⟩ := tri_je; exact ⟨I₁, I₂, I₃, (napaka_sestevanje h).1⟩
/-- Zmnožek brez konjugacije ima kot α + β; pri U = 1, I = −j (tuljava, Q = 1) ima imaginarni del −1, pri U = I = 1 + j pa Q = 0 in imaginarni del 2.
trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#napaka-konjugacija
besedilo: »$\underline U\,\underline I$ ima kot vsote kotov, ne razlike, zato da napačen predznak in velikost $Q$. Pravilno je $\underline S = \underline U\,\underline I^{*}$.« -/
theorem napaka_konjugacija (u i a b : ℝ) : (u * Complex.exp (Complex.I * a)) * (i * Complex.exp (Complex.I * b)) = ((u * i : ℝ) : ℂ) * Complex.exp (Complex.I * (a + b : ℝ)) ∧
    (u * Complex.exp (Complex.I * a)) * (starRingEnd ℂ) (i * Complex.exp (Complex.I * b)) = ((u * i : ℝ) : ℂ) * Complex.exp (Complex.I * (a - b : ℝ)) ∧
      Qm 1 (-Complex.I) = 1 ∧ ((1 : ℂ) * -Complex.I).im = -1 ∧ Qm (1 + Complex.I) (1 + Complex.I) = 0 ∧ ((1 + Complex.I) * (1 + Complex.I)).im = 2 := by
  have q : ∀ U Ik : ℂ, Qm U Ik = (U * (starRingEnd ℂ) Ik).im := fun U Ik => by rw [kompl, im_ab]
  refine ⟨?_, ?_, by rw [q]; simp, by simp, by rw [q, Complex.mul_conj]; exact Complex.ofReal_im _, by simp; norm_num⟩
  · rw [show Complex.I * ((a + b : ℝ) : ℂ) = Complex.I * a + Complex.I * b by push_cast; ring, Complex.exp_add]; push_cast; ring
  · rw [map_mul, Complex.conj_ofReal, ← Complex.exp_conj, map_mul, Complex.conj_I, Complex.conj_ofReal,
      show Complex.I * ((a - b : ℝ) : ℂ) = Complex.I * a + -Complex.I * b by push_cast; ring, Complex.exp_add]; push_cast; ring
/-- Pri isti delovni moči in napetosti večja velikost Q pomeni večji tok in večje izgube v vodu; povprečje nihajočega dela je nič.
trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#jalova-ni-izguba
besedilo: »Škoduje posredno: poveča tok in s tem izgube $I^2R$ v vodih.« -/
theorem jalova_ni_izguba {U I₁ I₂ : ℂ} {Rv : ℝ} (hU : U ≠ 0) (hR : 0 < Rv) (hP : Pm U I₁ = Pm U I₂) (hQ : |Qm U I₁| < |Qm U I₂|) : ‖I₁‖ < ‖I₂‖ ∧ ‖I₁‖ ^ 2 * Rv < ‖I₂‖ ^ 2 * Rv := by
  have a := trik U I₁
  have b := trik U I₂
  have q := sq_lt_sq.2 hQ
  rw [hP] at a
  have n := norm_pos_iff.2 hU
  have l : ‖I₁‖ < ‖I₂‖ := lt_of_mul_lt_mul_left (lt_of_pow_lt_pow_left₀ 2 (by positivity) (by linarith)) n.le
  exact ⟨l, mul_lt_mul_of_pos_right (pow_lt_pow_left₀ l (norm_nonneg _) two_ne_zero) hR⟩
example := jalova_ni_izguba (U := 1) (I₁ := 1) (I₂ := 1 - Complex.I) (Rv := 1) one_ne_zero one_pos
  (by have := congrArg Complex.re (kompl 1 1); have k := congrArg Complex.re (kompl 1 (1 - Complex.I)); rw [re_ab] at this k; rw [← this, ← k]; simp)
  (by have := congrArg Complex.im (kompl 1 1); have k := congrArg Complex.im (kompl 1 (1 - Complex.I)); rw [im_ab] at this k; rw [← this, ← k]; simp)
/-- Pri X_g ≠ 0 upor R_L = R_g ne da največje moči in teče manjši tok kot pri izničeni reaktanci; prosto breme: Z_g*, sam upor: |Z_g|.
trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#napaka-prilagoditev
besedilo: »Brez izničenja reaktance je tok premajhen. Pri prostem bremenu velja $\underline Z_\mathrm{L} = \underline Z_g^{*}$, pri samem uporu pa $R_\mathrm{L} = \lvert\underline Z_g\rvert$.« -/
theorem napaka_prilagoditev {Ug Rg Xg : ℝ} (hU : 0 < Ug) (hg : 0 < Rg) (hX : Xg ≠ 0) : Ug / √((Rg + Rg) ^ 2 + (Xg + 0) ^ 2) < Ug / √((Rg + Rg) ^ 2 + (Xg + -Xg) ^ 2) ∧
    Pbr Ug Rg Xg Rg 0 < Ug ^ 2 / (4 * Rg) ∧ Pbr Ug Rg Xg Rg 0 < Pbr Ug Rg Xg (√(Rg ^ 2 + Xg ^ 2)) 0 ∧
      (∀ R X, 0 < R → (Pbr Ug Rg Xg R X = Ug ^ 2 / (4 * Rg) ↔ (R : ℂ) + Complex.I * X = (starRingEnd ℂ) ((Rg : ℂ) + Complex.I * Xg))) ∧
        ∀ R, 0 < R → Pbr Ug Rg Xg R 0 ≤ Pbr Ug Rg Xg (√(Rg ^ 2 + Xg ^ 2)) 0 := by
  have p := sq_pos_of_ne_zero hX
  have m := maks (Xg := Xg) (X := 0) hU hg hg
  have n := upor_maks (Xg := Xg) hU hg hg
  refine ⟨?_, lt_of_le_of_ne m.1 fun h => hX (by linarith [(m.2.1 h).2]), lt_of_le_of_ne n.1 fun h => ?_, fun R X hR => by rw [konj_iff]; exact (maks hU hg hR).2, fun R hR => (upor_maks hU hg hR).1⟩
  · rw [add_neg_cancel, add_zero]
    exact div_lt_div_of_pos_left hU (by positivity) (Real.sqrt_lt_sqrt (by positivity) (by linarith))
  · have k := n.2.1 h
    have := Real.sq_sqrt (show 0 ≤ Rg ^ 2 + Xg ^ 2 by positivity)
    rw [← k] at this; linarith
example := napaka_prilagoditev one_pos one_pos one_ne_zero
example := (napaka_prilagoditev one_pos one_pos one_ne_zero).2.2.2.1 1 1 one_pos

/-! ## Povzetek -/
/-- trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#povzetek-trenutna
besedilo: »Trenutna moč niha z $2\omega$: $p = UI\cos\varphi(1 + \cos 2\omega t) + UI\sin\varphi\sin 2\omega t$.« -/
theorem povzetek_trenutna {ω : ℝ} (U Ik φ : ℝ) (hω : 0 < ω) : (∀ t, ptr U Ik ω φ t = U * Ik * cos φ * (1 + cos (2 * ω * t)) + U * Ik * sin φ * sin (2 * ω * t)) ∧
    ∀ t, ptr U Ik ω φ (t + 2 * π / (2 * ω)) = ptr U Ik ω φ t := by
  refine ⟨razstavljena_moc _ _ _ _, fun t => ?_⟩
  rw [trenutna_moc, trenutna_moc, show 2 * ω * (t + 2 * π / (2 * ω)) - φ = 2 * ω * t - φ + 2 * π by field_simp; ring, Real.cos_add_two_pi]
example := povzetek_trenutna 1 1 1 one_pos
/-- trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#povzetek-moci
besedilo: »$P = UI\cos\varphi$ (W), $Q = UI\sin\varphi$ (var), $S = UI$ (VA), $S^2 = P^2 + Q^2$, $\lambda = \cos\varphi$.« -/
theorem povzetek_moci {ω U Ik φ P Q S : ℝ} (hω : 0 < ω) (hS : S = U * Ik) (hP : P = pov (2 * π / ω) (ptr U Ik ω φ)) (hQ : Q = ptr U Ik ω φ (π / (4 * ω)) - P) (h : S ≠ 0) :
    P = U * Ik * cos φ ∧ Q = U * Ik * sin φ ∧ S ^ 2 = P ^ 2 + Q ^ 2 ∧ P / S = cos φ := by
  have p : P = U * Ik * cos φ := by rw [hP, delovna_moc _ _ _ hω]
  have q : Q = U * Ik * sin φ := by
    rw [hQ, p, razstavljena_moc, show 2 * ω * (π / (4 * ω)) = π / 2 by field_simp; ring, Real.cos_pi_div_two, Real.sin_pi_div_two]; ring
  exact ⟨p, q, trikotnik_moci p q hS, by rw [p, ← hS, mul_div_cancel_left₀ _ h]⟩
example := povzetek_moci (φ := 1) one_pos (S := 1) (U := 1) (Ik := 1) (by norm_num) rfl rfl one_ne_zero
/-- trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#povzetek-kompleksna
besedilo: »Kompleksna moč $\underline S = \underline U\,\underline I^{*} = P + \mathrm{j}Q = I^2\underline Z$.« -/
theorem povzetek_kompleksna {R X : ℝ} {U Ik : ℂ} (h : U = ((R : ℂ) + Complex.I * (X : ℂ)) * Ik) : U * (starRingEnd ℂ) Ik = (Pm U Ik : ℂ) + Complex.I * (Qm U Ik : ℂ) ∧
    U * (starRingEnd ℂ) Ik = ((‖Ik‖ ^ 2 : ℝ) : ℂ) * ((R : ℂ) + Complex.I * (X : ℂ)) :=
  ⟨kompl _ _, by nth_rw 1 [h]; rw [mul_assoc, Complex.mul_conj']; push_cast; ring⟩
example := povzetek_kompleksna (R := 1) (X := 1) (Ik := 1) rfl
/-- trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#povzetek-boucherot
besedilo: »Boucherot: $P$ in $Q$ se ohranjata in seštevata ločeno; $S$ se ne sešteva.« -/
theorem povzetek_boucherot {N E : Type} [Fintype N] [DecidableEq N] [Fintype E] [DecidableEq E] (s t : E → N) (v : N → ℂ) (u i : E → ℂ) (V : Finset E)
    (hu : ∀ e, u e = v (s e) - v (t e)) (hi : ∀ n, ∑ e with s e = n, i e = ∑ e with t e = n, i e) :
    ∑ e ∈ V, -Pm (u e) (i e) = ∑ e ∈ Vᶜ, Pm (u e) (i e) ∧ ∑ e ∈ V, -Qm (u e) (i e) = ∑ e ∈ Vᶜ, Qm (u e) (i e) ∧
      ∃ U I₃ I₄ : ℂ, ‖U‖ * ‖I₃ + I₄‖ ≠ ‖U‖ * ‖I₃‖ + ‖U‖ * ‖I₄‖ :=
  ⟨(boucherot s t v u i V hu hi).2.1, (boucherot s t v u i V hu hi).2.2, 1, (navidezne (U := 0) (I₁ := 0) (I₂ := 0)).2.2.2.2⟩
example := povzetek_boucherot (![0, 1]) (![1, 0]) (![1, 0]) _ (fun _ => 1) {1} (fun _ => rfl) zanka2
/-- Do tan φ₂ ≥ 0 (Q ostane ≥ 0) tok in izgube padejo.
trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#povzetek-kompenzacija
besedilo: »Kompenzacija z vzporednim kondenzatorjem: $\lvert Q_C\rvert = P(\tan\varphi_1 - \tan\varphi_2)$, $C = \lvert Q_C\rvert / (\omega U^2)$; tok in izgube padejo.« -/
theorem povzetek_kompenzacija {U Ib : ℂ} {ω C Rv : ℝ} (φ₂ : ℝ) (hω : 0 < ω) (hC : 0 < C) (hU : U ≠ 0) (hP : 0 < Pm U Ib) (hR : 0 < Rv) (h2 : 0 ≤ tan φ₂)
    (h : Qm U (Ib + Complex.I * ω * C * U) = Pm U Ib * tan φ₂) : |Qm U (Complex.I * ω * C * U)| = Pm U Ib * (tan (fi U Ib) - tan φ₂) ∧ C = |Qm U (Complex.I * ω * C * U)| / (ω * ‖U‖ ^ 2) ∧
      ‖Ib + Complex.I * ω * C * U‖ < ‖Ib‖ ∧ ‖Ib + Complex.I * ω * C * U‖ ^ 2 * Rv < ‖Ib‖ ^ 2 * Rv := by
  have j := jalova_kondenzatorja φ₂ hω hC hP
  have n := norm_pos_iff.2 hU
  have k := kompen (U := U) (Ib := Ib) ω C
  have q : 0 < ω * C * ‖U‖ ^ 2 := by positivity
  have w : 0 ≤ Qm U (Ib + Complex.I * ω * C * U) := by rw [h]; positivity
  exact ⟨j.2.1 h, by rw [j.1]; field_simp, jalova_ni_izguba hU hR k.1 (by rw [abs_of_nonneg w, abs_of_nonneg (by linarith [k.2])]; linarith [k.2])⟩
/-- pomozno -/
theorem n2v : ‖((1 : ℝ) : ℂ) + Complex.I * ((1 : ℝ) : ℂ)‖ ^ 2 = 2 := by rw [norm_ab, Real.sq_sqrt (by norm_num)]; norm_num
example := povzetek_kompenzacija (Ib := 1) (ω := 1) (C := 1 / 2) (Rv := 1) 0 one_pos (by norm_num) (z_ne (R := 1) (X := 1) one_pos) (by rw [(b1 1 one_pos).1]; exact one_pos) one_pos (by simp)
  (by rw [(kompen _ _).2, n2v, (b1 1 one_pos).2.1, Real.tan_zero]; norm_num)
/-- trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#povzetek-prenos
besedilo: »Največji prenos moči: $\underline Z_\mathrm{L} = \underline Z_g^{*}$, $P_\mathrm{max} = U_g^2/(4R_g)$; samo upor: $R_\mathrm{L} = \lvert\underline Z_g\rvert$.« -/
theorem povzetek_prenos {Ug Rg Xg : ℝ} (hU : 0 < Ug) (hg : 0 < Rg) : IsGreatest {P | ∃ R X, 0 < R ∧ P = Pbr Ug Rg Xg R X} (Ug ^ 2 / (4 * Rg)) ∧
    (∀ R X, 0 < R → (Pbr Ug Rg Xg R X = Ug ^ 2 / (4 * Rg) ↔ (R : ℂ) + Complex.I * X = (starRingEnd ℂ) ((Rg : ℂ) + Complex.I * Xg))) ∧
      IsGreatest {P | ∃ R, 0 < R ∧ P = Pbr Ug Rg Xg R 0} (Pbr Ug Rg Xg ‖(Rg : ℂ) + Complex.I * Xg‖ 0) := by
  refine ⟨najvecja_moc hU hg, fun R X hR => by rw [konj_iff]; exact (maks hU hg hR).2, ?_⟩
  rw [norm_ab]
  exact ⟨⟨_, by positivity, rfl⟩, fun _ ⟨_, hR, h⟩ => h ▸ (upor_maks hU hg hR).1⟩
example := povzetek_prenos (Xg := 1) one_pos one_pos
example := (povzetek_prenos (Xg := 1) one_pos one_pos).2.1 1 1 one_pos

/-! ## Naloga 1: dve bremeni in vod -/
/-- Bremeni Z₁ = 10 + j15 in Z₂ = 20 na napetosti U = 230, vod 0,5 + j0,4, tok v vodu Ik, vir Ug. -/
structure Vod (U I₁ I₂ Ik Ug : ℂ) : Prop where
  nap : U = ((230 : ℝ) : ℂ)
  b1 : U = (((10 : ℝ) : ℂ) + Complex.I * ((15 : ℝ) : ℂ)) * I₁
  b2 : U = ((20 : ℝ) : ℂ) * I₂
  tok : Ik = I₁ + I₂
  vir : Ug = U + Ik * (((0.5 : ℝ) : ℂ) + Complex.I * ((0.4 : ℝ) : ℂ))
/-- pomozno -/
theorem enak {a b c d : ℝ} (h1 : a = c) (h2 : b = d) : (a : ℂ) + Complex.I * (b : ℂ) = (c : ℂ) + Complex.I * (d : ℂ) := by rw [h1, h2]
/-- Zmnožek dveh kompleksnih števil v obliki a + jb.
pomozno -/
theorem zmn (a b c d : ℝ) : ((a : ℂ) + Complex.I * (b : ℂ)) * ((c : ℂ) + Complex.I * (d : ℂ)) = ((a * c - b * d : ℝ) : ℂ) + Complex.I * ((a * d + b * c : ℝ) : ℂ) := by
  push_cast; linear_combination ((b : ℂ) * d) * Complex.I_sq
/-- pomozno -/
theorem moc_ab {a b c d : ℝ} {U Ik : ℂ} (h : U = (a : ℂ) + Complex.I * (b : ℂ)) (k : Ik = (c : ℂ) + Complex.I * (d : ℂ)) : Pm U Ik = a * c + b * d ∧ Qm U Ik = b * c - a * d := by
  have e : (starRingEnd ℂ) Ik = ((c : ℝ) : ℂ) + Complex.I * ((-d : ℝ) : ℂ) := by rw [k]; simp
  have s := kompl U Ik
  rw [e, h, zmn] at s
  have r := congrArg Complex.re s
  have i := congrArg Complex.im s
  rw [re_ab, re_ab] at r
  rw [im_ab, im_ab] at i
  rw [h]; exact ⟨by rw [← r]; ring, by rw [← i]; ring⟩
/-- Natančne vrednosti tokov in napetosti vira.
pomozno -/
theorem vod {U I₁ I₂ Ik Ug : ℂ} (h : Vod U I₁ I₂ Ik Ug) : I₁ = ((92 / 13 : ℝ) : ℂ) + Complex.I * ((-(138 / 13) : ℝ) : ℂ) ∧ I₂ = ((11.5 : ℝ) : ℂ) ∧
    Ik = ((483 / 26 : ℝ) : ℂ) + Complex.I * ((-(138 / 13) : ℝ) : ℂ) ∧ Ug = ((230 + 483 / 52 + 276 / 65 : ℝ) : ℂ) + Complex.I * ((483 / 65 - 69 / 13 : ℝ) : ℂ) := by
  have a : I₁ = ((92 / 13 : ℝ) : ℂ) + Complex.I * ((-(138 / 13) : ℝ) : ℂ) := by
    refine mul_left_cancel₀ (z_ne (R := 10) (X := 15) (by norm_num)) ?_
    rw [← h.b1, h.nap, zmn, show (10 : ℝ) * (92 / 13) - 15 * -(138 / 13) = 230 by norm_num, show (10 : ℝ) * -(138 / 13) + 15 * (92 / 13) = 0 by norm_num]; simp
  have b : I₂ = ((11.5 : ℝ) : ℂ) := by
    refine mul_left_cancel₀ (show ((20 : ℝ) : ℂ) ≠ 0 by norm_num) ?_
    rw [← h.b2, h.nap, ← Complex.ofReal_mul]; norm_num
  have c : Ik = ((483 / 26 : ℝ) : ℂ) + Complex.I * ((-(138 / 13) : ℝ) : ℂ) := by
    rw [h.tok, a, b, show (483 / 26 : ℝ) = 92 / 13 + 11.5 by norm_num, Complex.ofReal_add]; ring
  refine ⟨a, b, c, ?_⟩
  rw [h.vir, c, zmn, h.nap, ← add_assoc, ← Complex.ofReal_add]; exact enak (by norm_num) (by norm_num)
/-- pomozno -/
theorem vod_je : ∃ U I₁ I₂ Ik Ug : ℂ, Vod U I₁ I₂ Ik Ug :=
  ⟨_, _, ((11.5 : ℝ) : ℂ), _, _, rfl, br_je (by norm_num) 15 _, by rw [← Complex.ofReal_mul]; norm_num, rfl, rfl⟩
/-- trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#n1-toka
besedilo: »Napetost bremen vzamemo za referenco, $\underline U = 230\,\mathrm{V}$. Tok skozi $\underline Z_1$: $\underline I_1 = 230 / (10 + \mathrm{j} 15) \approx (7{,}077 - \mathrm{j} 10{,}615)\,\mathrm A$, velikost $12{,}76\,\mathrm{A}$. Tok skozi $\underline Z_2$: $\underline I_2 = 11{,}5\,\mathrm{A}$.« -/
theorem n1_toka {U I₁ I₂ Ik Ug : ℂ} (h : Vod U I₁ I₂ Ik Ug) : |I₁.re - 7.077| < 0.0005 ∧ |I₁.im - -10.615| < 0.0005 ∧ |‖I₁‖ - 12.76| < 0.005 ∧ I₂ = ((11.5 : ℝ) : ℂ) := by
  have k := vod h
  refine ⟨?_, ?_, ?_, k.2.1⟩
  · rw [k.1, re_ab]; norm_num [abs_lt]
  · rw [k.1, im_ab]; norm_num [abs_lt]
  · rw [k.1, norm_ab]; exact bl (mkr 12.757 12.759 (mto _) (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num)
example : ∃ I₁ : ℂ, |‖I₁‖ - 12.76| < 0.005 := by obtain ⟨U, I₁, I₂, Ik, Ug, h⟩ := vod_je; exact ⟨I₁, (n1_toka h).2.2.1⟩
/-- trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#n1-tok-voda
besedilo: »Tok v vodu: $\underline I = \underline I_1 + \underline I_2 \approx (18{,}577 - \mathrm{j} 10{,}615)\,\mathrm{A}$, velikost $21{,}40\,\mathrm{A}$.« -/
theorem n1_tok_voda {U I₁ I₂ Ik Ug : ℂ} (h : Vod U I₁ I₂ Ik Ug) : Ik = I₁ + I₂ ∧ |Ik.re - 18.577| < 0.0005 ∧ |Ik.im - -10.615| < 0.0005 ∧ |‖Ik‖ - 21.40| < 0.005 := by
  have k := (vod h).2.2.1
  refine ⟨h.tok, ?_, ?_, ?_⟩
  · rw [k, re_ab]; norm_num [abs_lt]
  · rw [k, im_ab]; norm_num [abs_lt]
  · rw [k, norm_ab]; exact bl (mkr 21.3955 21.397 (mto _) (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num)
example : ∃ Ik : ℂ, |‖Ik‖ - 21.40| < 0.005 := by obtain ⟨U, I₁, I₂, Ik, Ug, h⟩ := vod_je; exact ⟨Ik, (n1_tok_voda h).2.2.2⟩
/-- Moči bremen in voda (napetost na vodu je Ug − U).
pomozno -/
theorem vod_moci {U I₁ I₂ Ik Ug : ℂ} (h : Vod U I₁ I₂ Ik Ug) : Pm U I₁ = 21160 / 13 ∧ Qm U I₁ = 31740 / 13 ∧ Pm U I₂ = 2645 ∧ Qm U I₂ = 0 ∧ Pm (Ug - U) Ik = (483 ^ 2 + 276 ^ 2) / 1352 ∧
    Qm (Ug - U) Ik = (483 ^ 2 + 276 ^ 2) / 1690 ∧ ‖Ik‖ ^ 2 = (483 ^ 2 + 276 ^ 2) / 676 := by
  have k := vod h
  have u : U = ((230 : ℝ) : ℂ) + Complex.I * ((0 : ℝ) : ℂ) := by rw [h.nap]; simp
  have a := moc_ab u k.1
  have b := moc_ab u (show I₂ = ((11.5 : ℝ) : ℂ) + Complex.I * ((0 : ℝ) : ℂ) by rw [k.2.1]; simp)
  have n : ‖Ik‖ ^ 2 = (483 ^ 2 + 276 ^ 2) / 676 := by rw [k.2.2.1, norm_ab, Real.sq_sqrt (by positivity)]; norm_num
  have c := breme (R := 0.5) (X := 0.4) (U := Ug - U) (Ik := Ik) (by norm_num) (by rw [h.vir]; ring)
  rw [n] at c
  exact ⟨by rw [a.1]; norm_num, by rw [a.2]; norm_num, by rw [b.1]; norm_num, by rw [b.2]; norm_num, by rw [c.2.1]; norm_num, by rw [c.2.2.1]; norm_num, n⟩
/-- trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#n1-moci
besedilo: »Moči bremen: $\underline S_1 = I_1^2\underline Z_1 \approx (1627{,}7 + \mathrm{j} 2441{,}5)\,\mathrm{VA}$, $\underline S_2 = 2645\,\mathrm{W}$. Moč voda: $\underline S_\mathrm{v} = I^2\underline Z_\mathrm{v} \approx (228{,}9 + \mathrm{j} 183{,}1)\,\mathrm{VA}$.« -/
theorem n1_moci {U I₁ I₂ Ik Ug : ℂ} (h : Vod U I₁ I₂ Ik Ug) : U * (starRingEnd ℂ) I₁ = ((‖I₁‖ ^ 2 : ℝ) : ℂ) * (((10 : ℝ) : ℂ) + Complex.I * ((15 : ℝ) : ℂ)) ∧
    |Pm U I₁ - 1627.7| < 0.05 ∧ |Qm U I₁ - 2441.5| < 0.05 ∧ Pm U I₂ = 2645 ∧ Qm U I₂ = 0 ∧ |Pm (Ug - U) Ik - 228.9| < 0.05 ∧ |Qm (Ug - U) Ik - 183.1| < 0.05 := by
  have m := vod_moci h
  refine ⟨(povzetek_kompleksna h.b1).2, ?_, ?_, m.2.2.1, m.2.2.2.1, ?_, ?_⟩
  · rw [m.1]; norm_num [abs_lt]
  · rw [m.2.1]; norm_num [abs_lt]
  · rw [m.2.2.2.2.1]; norm_num [abs_lt]
  · rw [m.2.2.2.2.2.1]; norm_num [abs_lt]
example : ∃ U I₁ : ℂ, |Pm U I₁ - 1627.7| < 0.05 := by obtain ⟨U, I₁, I₂, Ik, Ug, h⟩ := vod_je; exact ⟨U, I₁, (n1_moci h).2.1⟩
/-- trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#n1-napetost-vira
besedilo: »Napetost vira: $\underline U_g = \underline U + \underline I\,\underline Z_\mathrm{v} \approx (243{,}53 + \mathrm{j} 2{,}12)\,\mathrm{V}$, velikost $243{,}5\,\mathrm{V}$.« -/
theorem n1_napetost {U I₁ I₂ Ik Ug : ℂ} (h : Vod U I₁ I₂ Ik Ug) : Ug = U + Ik * (((0.5 : ℝ) : ℂ) + Complex.I * ((0.4 : ℝ) : ℂ)) ∧ |Ug.re - 243.53| < 0.005 ∧ |Ug.im - 2.12| < 0.005 ∧
    |‖Ug‖ - 243.5| < 0.05 := by
  have k := (vod h).2.2.2
  refine ⟨h.vir, ?_, ?_, ?_⟩
  · rw [k, re_ab]; norm_num [abs_lt]
  · rw [k, im_ab]; norm_num [abs_lt]
  · rw [k, norm_ab]; exact bl (mkr 243.54 243.545 (mto _) (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num)
example : ∃ Ug : ℂ, |‖Ug‖ - 243.5| < 0.05 := by obtain ⟨U, I₁, I₂, Ik, Ug, h⟩ := vod_je; exact ⟨Ug, (n1_napetost h).2.2.2⟩
/-- Moč vira je natančno vsota prejetih moči; 2624,6 in 2624,7 se razlikujeta le zaradi zaokroževanja.
trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#n1-moc-vira
besedilo: »Moč vira: $\underline S_g = \underline U_g\,\underline I^{*} \approx (4501{,}6 + \mathrm{j} 2624{,}7)\,\mathrm{VA}$. Vsota prejetih: $P = 1627{,}7 + 2645 + 228{,}9 = 4501{,}6\,\mathrm{W}$ in $Q = 2441{,}5 + 183{,}1 = 2624{,}6\,\mathrm{var}$. Izrek drži (razlika je le zaokrožitev).« -/
theorem n1_moc_vira {U I₁ I₂ Ik Ug : ℂ} (h : Vod U I₁ I₂ Ik Ug) : |Pm Ug Ik - 4501.6| < 0.05 ∧ |Qm Ug Ik - 2624.7| < 0.05 ∧ Pm Ug Ik = Pm U I₁ + Pm U I₂ + Pm (Ug - U) Ik ∧
    Qm Ug Ik = Qm U I₁ + Qm U I₂ + Qm (Ug - U) Ik ∧ (1627.7 : ℝ) + 2645 + 228.9 = 4501.6 ∧ (2441.5 : ℝ) + 183.1 = 2624.6 := by
  have k := vod h
  have m := vod_moci h
  have g := moc_ab k.2.2.2 k.2.2.1
  rw [m.1, m.2.1, m.2.2.1, m.2.2.2.1, m.2.2.2.2.1, m.2.2.2.2.2.1, g.1, g.2]
  norm_num [abs_lt]
example : ∃ Ug Ik : ℂ, |Pm Ug Ik - 4501.6| < 0.05 := by obtain ⟨U, I₁, I₂, Ik, Ug, h⟩ := vod_je; exact ⟨Ug, Ik, (n1_moc_vira h).1⟩
/-- Kondenzator za faktor moči 1 ob bremenih.
trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#n1-kondenzator
besedilo: »Kompenzacija: kondenzator mora prevzeti $Q_1 \approx 2441{,}5\,\mathrm{var}$, zato $C = 2441{,}5 / (314{,}16 \cdot 230^2)\,\mathrm{F} \approx 146{,}9\,\mu\mathrm{F}$.« -/
theorem n1_kondenzator {U I₁ I₂ Ik Ug : ℂ} {C : ℝ} (h : Vod U I₁ I₂ Ik Ug) (hQ : Qm U (Ik + Complex.I * (2 * π * 50 : ℝ) * C * U) = 0) : |Qm U I₁ - 2441.5| < 0.05 ∧
    2 * π * 50 * C * 230 ^ 2 = Qm U I₁ ∧ |C - 146.9 * 10 ^ (-6 : ℤ)| < 0.05 * 10 ^ (-6 : ℤ) := by
  have m := vod_moci h
  have w := w50
  have e : 2 * π * 50 * C * 230 ^ 2 = Qm U I₁ := by
    rw [(kompen _ _).2, h.tok, (navidezne (U := U) (I₁ := I₁) (I₂ := I₂)).2.1, m.2.2.2.1, h.nap, Complex.norm_real, Real.norm_of_nonneg (by norm_num)] at hQ
    rw [h.nap]; linarith
  refine ⟨(n1_moci h).2.2.1, e, ?_⟩
  rw [m.2.1] at e
  have c : C = 31740 / 13 / (2 * π * 50 * 230 ^ 2) := by rw [eq_div_iff (by positivity)]; linarith
  rw [c]
  exact bl (mdl (by norm_num) (by norm_num) (mto _) (mmn (by norm_num) (by norm_num) w (mto _))) (by norm_num) (by norm_num)
/-- pomozno -/
theorem komp_je {U I₁ I₂ Ik Ug : ℂ} (h : Vod U I₁ I₂ Ik Ug) : Qm U (Ik + Complex.I * (2 * π * 50 : ℝ) * (31740 / 13 / (2 * π * 50 * 230 ^ 2) : ℝ) * U) = 0 := by
  have p := Real.pi_pos
  have m := vod_moci h
  rw [(kompen _ _).2, h.tok, (navidezne (U := U) (I₁ := I₁) (I₂ := I₂)).2.1, m.2.1, m.2.2.2.1, h.nap, Complex.norm_real, Real.norm_of_nonneg (by norm_num)]; field_simp; ring
example : ∃ C : ℝ, |C - 146.9 * 10 ^ (-6 : ℤ)| < 0.05 * 10 ^ (-6 : ℤ) := by obtain ⟨U, I₁, I₂, Ik, Ug, h⟩ := vod_je; exact ⟨_, (n1_kondenzator h (komp_je h)).2.2⟩
/-- Tok v vodu po kompenzaciji je realen.
pomozno -/
theorem komp_tok {U I₁ I₂ Ik Ug : ℂ} {C : ℝ} (h : Vod U I₁ I₂ Ik Ug) (hQ : Qm U (Ik + Complex.I * (2 * π * 50 : ℝ) * C * U) = 0) :
    Ik + Complex.I * (2 * π * 50 : ℝ) * C * U = ((483 / 26 : ℝ) : ℂ) := by
  have e := (n1_kondenzator h hQ).2.1
  rw [(vod_moci h).2.1] at e
  rw [(vod h).2.2.1, h.nap, show Complex.I * ((2 * π * 50 : ℝ) : ℂ) * C * ((230 : ℝ) : ℂ) = Complex.I * ((2 * π * 50 * C * 230 : ℝ) : ℂ) by push_cast; ring,
    show 2 * π * 50 * C * 230 = 138 / 13 by linarith]; push_cast; ring
/-- trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#n1-tok-po-kompenzaciji
besedilo: »Po kompenzaciji je tok v vodu realen: $I = (1627{,}7 + 2645) / 230 \approx 18{,}58\,\mathrm{A}$. Izguba: $18{,}58^2 \cdot 0{,}5 \approx 172{,}6\,\mathrm{W}$ namesto $228{,}9\,\mathrm{W}$.« -/
theorem n1_po_kompenzaciji {U I₁ I₂ Ik Ug : ℂ} {C : ℝ} (h : Vod U I₁ I₂ Ik Ug) (hQ : Qm U (Ik + Complex.I * (2 * π * 50 : ℝ) * C * U) = 0) :
    (Ik + Complex.I * (2 * π * 50 : ℝ) * C * U).im = 0 ∧ ‖Ik + Complex.I * (2 * π * 50 : ℝ) * C * U‖ = (Pm U I₁ + Pm U I₂) / 230 ∧ |‖Ik + Complex.I * (2 * π * 50 : ℝ) * C * U‖ - 18.58| < 0.005 ∧
      |‖Ik + Complex.I * (2 * π * 50 : ℝ) * C * U‖ ^ 2 * 0.5 - 172.6| < 0.05 ∧ |‖Ik‖ ^ 2 * 0.5 - 228.9| < 0.05 := by
  have m := vod_moci h
  rw [komp_tok h hQ, Complex.norm_real, m.1, m.2.2.1, m.2.2.2.2.2.2, Complex.ofReal_im]; norm_num [abs_lt]
example : ∃ J : ℂ, |‖J‖ - 18.58| < 0.005 := by obtain ⟨U, I₁, I₂, Ik, Ug, h⟩ := vod_je; exact ⟨_, (n1_po_kompenzaciji h (komp_je h)).2.2.1⟩
/-- trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#n1-vir-po-kompenzaciji
besedilo: »Napetost vira: $\underline U_g = 230 + 18{,}58 \cdot (0{,}5 + \mathrm{j} 0{,}4) \approx (239{,}29 + \mathrm{j} 7{,}43)\,\mathrm{V}$, velikost $239{,}4\,\mathrm{V}$.« -/
theorem n1_vir_po {U I₁ I₂ Ik Ug Un : ℂ} {C : ℝ} (h : Vod U I₁ I₂ Ik Ug) (hQ : Qm U (Ik + Complex.I * (2 * π * 50 : ℝ) * C * U) = 0)
    (hn : Un = U + (Ik + Complex.I * (2 * π * 50 : ℝ) * C * U) * (((0.5 : ℝ) : ℂ) + Complex.I * ((0.4 : ℝ) : ℂ))) : |Un.re - 239.29| < 0.005 ∧ |Un.im - 7.43| < 0.005 ∧ |‖Un‖ - 239.4| < 0.05 := by
  have e : Un = ((230 + 483 / 26 * 0.5 : ℝ) : ℂ) + Complex.I * ((483 / 26 * 0.4 : ℝ) : ℂ) := by rw [hn, komp_tok h hQ, h.nap]; push_cast; ring
  refine ⟨?_, ?_, ?_⟩
  · rw [e, re_ab]; norm_num [abs_lt]
  · rw [e, im_ab]; norm_num [abs_lt]
  · rw [e, norm_ab]; exact bl (mkr 239.4 239.41 (mto _) (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num)
example : ∃ Un : ℂ, |‖Un‖ - 239.4| < 0.05 := by obtain ⟨U, I₁, I₂, Ik, Ug, h⟩ := vod_je; exact ⟨_, (n1_vir_po h (komp_je h) rfl).2.2⟩
/-- trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#n1-odgovor
besedilo: »Odgovor: (a) $I \approx 21{,}4\,\mathrm{A}$, $U_g \approx 243{,}5\,\mathrm{V}$; (b) vir odda $(4501{,}6 + \mathrm{j} 2624{,}7)\,\mathrm{VA}$, kar je vsota prejetih moči; (c) $C \approx 147\,\mu\mathrm{F}$, izguba v vodu $173\,\mathrm{W}$, vir potrebuje le $239{,}4\,\mathrm{V}$.« -/
theorem n1_odgovor {U I₁ I₂ Ik Ug Un : ℂ} {C : ℝ} (h : Vod U I₁ I₂ Ik Ug) (hQ : Qm U (Ik + Complex.I * (2 * π * 50 : ℝ) * C * U) = 0)
    (hn : Un = U + (Ik + Complex.I * (2 * π * 50 : ℝ) * C * U) * (((0.5 : ℝ) : ℂ) + Complex.I * ((0.4 : ℝ) : ℂ))) : |‖Ik‖ - 21.4| < 0.05 ∧ |‖Ug‖ - 243.5| < 0.05 ∧ |Pm Ug Ik - 4501.6| < 0.05 ∧
      |Qm Ug Ik - 2624.7| < 0.05 ∧ Pm Ug Ik = Pm U I₁ + Pm U I₂ + Pm (Ug - U) Ik ∧ |C - 147 * 10 ^ (-6 : ℤ)| < 0.5 * 10 ^ (-6 : ℤ) ∧ |‖Ik + Complex.I * (2 * π * 50 : ℝ) * C * U‖ ^ 2 * 0.5 - 173| < 0.5 ∧
        |‖Un‖ - 239.4| < 0.05 := by
  have v := n1_moc_vira h
  have a := abs_lt.1 (n1_tok_voda h).2.2.2
  have c := abs_lt.1 (n1_kondenzator h hQ).2.2
  have p := abs_lt.1 (n1_po_kompenzaciji h hQ).2.2.2.1
  exact ⟨by rw [abs_lt]; constructor <;> linarith [a.1, a.2], (n1_napetost h).2.2.2, v.1, v.2.1, v.2.2.1, by rw [abs_lt]; norm_num at c ⊢; constructor <;> linarith [c.1, c.2],
    by rw [abs_lt]; constructor <;> linarith [p.1, p.2], (n1_vir_po h hQ hn).2.2⟩
example : ∃ Un : ℂ, |‖Un‖ - 239.4| < 0.05 := by obtain ⟨U, I₁, I₂, Ik, Ug, h⟩ := vod_je; exact ⟨_, (n1_odgovor h (komp_je h) rfl).2.2.2.2.2.2.2⟩

/-! ## Naloga 2: dokaz izreka o prenosu moči -/
/-- trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#n2-izrek
besedilo: »Izrek: pri danem $\underline U_g$ in $\underline Z_g$ ($R_g > 0$) je delovna moč na bremenu največja natanko pri $\underline Z_\mathrm{L} = \underline Z_g^{*}$ in je tedaj $P_\mathrm{max} = U_g^2/(4R_g)$.« -/
theorem n2_izrek {Rg Xg R X : ℝ} {Ug Ik : ℂ} (hU : Ug ≠ 0) (hg : 0 < Rg) (hR : 0 < R) (h : Ug = (((Rg : ℂ) + Complex.I * Xg) + ((R : ℂ) + Complex.I * X)) * Ik) :
    IsGreatest {P | ∃ r x, 0 < r ∧ P = Pbr ‖Ug‖ Rg Xg r x} (‖Ug‖ ^ 2 / (4 * Rg)) ∧ Pm (((R : ℂ) + Complex.I * X) * Ik) Ik = Pbr ‖Ug‖ Rg Xg R X ∧
      (Pm (((R : ℂ) + Complex.I * X) * Ik) Ik = ‖Ug‖ ^ 2 / (4 * Rg) ↔ (R : ℂ) + Complex.I * X = (starRingEnd ℂ) ((Rg : ℂ) + Complex.I * Xg)) :=
  ⟨najvecja_moc (norm_pos_iff.2 hU) hg, (moc_br hg hR h).2.2, (najvecji_prenos hU hg hR h).2⟩
/-- pomozno -/
theorem dv_ne : (((1 : ℝ) : ℂ) + Complex.I * ((1 : ℝ) : ℂ)) + (((1 : ℝ) : ℂ) + Complex.I * ((1 : ℝ) : ℂ)) ≠ 0 := fun h => by have := congrArg Complex.re h; norm_num at this
example := n2_izrek (Rg := 1) (Xg := 1) (R := 1) (X := 1) (Ik := 1) (mul_ne_zero dv_ne one_ne_zero) one_pos one_pos rfl
/-- trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#n2-moc
besedilo: »Moč na bremenu: $P = I^2R_\mathrm{L} = \dfrac{U_g^2 R_\mathrm{L}}{(R_g + R_\mathrm{L})^2 + (X_g + X_\mathrm{L})^2}$.« -/
theorem n2_moc {Rg Xg R X : ℝ} {Ug Ik : ℂ} (hg : 0 < Rg) (hR : 0 < R) (h : Ug = (((Rg : ℂ) + Complex.I * Xg) + ((R : ℂ) + Complex.I * X)) * Ik) :
    Pm (((R : ℂ) + Complex.I * X) * Ik) Ik = ‖Ik‖ ^ 2 * R ∧ ‖Ik‖ ^ 2 * R = ‖Ug‖ ^ 2 * R / ((Rg + R) ^ 2 + (Xg + X) ^ 2) := by
  have k := moc_br hg hR h
  exact ⟨k.2.1, by rw [← k.2.1, k.2.2, Pbr]⟩
example := n2_moc (Rg := 1) (Xg := 1) (R := 1) (X := 1) (Ik := 1) one_pos one_pos rfl
/-- Vsaka druga reaktanca da pri istem R_L manjšo moč.
trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#n2-reaktanca
besedilo: »Pri vsakem $R_\mathrm{L} > 0$ člen $(X_g + X_\mathrm{L})^2 \ge 0$ le povečuje imenovalec, zato je za maksimum nujno $X_\mathrm{L} = -X_g$.« -/
theorem n2_reaktanca {Ug Rg Xg R X : ℝ} (hU : 0 < Ug) (hg : 0 < Rg) (hR : 0 < R) : 0 ≤ (Xg + X) ^ 2 ∧ (X ≠ -Xg → Pbr Ug Rg Xg R X < Pbr Ug Rg Xg R (-Xg)) := by
  refine ⟨sq_nonneg _, fun h => ?_⟩
  have : 0 < (Xg + X) ^ 2 := sq_pos_of_ne_zero fun e => h (by linarith)
  rw [Pbr, Pbr, add_neg_cancel]
  exact div_lt_div_of_pos_left (by positivity) (by positivity) (by linarith)
example := (n2_reaktanca (Xg := 1) (X := 1) one_pos one_pos one_pos).2 (by norm_num)
/-- trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#n2-odvod
besedilo: »Ostane $P(R_\mathrm{L}) = U_g^2 R_\mathrm{L}/(R_g + R_\mathrm{L})^2$. Odvod $P' = U_g^2 (R_g - R_\mathrm{L})/(R_g + R_\mathrm{L})^3$ je pozitiven za $R_\mathrm{L} < R_g$ in negativen za $R_\mathrm{L} > R_g$, zato je maksimum pri $R_\mathrm{L} = R_g$.« -/
theorem n2_odvod {Ug Rg : ℝ} (hU : 0 < Ug) (hg : 0 < Rg) : (∀ r, 0 < r → HasDerivAt (fun R => Ug ^ 2 * R / (Rg + R) ^ 2) (Ug ^ 2 * (Rg - r) / (Rg + r) ^ 3) r) ∧
    (∀ r, 0 < r → r < Rg → 0 < Ug ^ 2 * (Rg - r) / (Rg + r) ^ 3) ∧ (∀ r, Rg < r → Ug ^ 2 * (Rg - r) / (Rg + r) ^ 3 < 0) ∧
      ∀ r, 0 < r → Ug ^ 2 * r / (Rg + r) ^ 2 ≤ Ug ^ 2 * Rg / (Rg + Rg) ^ 2 ∧ (Ug ^ 2 * r / (Rg + r) ^ 2 = Ug ^ 2 * Rg / (Rg + Rg) ^ 2 → r = Rg) := by
  refine ⟨fun r hr => ?_, fun r hr h => ?_, fun r h => ?_, fun r hr => ?_⟩
  · have d := odv_pbr (Ug := Ug) (Xg := 0) hg hr
    have e : Ug ^ 2 * ((Rg + r) ^ 2 + 0 ^ 2 - 2 * r * (Rg + r)) / ((Rg + r) ^ 2 + 0 ^ 2) ^ 2 = Ug ^ 2 * (Rg - r) / (Rg + r) ^ 3 := by
      rw [zero_pow two_ne_zero, add_zero]; field_simp; ring
    rw [e] at d; simpa using d
  · have : 0 < Rg - r := by linarith
    positivity
  · have : 0 < r - Rg := by linarith
    have a : 0 < Ug ^ 2 * (r - Rg) / (Rg + r) ^ 3 := by have := hg.trans h; positivity
    rw [show Ug ^ 2 * (Rg - r) / (Rg + r) ^ 3 = -(Ug ^ 2 * (r - Rg) / (Rg + r) ^ 3) by ring]; linarith
  · have m := maks (Xg := 0) (X := -0) hU hg hr
    have k := (maks (Xg := 0) (X := -0) hU hg hg).2.2 ⟨rfl, rfl⟩
    rw [pbr0] at m k; rw [k]; exact ⟨m.1, fun q => (m.2.1 q).1⟩
example := (n2_odvod one_pos one_pos).2.1 (1 / 2) (by norm_num) (by norm_num)
/-- trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#n2-vstavitev
besedilo: »Vstavimo: $P_\mathrm{max} = U_g^2 R_g / (2R_g)^2 = U_g^2/(4R_g)$.« -/
theorem n2_vstavitev {Ug Rg Xg : ℝ} (hg : 0 < Rg) : Pbr Ug Rg Xg Rg (-Xg) = Ug ^ 2 * Rg / (2 * Rg) ^ 2 ∧ Ug ^ 2 * Rg / (2 * Rg) ^ 2 = Ug ^ 2 / (4 * Rg) :=
  ⟨by rw [pbr0, two_mul], by field_simp; ring⟩
example := n2_vstavitev (Ug := 1) (Xg := 1) one_pos
/-- Izkoristek η = P_L/(P_g + P_L): pri prilagoditvi 50 %, večji od 50 % natanko pri R_L > R_g, tedaj moč ni več največja.
trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#n2-izkoristek
besedilo: »Izkoristek: isti tok teče skozi $R_g$ in $R_\mathrm{L} = R_g$, zato je moč na notranjem uporu enaka moči na bremenu. Bremenu gre polovica proizvedene delovne moči, $\eta = 50\,\%$. Večji izkoristek zahteva $R_\mathrm{L} > R_g$, a takrat moč ni več največja.« -/
theorem n2_izkoristek {Ug Rg Xg R i : ℝ} (hU : 0 < Ug) (hg : 0 < Rg) (hR : 0 < R) (hi : 0 < i) : (R = Rg → i ^ 2 * Rg = i ^ 2 * R ∧ i ^ 2 * R / (i ^ 2 * Rg + i ^ 2 * R) = 0.5) ∧
    (0.5 < i ^ 2 * R / (i ^ 2 * Rg + i ^ 2 * R) ↔ Rg < R) ∧ (Rg < R → ∀ X, Pbr Ug Rg Xg R X < Ug ^ 2 / (4 * Rg)) := by
  have k := izkoristek hg hR hi
  refine ⟨k.1, ?_, fun h X => lt_of_le_of_ne (maks hU hg hR).1 fun e => h.ne' ((maks hU hg hR).2.1 e).1⟩
  rw [k.2.1, lt_div_iff₀ (by positivity)]; constructor <;> intro h <;> linarith
example := (n2_izkoristek (Xg := 1) (R := 2) one_pos one_pos two_pos one_pos).2.2 one_lt_two 1

/-! ## Bolj natančno: popačen tok -/
/-- Popačen tok: vsota harmonikov k iz s z efektivnimi vrednostmi J k in koti ψ k. -/
noncomputable def itok (s : Finset ℕ) (J ψ : ℕ → ℝ) (ω t : ℝ) : ℝ := ∑ k ∈ s, √2 * J k * cos (k * ω * t - ψ k)
/-- Povprečje zmnožka dveh harmonikov.
pomozno -/
theorem ort {ω : ℝ} (hω : 0 < ω) {k l : ℕ} (hk : k ≠ 0) (a b : ℝ) : pov (2 * π / ω) (fun t => cos (k * ω * t - a) * cos (l * ω * t - b)) = if k = l then 1 / 2 * cos (a - b) else 0 := by
  have e : (fun t => cos (k * ω * t - a) * cos (l * ω * t - b)) = fun t => 1 / 2 * cos (((k - l : ℤ) : ℝ) * ω * t + (b - a)) + 1 / 2 * cos (((k + l : ℤ) : ℝ) * ω * t + (-a - b)) := by
    funext t
    have := zveza_kosinusov (k * ω * t - a) (l * ω * t - b)
    rw [show k * ω * t - a - (l * ω * t - b) = ((k - l : ℤ) : ℝ) * ω * t + (b - a) by push_cast; ring, show k * ω * t - a + (l * ω * t - b) = ((k + l : ℤ) : ℝ) * ω * t + (-a - b) by push_cast; ring] at this
    linarith
  rw [e, pov_add (by fun_prop) (by fun_prop), pov_mul, pov_mul, pov_c hω (by omega) (-a - b), mul_zero, add_zero]
  split_ifs with h
  · subst h
    have : (fun t => cos (((k - k : ℤ) : ℝ) * ω * t + (b - a))) = fun _ => cos (a - b) := by
      funext t; rw [sub_self, Int.cast_zero, zero_mul, zero_mul, zero_add, ← Real.cos_neg, neg_sub]
    rw [this, pov_const hω]
  · rw [pov_c hω (by omega), mul_zero]
/-- pomozno -/
theorem pov_sum {T : ℝ} (s : Finset ℕ) (f : ℕ → ℝ → ℝ) (h : ∀ k, Continuous (f k)) : pov T (fun t => ∑ k ∈ s, f k t) = ∑ k ∈ s, pov T (f k) := by
  unfold pov; rw [intervalIntegral.integral_finsetSum fun k _ => (h k).intervalIntegrable _ _, Finset.mul_sum]
/-- Delovna moč pri sinusni napetosti in popačenem toku: prispeva le osnovni harmonik.
trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#moc-popacenega-toka
besedilo: »$$P = U I_\mathrm{o} \cos\varphi_\mathrm{o}$$« -/
theorem moc_popacenega {ω : ℝ} {s : Finset ℕ} (U : ℝ) (J ψ : ℕ → ℝ) (hω : 0 < ω) (h1 : 1 ∈ s) : pov (2 * π / ω) (fun t => √2 * U * cos (ω * t) * itok s J ψ ω t) = U * J 1 * cos (ψ 1) := by
  have e : (fun t => √2 * U * cos (ω * t) * itok s J ψ ω t) = fun t => ∑ k ∈ s, 2 * U * J k * (cos ((1 : ℕ) * ω * t - 0) * cos (k * ω * t - ψ k)) := by
    funext t; rw [itok, Finset.mul_sum]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [Nat.cast_one, one_mul, sub_zero]; linear_combination (U * J k * cos (ω * t) * cos (k * ω * t - ψ k)) * Real.mul_self_sqrt (by norm_num : (0 : ℝ) ≤ 2)
  rw [e, pov_sum _ _ fun k => by fun_prop]
  simp only [pov_mul, ort hω one_ne_zero, mul_ite, mul_zero, Finset.sum_ite_eq, h1, ite_true]
  rw [zero_sub, Real.cos_neg]; ring
example := moc_popacenega (s := {1}) 1 (fun _ => 1) (fun _ => 0) one_pos (by simp)
/-- Povprečje kvadrata popačenega toka.
pomozno -/
theorem ef_popacen {ω : ℝ} {s : Finset ℕ} (J ψ : ℕ → ℝ) (hω : 0 < ω) (h0 : 0 ∉ s) : pov (2 * π / ω) (fun t => itok s J ψ ω t ^ 2) = ∑ k ∈ s, J k ^ 2 := by
  have e : (fun t => itok s J ψ ω t ^ 2) = fun t => ∑ k ∈ s, ∑ l ∈ s, 2 * J k * J l * (cos (k * ω * t - ψ k) * cos (l * ω * t - ψ l)) := by
    funext t; rw [itok, sq, Finset.sum_mul_sum]
    refine Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun l _ => ?_
    linear_combination (J k * J l * cos (k * ω * t - ψ k) * cos (l * ω * t - ψ l)) * Real.mul_self_sqrt (by norm_num : (0 : ℝ) ≤ 2)
  rw [e, pov_sum _ _ fun k => by fun_prop]
  refine Finset.sum_congr rfl fun k hk => ?_
  rw [pov_sum _ _ fun l => by fun_prop]
  have : k ≠ 0 := fun h => h0 (h ▸ hk)
  simp only [pov_mul, ort hω this, mul_ite, mul_zero, Finset.sum_ite_eq, hk, ite_true]
  rw [sub_self, Real.cos_zero]; ring
/-- I je efektivna vrednost celotnega toka, J 1 = I_o; če je prisoten kak višji harmonik, je I > I_o, S² > P² + Q_o² in λ < cos φ_o.
trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#moc-popacenja
besedilo: »Navidezna moč pa je $S = UI$ z efektivno vrednostjo *celotnega* toka. Ker je $I > I_\mathrm{o}$, je $S^2 > P^2 + Q_\mathrm{o}^2$; razliko imenujemo moč popačenja $D$, $S^2 = P^2 + Q_\mathrm{o}^2 + D^2$. Faktor moči $\lambda = P/S$ je tedaj manjši od $\cos\varphi_\mathrm{o}$« -/
theorem moc_popacenja {ω U Ief P Q S D : ℝ} {s : Finset ℕ} {J ψ : ℕ → ℝ} (hω : 0 < ω) (hU : 0 < U) (h1 : 1 ∈ s) (h0 : 0 ∉ s) (hJ : 0 < J 1) (hv : ∃ k ∈ s, k ≠ 1 ∧ J k ≠ 0)
    (hI : Ief = √(pov (2 * π / ω) (fun t => itok s J ψ ω t ^ 2))) (hP : P = pov (2 * π / ω) (fun t => √2 * U * cos (ω * t) * itok s J ψ ω t)) (hQ : Q = U * J 1 * sin (ψ 1)) (hS : S = U * Ief)
    (hD : D = √(S ^ 2 - P ^ 2 - Q ^ 2)) (hc : 0 < cos (ψ 1)) : J 1 < Ief ∧ P ^ 2 + Q ^ 2 < S ^ 2 ∧ S ^ 2 = P ^ 2 + Q ^ 2 + D ^ 2 ∧ D ^ 2 = U ^ 2 * ∑ k ∈ s.erase 1, J k ^ 2 ∧ P / S < cos (ψ 1) := by
  rw [ef_popacen J ψ hω h0, ← Finset.add_sum_erase s _ h1] at hI
  rw [moc_popacenega U J ψ hω h1] at hP
  obtain ⟨k, hk, k1, kn⟩ := hv
  have v : 0 < ∑ k ∈ s.erase 1, J k ^ 2 := Finset.sum_pos' (fun _ _ => sq_nonneg _) ⟨k, Finset.mem_erase.2 ⟨k1, hk⟩, sq_pos_of_ne_zero kn⟩
  generalize ∑ k ∈ s.erase 1, J k ^ 2 = V at hI v
  have i : J 1 < Ief := by rw [hI]; exact Real.lt_sqrt_of_sq_lt (by linarith)
  have q : Ief ^ 2 = J 1 ^ 2 + V := by rw [hI, Real.sq_sqrt (by positivity)]
  have w : S ^ 2 - P ^ 2 - Q ^ 2 = U ^ 2 * V := by rw [hS, hP, hQ, mul_pow, q]; linear_combination (-(U * J 1) ^ 2) * Real.sin_sq_add_cos_sq (ψ 1)
  have u : 0 < U ^ 2 * V := by positivity
  have d : D ^ 2 = U ^ 2 * V := by rw [hD, w, Real.sq_sqrt u.le]
  refine ⟨i, by linarith, by linarith, d, ?_⟩
  rw [hP, hS, div_lt_iff₀ (mul_pos hU (hJ.trans i))]; nlinarith [mul_pos hU hc]
example := moc_popacenja (s := {1, 3}) (J := fun _ => 1) (ψ := fun _ => 0) (U := 1) one_pos one_pos (by simp) (by simp) one_pos ⟨3, by simp, by simp, by simp⟩ rfl rfl rfl rfl rfl (by simp)

/-! ## Preveri se -/
/-- pomozno -/
theorem s345 : √(3 ^ 2 + 4 ^ 2) = (5 : ℝ) := kor 5 (by norm_num) (by norm_num)
/-- trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#kviz-vsota
besedilo: »Moči niso seštevne kot števila: $S = \sqrt{P^2 + Q^2}$, ne $P + Q$.« -/
theorem kviz_vsota {U Ik : ℂ} (hP : Pm U Ik = 3) (hQ : Qm U Ik = 4) : ‖U‖ * ‖Ik‖ = √(Pm U Ik ^ 2 + Qm U Ik ^ 2) ∧ ‖U‖ * ‖Ik‖ ≠ Pm U Ik + Qm U Ik := by
  have t : ‖U‖ * ‖Ik‖ = √(Pm U Ik ^ 2 + Qm U Ik ^ 2) := by rw [← trik, Real.sqrt_sq (by positivity)]
  exact ⟨t, by rw [t, hP, hQ, s345]; norm_num⟩
example := kviz_vsota ((b1 4 three_pos).1) ((b1 4 three_pos).2.1)
/-- trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#kviz-negativen
besedilo: »To je $\lvert P + Q \rvert = \lvert 3 - 4 \rvert$. Negativen $Q$ je mogoč (kapacitivno breme), a $S$ je tudi tedaj $\sqrt{3^2 + 4^2} = 5\,\mathrm{kVA}$.« -/
theorem kviz_negativen {U Ik : ℂ} (hP : Pm U Ik = 3) (hQ : Qm U Ik = -4) : |Pm U Ik + Qm U Ik| = |3 - 4| ∧ |(3 : ℝ) - 4| = 1 ∧ ‖U‖ * ‖Ik‖ = √(3 ^ 2 + 4 ^ 2) ∧ ‖U‖ * ‖Ik‖ = 5 := by
  have t : ‖U‖ * ‖Ik‖ = √(3 ^ 2 + 4 ^ 2) := by rw [← Real.sqrt_sq (show 0 ≤ ‖U‖ * ‖Ik‖ by positivity), trik, hP, hQ, neg_sq]
  exact ⟨by rw [hP, hQ]; norm_num, by norm_num, t, by rw [t, s345]⟩
example := kviz_negativen ((b1 (-4) three_pos).1) ((b1 (-4) three_pos).2.1)
/-- trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#kviz-trojica
besedilo: »$\sqrt{3^2 + 4^2} = 5$; trojica tvori pravokotni trikotnik moči s $\cos\varphi = 0{,}6$.« -/
theorem kviz_trojica {U Ik : ℂ} (hP : Pm U Ik = 3) (hQ : Qm U Ik = 4) : √(3 ^ 2 + 4 ^ 2) = (5 : ℝ) ∧ ‖U‖ * ‖Ik‖ = 5 ∧ (‖U‖ * ‖Ik‖) ^ 2 = Pm U Ik ^ 2 + Qm U Ik ^ 2 ∧ cos (fi U Ik) = 0.6 := by
  have t : ‖U‖ * ‖Ik‖ = 5 := by rw [(kviz_vsota hP hQ).1, hP, hQ, s345]
  exact ⟨s345, t, trik _ _, by rw [← faktor_moci (by rw [t]; norm_num), hP, t]; norm_num⟩
example := kviz_trojica ((b1 4 three_pos).1) ((b1 4 three_pos).2.1)
/-- Zamenjava s sin φ = 0,6 da jalovo moč (1,38 kvar), ne delovne.
trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#kviz-sinus
besedilo: »Uporabljen je $\sin\varphi = 0{,}6$; tako dobiš jalovo moč v $\mathrm{kvar}$.« -/
theorem kviz_sinus {U Ik : ℂ} (hU : ‖U‖ = 230) (hI : ‖Ik‖ = 10) (hc : cos (fi U Ik) = 0.8) (hs : 0 ≤ sin (fi U Ik)) : sin (fi U Ik) = 0.6 ∧ ‖U‖ * ‖Ik‖ * 0.6 = Qm U Ik ∧ Qm U Ik = 1380 ∧ Qm U Ik ≠ Pm U Ik := by
  have s : sin (fi U Ik) = 0.6 := by rw [cos_v hs hc]; exact kor _ (by norm_num) (by norm_num)
  have q : Qm U Ik = 1380 := by rw [Qm, hU, hI, s]; norm_num
  exact ⟨s, by rw [Qm, s], q, by rw [q, Pm, hU, hI, hc]; norm_num⟩
/-- trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#kviz-motor
besedilo: »$P = 230 \cdot 10 \cdot 0{,}8 = 1840\,\mathrm{W} \approx 1{,}8\,\mathrm{kW}$.« -/
theorem kviz_motor {U Ik : ℂ} (hU : ‖U‖ = 230) (hI : ‖Ik‖ = 10) (hc : cos (fi U Ik) = 0.8) : Pm U Ik = 230 * 10 * 0.8 ∧ Pm U Ik = 1840 ∧ |Pm U Ik - 1.8 * 10 ^ 3| < 0.05 * 10 ^ 3 := by
  rw [Pm, hU, hI, hc]; norm_num [abs_lt]
/-- pomozno -/
theorem mot_je : ∃ U Ik : ℂ, ‖U‖ = 230 ∧ ‖Ik‖ = 10 ∧ cos (fi U Ik) = 0.8 ∧ 0 ≤ sin (fi U Ik) := by
  obtain ⟨x, a, b, c⟩ := br_P (P := 1840) (c := 0.8) (q := 0.75) (by norm_num) (by norm_num) (by norm_num)
  have n : ‖(230 : ℂ)‖ = 230 := by simp
  rw [Pm, n, b] at a
  exact ⟨230, x, n, by linarith, b, by rw [c]; norm_num⟩
example : ∃ U Ik : ℂ, Qm U Ik = 1380 := by obtain ⟨U, Ik, a, b, c, d⟩ := mot_je; exact ⟨U, Ik, (kviz_sinus a b c d).2.2.1⟩
example : ∃ U Ik : ℂ, Pm U Ik = 1840 := by obtain ⟨U, Ik, a, b, c, _⟩ := mot_je; exact ⟨U, Ik, (kviz_motor a b c).2.1⟩
/-- Tok iz P in Q; vsota (6,09 A), samo P (3,48 A) in samo Q (2,61 A) niso prave vrednosti.
trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#kviz-tok
besedilo: »$S = \sqrt{800^2 + 600^2} = 1000\,\mathrm{VA}$, $I = 1000/230 \approx 4{,}35\,\mathrm{A}$.« -/
theorem kviz_tok {U Ik : ℂ} (hU : ‖U‖ = 230) (hP : Pm U Ik = 800) (hQ : Qm U Ik = 600) : √(800 ^ 2 + 600 ^ 2) = (1000 : ℝ) ∧ ‖U‖ * ‖Ik‖ = 1000 ∧ ‖Ik‖ = 1000 / 230 ∧ |‖Ik‖ - 4.35| < 0.005 ∧
    ‖Ik‖ ≠ (800 + 600) / 230 ∧ ‖Ik‖ ≠ 800 / 230 ∧ ‖Ik‖ ≠ 600 / 230 := by
  have s : √(800 ^ 2 + 600 ^ 2) = (1000 : ℝ) := kor _ (by norm_num) (by norm_num)
  have t : ‖U‖ * ‖Ik‖ = 1000 := by rw [← Real.sqrt_sq (show 0 ≤ ‖U‖ * ‖Ik‖ by positivity), trik, hP, hQ, s]
  have i : ‖Ik‖ = 1000 / 230 := by rw [hU] at t; linarith
  rw [t, i]; exact ⟨s, rfl, rfl, by norm_num [abs_lt], by norm_num, by norm_num, by norm_num⟩
/-- pomozno -/
theorem kt_je : ∃ U Ik : ℂ, ‖U‖ = 230 ∧ Pm U Ik = 800 ∧ Qm U Ik = 600 := by
  obtain ⟨x, a, b, c⟩ := br_P (P := 800) (c := 0.8) (q := 0.75) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨230, x, by simp, a, by rw [Q_tan (by rw [b]; norm_num), a, Real.tan_eq_sin_div_cos, b, c]; norm_num⟩
example : ∃ Ik : ℂ, |‖Ik‖ - 4.35| < 0.005 := by obtain ⟨U, Ik, a, b, c⟩ := kt_je; exact ⟨Ik, (kviz_tok a b c).2.2.2.1⟩
/-- Obrat iz Primera 3 pri 60 Hz: potrebna kapacitivnost je 50/60 prejšnje.
trditev: UNI-UMFE-ET2/moc-v-izmenicnih-vezjih#kviz-60hz
besedilo: »$C \propto 1/\omega$: $303 \cdot 50/60 \approx 253\,\mu\mathrm{F}$.« -/
theorem kviz_60 {C D : ℝ} {U Ib V Ic : ℂ} (h : Obrat (2 * π * 50) C U Ib) (k : Obrat (2 * π * 60) D V Ic) : D = C * 50 / 60 ∧ |D - 253 * 10 ^ (-6 : ℤ)| < 0.5 * 10 ^ (-6 : ℤ) := by
  have p := Real.pi_pos
  have e := (ob h).2.2.1.trans (ob k).2.2.1.symm
  exact ⟨by have : π * (D * 60 - C * 50) = 0 := by linarith
            linarith [(mul_eq_zero.1 this).resolve_left p.ne'], bl (ob_C (by norm_num) k) (by norm_num) (by norm_num)⟩
example : ∃ D : ℝ, |D - 253 * 10 ^ (-6 : ℤ)| < 0.5 * 10 ^ (-6 : ℤ) := by
  obtain ⟨C, _, U, Ib, h⟩ := ob50
  obtain ⟨D, _, V, Ic, k⟩ := ob_je (ω := 2 * π * 60) (by have := Real.pi_pos; positivity)
  exact ⟨D, (kviz_60 h k).2⟩

end Evklid.Lekcije.UNI_UMFE_ET2.MocVIzmenicnihVezjih
