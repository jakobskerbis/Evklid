/-
vir: content/lessons/UNI-ULFKKT-STROJGRAD/uklon.md
sha256: 64a4ec13d38f6e4b34e2a557fbe95fc4cea38ef92e1c6cd897044c7638106cf8
Model: sile v N, dolžine v mm, E in napetosti v MPa = N/mm². Upogibnica (`Upogibnica`): EI·w'' = M(x) na [0, L] za majhne odmike; moment M(x) je iz ravnovesja premaknjene palice pod
osno silo F (`Lega`: členkasta −Fw, konzola F(δ − w), pri drugih podporah še neznane reakcije; pri prečki na sredini gre polovica njene sile v vsak členek). To in robni pogoji podpor so
model (naravni zakon), vse drugo je izpeljano: `Krit` je NAJMANJŠA sila F > 0, pri kateri obstaja lega w ≠ 0, in izrek `beta_obstaja` jo za vse podpore izračuna kot π²EI/(βL)²
(tudi β ≈ 0,7 iz enačbe tan u = u). I in ploščina sta ploskovna integrala (krog, kolobar, pravokotnik). Nihanje: gibalna enačba tlačene palice je model. »≈« so meje na zapisana mesta, tudi za račun z zaokroženimi vmesnimi vrednostmi.
Ni v Leanu: stabilnost in labilnost ravne lege kot gibanje, porušitev materiala, Tetmajer in Evrokod, zgodovina, zgodbe in uporaba v stroki, besedila nalog, ponujeni odgovori, navodila.
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

namespace Evklid.Lekcije.UNI_ULFKKT_STROJGRAD.Uklon

open Real MeasureTheory Set

/-! ## Orodje -/

/-- pomozno -/
theorem pi_meji : 3.141592 < π ∧ π < 3.141593 := ⟨pi_gt_d6, pi_lt_d6⟩

/-- pomozno -/
theorem pi_kv : 9.86959 < π ^ 2 ∧ π ^ 2 < 9.86961 := by have := pi_meji; constructor <;> nlinarith

/-- pomozno – Približek količnika -/
theorem ulo {x p q a e : ℝ} (h : x = p / q) (hq : 0 < q) (h1 : (a - e) * q < p) (h2 : p < (a + e) * q) : |x - a| < e := by
  rw [h, abs_lt]
  constructor
  · linarith [(lt_div_iff₀ hq).2 h1]
  · linarith [(div_lt_iff₀ hq).2 h2]

/-- pomozno – Približek večkratnika π -/
theorem kpi {x k a e : ℝ} (h : x = k * π) (b : 0 ≤ k ∧ a - e < k * 3.141592 ∧ k * 3.141593 < a + e) : |x - a| < e := by
  have := mul_le_mul_of_nonneg_left pi_meji.1.le b.1
  have := mul_le_mul_of_nonneg_left pi_meji.2.le b.1
  rw [h, abs_lt]; constructor <;> linarith [b.2.1, b.2.2]

/-- pomozno – Približek količnika k/π -/
theorem dpi {x k a e : ℝ} (h : x = k / π) (b : 0 ≤ a - e ∧ 0 ≤ a + e ∧ (a - e) * 3.141593 < k ∧ k < (a + e) * 3.141592) : |x - a| < e :=
  ulo h pi_pos (by nlinarith [pi_meji.2]) (by nlinarith [pi_meji.1])

/-- pomozno – Približek n-tega korena -/
theorem kor {x a e : ℝ} (n : ℕ) (hx : 0 ≤ x) (b : 0 ≤ a + e) (h1 : (a - e) ^ n < x ^ n) (h2 : x ^ n < (a + e) ^ n) : |x - a| < e := by
  rw [abs_lt]; constructor
  · linarith [lt_of_pow_lt_pow_left₀ n hx h1]
  · linarith [lt_of_pow_lt_pow_left₀ n b h2]

/-- pomozno – Najmanjša pozitivna rešitev neenačbe q ≤ dⁿ -/
theorem najm (n : ℕ) (hn : n ≠ 0) {q : ℝ} (hq : 0 < q) : ∃ m, 0 < m ∧ m ^ n = q ∧ ∀ d, 0 < d → (q ≤ d ^ n ↔ m ≤ d) := by
  have e : (q ^ (1 / n : ℝ)) ^ n = q := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul hq.le, one_div_mul_cancel (by exact_mod_cast hn), Real.rpow_one]
  refine ⟨q ^ (1 / n : ℝ), by positivity, e, fun d hd => ?_⟩
  nth_rw 1 [← e]
  exact pow_le_pow_iff_left₀ (by positivity) hd.le hn

/-- Ravnina prereza; os palice gre skozi izhodišče, ‖q‖ je razdalja ρ od osi. -/
abbrev R2 := EuclideanSpace ℝ (Fin 2)

/-- Prerez cevi z notranjim premerom d in zunanjim D (d = 0: poln krog). -/
def kolobar (d D : ℝ) : Set R2 := {q | d / 2 ≤ ‖q‖ ∧ ‖q‖ ≤ D / 2}

/-- pomozno -/
theorem kol_mer (d D : ℝ) : MeasurableSet (kolobar d D) := by
  have : kolobar d D = (fun q : R2 => ‖q‖) ⁻¹' Icc (d / 2) (D / 2) := by ext; rfl
  rw [this]; exact measurable_norm measurableSet_Icc

/-- pomozno – Integral po krožno simetričnem prerezu v kolobarjih dA = 2πρ dρ -/
theorem radial {d D : ℝ} (f : ℝ → ℝ) (h0 : 0 ≤ d) (h : d ≤ D) : ∫ q in kolobar d D, f ‖q‖ = ∫ ρ in d / 2..D / 2, 2 * π * ρ * f ρ := by
  have a := integral_fun_norm_addHaar (volume : Measure R2) (fun r => (Icc (d / 2) (D / 2)).indicator f r)
  have e : (fun q : R2 => (Icc (d / 2) (D / 2)).indicator f ‖q‖) = (kolobar d D).indicator fun q => f ‖q‖ := by
    funext q; simp only [indicator]; rfl
  rw [e, integral_indicator (kol_mer d D)] at a
  have v : volume.real (Metric.ball (0 : R2) 1) = π := by simp [Measure.real, EuclideanSpace.volume_ball_fin_two, ENNReal.toReal_ofReal pi_pos.le]
  rw [a, v, intervalIntegral.integral_of_le (by linarith), ← integral_Icc_eq_integral_Ioc, ← integral_Ici_eq_integral_Ioi]
  have g : (fun y : ℝ => y ^ (Module.finrank ℝ R2 - 1) • (Icc (d / 2) (D / 2)).indicator f y) = (Icc (d / 2) (D / 2)).indicator fun y => y * f y := by
    funext y; by_cases hy : y ∈ Icc (d / 2) (D / 2) <;> simp [indicator, hy]
  have i : Ici (0 : ℝ) ∩ Icc (d / 2) (D / 2) = Icc (d / 2) (D / 2) :=
    inter_eq_self_of_subset_right fun x (hx : x ∈ Icc (d / 2) (D / 2)) => le_trans (by linarith) hx.1
  rw [g, setIntegral_indicator measurableSet_Icc, i]; simp only [mul_assoc, integral_const_mul]; simp

/-- pomozno – Zamenjava osi y in z -/
theorem zamenjava (P : Set R2) (hP : ∀ q : R2, (!₂[q 1, q 0] ∈ P ↔ q ∈ P)) : ∫ q in P, (q 0) ^ 2 = ∫ q in P, (q 1) ^ 2 := by
  let e : R2 ≃ₗᵢ[ℝ] R2 := LinearIsometryEquiv.piLpCongrLeft 2 ℝ ℝ (Equiv.swap 0 1)
  have h : ∀ q, e q = !₂[q 1, q 0] := fun q => by ext i; fin_cases i <;> simp [e, LinearIsometryEquiv.piLpCongrLeft_apply, Equiv.piCongrLeft'_apply]
  have := e.measurePreserving.setIntegral_preimage_emb e.toHomeomorph.measurableEmbedding (fun q => (q 1) ^ 2) P; rw [← this]
  have k : e ⁻¹' P = P := by ext q; rw [mem_preimage, h, hP]
  rw [k]; simp [h]

/-- Polarni vztrajnostni moment prereza: ∫ ρ² dA. -/
noncomputable def Jp (P : Set R2) : ℝ := ∫ q in P, ‖q‖ ^ 2

/-- Upogibni vztrajnostni moment prereza okoli osi z: ∫ y² dA. -/
noncomputable def Iz (P : Set R2) : ℝ := ∫ q in P, (q 0) ^ 2

/-- Upogibni vztrajnostni moment prereza okoli osi y: ∫ z² dA. -/
noncomputable def Iy (P : Set R2) : ℝ := ∫ q in P, (q 1) ^ 2

/-- pomozno -/
theorem kocka (a b : ℝ) : ∫ ρ in a..b, 2 * π * ρ * ρ ^ 2 = π / 2 * (b ^ 4 - a ^ 4) := by
  have e : (fun ρ : ℝ => 2 * π * ρ * ρ ^ 2) = fun ρ => 2 * π * ρ ^ 3 := by funext ρ; ring
  rw [e, intervalIntegral.integral_const_mul, integral_pow]; norm_num; ring

/-- pomozno -/
theorem jkol {d D : ℝ} (h : 0 ≤ d ∧ d ≤ D) : Jp (kolobar d D) = π * (D ^ 4 - d ^ 4) / 32 := by
  rw [Jp, radial (fun ρ => ρ ^ 2) h.1 h.2, kocka]; ring

/-- pomozno -/
theorem jkrog {d : ℝ} (h : 0 ≤ d) : Jp (kolobar 0 d) = π * d ^ 4 / 32 := by rw [jkol ⟨le_rfl, h⟩]; ring

/-- pomozno -/
theorem jpoz {d D : ℝ} (h : 0 ≤ d ∧ d < D) : 0 < Jp (kolobar d D) := by
  rw [jkol ⟨h.1, h.2.le⟩]; have := pow_lt_pow_left₀ h.2 h.1 four_ne_zero; have : 0 < D ^ 4 - d ^ 4 := by linarith
  have := pi_pos; positivity

/-- pomozno – Ploščina kolobarja -/
theorem ploscina {d D : ℝ} (h : 0 ≤ d ∧ d ≤ D) : volume.real (kolobar d D) = π * (D ^ 2 - d ^ 2) / 4 := by
  have := radial (fun _ => 1) h.1 h.2; rw [setIntegral_const, smul_eq_mul, mul_one] at this; rw [this]; simp only [mul_one]
  rw [intervalIntegral.integral_const_mul, integral_id]; ring

/-- pomozno -/
theorem kol_omejen (d D : ℝ) : IsCompact (kolobar d D) := by
  refine Metric.isCompact_of_isClosed_isBounded ?_ ((Metric.isBounded_closedBall (x := (0 : R2)) (r := D / 2)).subset fun q hq => by simpa using hq.2)
  exact (isClosed_Icc (a := d / 2) (b := D / 2)).preimage continuous_norm

/-- pomozno – J = I_y + I_z, za kolobar sta oba enaka -/
theorem dvai (d D : ℝ) : Jp (kolobar d D) = Iy (kolobar d D) + Iz (kolobar d D) ∧ Iy (kolobar d D) = Iz (kolobar d D) := by
  constructor
  · rw [Jp, Iy, Iz, ← integral_add]
    · refine integral_congr_ae (Filter.Eventually.of_forall fun q => ?_); simp [EuclideanSpace.norm_sq_eq, Fin.sum_univ_two]; ring
    · exact ((by fun_prop : Continuous fun q : R2 => (q 1) ^ 2).continuousOn).integrableOn_compact (kol_omejen d D)
    · exact ((by fun_prop : Continuous fun q : R2 => (q 0) ^ 2).continuousOn).integrableOn_compact (kol_omejen d D)
  · refine (zamenjava _ fun q => ?_).symm; simp [kolobar, EuclideanSpace.norm_eq, Fin.sum_univ_two, add_comm]

/-- pomozno -/
theorem ikrog {d : ℝ} (h : 0 ≤ d) : Iz (kolobar 0 d) = π * d ^ 4 / 64 := by
  have a := dvai 0 d; rw [jkrog h] at a; linarith [a.1, a.2]

/-- pomozno -/
theorem icev {d D : ℝ} (h : 0 ≤ d ∧ d ≤ D) : Iz (kolobar d D) = π * (D ^ 4 - d ^ 4) / 64 := by
  have a := dvai d D; rw [jkol h] at a; linarith [a.1, a.2]

/-- pomozno -/
theorem akrog {d : ℝ} (h : 0 ≤ d) : volume.real (kolobar 0 d) = π * d ^ 2 / 4 := by rw [ploscina ⟨le_rfl, h⟩]; ring

/-- Pravokotnik z višino h v smeri y in širino b v smeri z, težišče v izhodišču. -/
def prav (b h : ℝ) : Set R2 := {q | q 0 ∈ Icc (-(h / 2)) (h / 2) ∧ q 1 ∈ Icc (-(b / 2)) (b / 2)}

/-- pomozno – Integral produkta f(y)g(z) po pravokotniku -/
theorem prav_int {b h : ℝ} (hb : 0 ≤ b) (hh : 0 ≤ h) (f g : ℝ → ℝ) :
    ∫ q in prav b h, f (q 0) * g (q 1) = (∫ y in -(h / 2)..h / 2, f y) * ∫ z in -(b / 2)..b / 2, g z := by
  have m := (volume_preserving_finTwoArrow ℝ).comp (EuclideanSpace.volume_preserving_symm_measurableEquiv_toLp (Fin 2))
  have e := m.setIntegral_preimage_emb (MeasurableEquiv.measurableEmbedding ((MeasurableEquiv.toLp 2 (Fin 2 → ℝ)).symm.trans MeasurableEquiv.finTwoArrow))
    (fun q : ℝ × ℝ => f q.1 * g q.2) (Icc (-(h / 2)) (h / 2) ×ˢ Icc (-(b / 2)) (b / 2))
  rw [Measure.volume_eq_prod, setIntegral_prod_mul] at e
  rw [intervalIntegral.integral_of_le (by linarith), intervalIntegral.integral_of_le (by linarith), ← integral_Icc_eq_integral_Ioc, ← integral_Icc_eq_integral_Ioc, ← e]
  rfl

/-- pomozno -/
theorem iprav {b h : ℝ} (hb : 0 ≤ b) (hh : 0 ≤ h) : Iz (prav b h) = b * h ^ 3 / 12 ∧ Iy (prav b h) = h * b ^ 3 / 12 ∧ volume.real (prav b h) = b * h ∧
    ∫ q in prav b h, q 0 * q 1 = 0 := by
  have a := prav_int hb hh (fun y => y ^ 2) fun _ => 1
  have c := prav_int hb hh (fun _ => 1) fun y => y ^ 2
  have d := prav_int hb hh (fun _ => 1) fun _ => 1
  have e := prav_int hb hh (fun y => y) fun z => z
  simp only [mul_one, one_mul, integral_pow, intervalIntegral.integral_const, smul_eq_mul, setIntegral_const, integral_id] at a c d e
  refine ⟨a.trans ?_, c.trans ?_, d.trans ?_, e.trans ?_⟩ <;> norm_num <;> ring

/-- Upogibnica palice na [0, L]: odmik w, naklon w' in enačba EI·w'' = M(x). -/
structure Upogibnica (EI L : ℝ) (M w w' : ℝ → ℝ) : Prop where
  naklon : ∀ x ∈ Icc 0 L, HasDerivAt w (w' x) x
  ukrivljenost : ∀ x ∈ Icc 0 L, ∃ κ, HasDerivAt w' κ x ∧ EI * κ = M x

/-- Načini podpiranja: štirje Eulerjevi primeri in členkasta palica s prečko na sredini. -/
inductive Podpora | konzola | clenka | vpetoClenek | vpeta | precka

/-- Ravnovesna lega (w, w') palice pod osno tlačno silo F: upogibni moment M(x) iz ravnovesja in robni pogoji podpor. Sila deluje v osi nedeformirane palice (pri konzoli v osi
premaknjenega vrha w(L) = δ); Q, M₀, R so neznane reakcije podpor (prečna sila členka, vpetostni moment, sila prečke, od katere gre polovica v vsak členek). -/
def Lega : Podpora → (EI L F : ℝ) → (w w' : ℝ → ℝ) → Prop
  | .clenka, EI, L, F, w, w' => Upogibnica EI L (fun x => -F * w x) w w' ∧ w 0 = 0 ∧ w L = 0
  | .konzola, EI, L, F, w, w' => Upogibnica EI L (fun x => F * (w L - w x)) w w' ∧ w 0 = 0 ∧ w' 0 = 0
  | .vpetoClenek, EI, L, F, w, w' => ∃ Q, Upogibnica EI L (fun x => -F * w x + Q * (L - x)) w w' ∧ w 0 = 0 ∧ w' 0 = 0 ∧ w L = 0
  | .vpeta, EI, L, F, w, w' => ∃ M₀ Q, Upogibnica EI L (fun x => -F * w x + M₀ + Q * x) w w' ∧ w 0 = 0 ∧ w' 0 = 0 ∧ w L = 0 ∧ w' L = 0
  | .precka, EI, L, F, w, w' => ∃ R, Upogibnica EI L (fun x => -F * w x + R / 2 * min x (L - x)) w w' ∧ w 0 = 0 ∧ w (L / 2) = 0 ∧ w L = 0

/-- Pri sili F obstaja ukrivljena ravnovesna lega. -/
def Ukrivljena (p : Podpora) (EI L F : ℝ) : Prop := ∃ w w', Lega p EI L F w w' ∧ ∃ x ∈ Icc 0 L, w x ≠ 0

/-- Kritična sila: najmanjša tlačna sila z ukrivljeno ravnovesno lego. -/
def Krit (p : Podpora) (E I L F : ℝ) : Prop := IsLeast {F | 0 < F ∧ Ukrivljena p (E * I) L F} F

/-- Eulerjev obrazec z uklonsko dolžino Lu. -/
noncomputable def Fe (E I Lu : ℝ) : ℝ := π ^ 2 * E * I / Lu ^ 2

/-- pomozno – Odvod funkcije c + qx + a cos kx + b sin kx in njenega odvoda -/
theorem odvW (k c q a b x : ℝ) : HasDerivAt (fun x => c + q * x + a * cos (k * x) + b * sin (k * x)) (q - a * k * sin (k * x) + b * k * cos (k * x)) x ∧
    HasDerivAt (fun x => q - a * k * sin (k * x) + b * k * cos (k * x)) (-k ^ 2 * (a * cos (k * x) + b * sin (k * x))) x := by
  have l : HasDerivAt (fun x => k * x) k x := by simpa using (hasDerivAt_id x).const_mul k
  have s := (hasDerivAt_sin (k * x)).comp x l; have co := (hasDerivAt_cos (k * x)).comp x l; constructor
  · refine ((((hasDerivAt_id x).const_mul q).const_add c).add (co.const_mul a) |>.add (s.const_mul b)).congr_deriv ?_
    ring
  · refine (((s.const_mul (a * k)).const_sub q).add (co.const_mul (b * k))).congr_deriv ?_
    ring

/-- pomozno – Splošna rešitev enačbe w'' = −k²w + k²(c + qx) na [0, L] (razlika do nastavka ima konstantno »energijo« k²g² + g'² = 0) -/
theorem resi {k L c q : ℝ} {w w' : ℝ → ℝ} (hk : k ≠ 0) (a : ∀ x ∈ Icc 0 L, HasDerivAt w (w' x) x) (b : ∀ x ∈ Icc 0 L, HasDerivAt w' (-k ^ 2 * w x + k ^ 2 * (c + q * x)) x) :
    ∀ x ∈ Icc 0 L, w x = c + q * x + (w 0 - c) * cos (k * x) + (w' 0 - q) / k * sin (k * x) ∧ w' x = q - (w 0 - c) * k * sin (k * x) + (w' 0 - q) * cos (k * x) := by
  let W := fun x => c + q * x + (w 0 - c) * cos (k * x) + (w' 0 - q) / k * sin (k * x)
  let W' := fun x => q - (w 0 - c) * k * sin (k * x) + (w' 0 - q) / k * k * cos (k * x)
  have hW := fun x => odvW k c q (w 0 - c) ((w' 0 - q) / k) x
  have d : ∀ x ∈ Icc 0 L, HasDerivAt (fun x => k ^ 2 * (w x - W x) ^ 2 + (w' x - W' x) ^ 2) 0 x := fun x hx => by
    refine ((((a x hx).sub (hW x).1).pow 2 |>.const_mul (k ^ 2)).add (((b x hx).sub (hW x).2).pow 2)).congr_deriv ?_; simp only [Pi.sub_apply, W, W']; push_cast; ring
  have e := constant_of_has_deriv_right_zero (fun x hx => (d x hx).continuousAt.continuousWithinAt) fun x hx => (d x ⟨hx.1, hx.2.le⟩).hasDerivWithinAt
  intro x hx; have h := e x hx; have z : k ^ 2 * (w 0 - W 0) ^ 2 + (w' 0 - W' 0) ^ 2 = 0 := by simp [W, W', hk]
  rw [z] at h; obtain ⟨h1, h2⟩ := (add_eq_zero_iff_of_nonneg (by positivity) (sq_nonneg _)).1 h
  replace h1 := (mul_eq_zero.1 h1).resolve_left (pow_ne_zero 2 hk)
  refine ⟨sub_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 h1), ?_⟩; rw [sub_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 h2)]; simp only [W']; rw [div_mul_cancel₀ _ hk]

/-- pomozno -/
theorem izk {B F : ℝ} (hB : 0 < B) (hF : 0 < F) : ∃ k, 0 < k ∧ F = k ^ 2 * B :=
  ⟨√(F / B), by positivity, by rw [sq_sqrt (by positivity)]; field_simp⟩

/-- pomozno – Iz upogibnice s silo F = k²B dobimo enačbo za `resi` -/
theorem upr {B L k c q : ℝ} {M w w' : ℝ → ℝ} (hB : 0 < B) (h : Upogibnica B L M w w') (hM : ∀ x ∈ Icc 0 L, M x = B * (-k ^ 2 * w x + k ^ 2 * (c + q * x))) :
    ∀ x ∈ Icc 0 L, HasDerivAt w' (-k ^ 2 * w x + k ^ 2 * (c + q * x)) x := fun x hx => by
  obtain ⟨κ, a, b⟩ := h.ukrivljenost x hx; rw [hM x hx] at b; rwa [← mul_left_cancel₀ hB.ne' b]

/-- pomozno – Nastavek c + qx + a cos kx + b sin kx je upogibnica za M = −k²B(a cos kx + b sin kx) -/
theorem nast (B L k c q a b : ℝ) {M : ℝ → ℝ} (hM : ∀ x ∈ Icc 0 L, M x = B * (-k ^ 2 * (a * cos (k * x) + b * sin (k * x)))) :
    Upogibnica B L M (fun x => c + q * x + a * cos (k * x) + b * sin (k * x)) (fun x => q - a * k * sin (k * x) + b * k * cos (k * x)) :=
  ⟨fun x _ => (odvW k c q a b x).1, fun x hx => ⟨_, (odvW k c q a b x).2, (hM x hx).symm⟩⟩

/-- pomozno -/
theorem sinpoz {u : ℝ} (h : 0 < u) (h' : u ≤ π) : u * cos u < sin u := by
  rcases lt_or_ge u (π / 2) with a | a
  · have := lt_tan h a; have c := cos_pos_of_mem_Ioo ⟨by linarith, a⟩; rwa [tan_eq_sin_div_cos, lt_div_iff₀ c] at this
  · have c := cos_nonpos_of_pi_div_two_le_of_le a (by linarith [pi_pos]); have s := sin_nonneg_of_nonneg_of_le_pi h.le h'
    rcases h'.lt_or_eq with l | l
    · nlinarith [sin_pos_of_pos_of_lt_pi h l]
    · rw [l]; simp [pi_pos]

/-- pomozno – Členkasta palica: ukrivljena lega je sinusna in obstaja natanko pri sin kL = 0 -/
theorem cl_oblika {B L k : ℝ} {w w' : ℝ → ℝ} (hB : 0 < B) (hk : 0 < k) (h : Lega .clenka B L (k ^ 2 * B) w w') :
    ∀ x ∈ Icc 0 L, w x = w' 0 / k * sin (k * x) := by
  obtain ⟨u, h0, -⟩ := h; intro x hx; have := (resi (c := 0) (q := 0) hk.ne' u.naklon (upr hB u fun x _ => by ring) x hx).1; rw [this, h0]; ring

/-- pomozno -/
theorem cl_iff {B L k : ℝ} (hB : 0 < B) (hL : 0 < L) (hk : 0 < k) : Ukrivljena .clenka B L (k ^ 2 * B) ↔ sin (k * L) = 0 := by
  constructor
  · rintro ⟨w, w', h, x, hx, hw⟩; have o := cl_oblika hB hk h; have e := o L ⟨hL.le, le_rfl⟩; rw [h.2.2] at e
    rcases mul_eq_zero.1 e.symm with e | e
    · exact (hw (by rw [o x hx, e, zero_mul])).elim
    · exact e
  · intro s; refine ⟨_, _, ⟨nast B L k 0 0 0 1 fun x _ => by ring, by simp, by simp [s]⟩, π / 2 / (k + π / (2 * L)), ?_, ?_⟩
    · have := pi_pos; refine ⟨by positivity, ?_⟩; rw [div_le_iff₀ (by positivity)]; have : L * (k + π / (2 * L)) = L * k + π / 2 := by field_simp
      rw [this]; nlinarith [mul_pos hL hk]
    · have := pi_pos; have : 0 < sin (k * (π / 2 / (k + π / (2 * L)))) := by
        refine sin_pos_of_pos_of_lt_pi (by positivity) ?_; rw [← mul_div_assoc, div_lt_iff₀ (by positivity)]
        have : π * (k + π / (2 * L)) = π * k + π * (π / (2 * L)) := by ring
        rw [this]; have : 0 < π * (π / (2 * L)) := by positivity
        nlinarith [mul_pos pi_pos hk]
      simp [this.ne']

/-- pomozno -/
theorem sin0 {u : ℝ} (hu : 0 < u) : sin u = 0 ↔ ∃ n : ℕ, 1 ≤ n ∧ u = n * π := by
  rw [sin_eq_zero_iff]; constructor
  · rintro ⟨m, hm⟩; have : 0 < m := by have : (0 : ℝ) < m := pos_of_mul_pos_left (hm ▸ hu) pi_pos.le; exact_mod_cast this
    lift m to ℕ using this.le
    exact ⟨m, by exact_mod_cast this, by rw [← hm]; norm_cast⟩
  · rintro ⟨n, -, h⟩; exact ⟨n, by rw [h]; norm_cast⟩

/-- pomozno – Eulerjeve sile členkaste palice -/
theorem cl_sile {B L F : ℝ} (hB : 0 < B) (hL : 0 < L) (hF : 0 < F) : Ukrivljena .clenka B L F ↔ ∃ n : ℕ, 1 ≤ n ∧ F = n ^ 2 * π ^ 2 * B / L ^ 2 := by
  obtain ⟨k, hk, rfl⟩ := izk hB hF; rw [cl_iff hB hL hk, sin0 (by positivity)]; have hp := pi_pos
  refine exists_congr fun n => and_congr_right fun _ => ⟨fun h => ?_, fun h => ?_⟩
  · have : k = n * π / L := by rw [← h]; field_simp
    rw [this]; field_simp
  · have : (k * L) ^ 2 = (n * π) ^ 2 := by field_simp at h; rw [mul_pow, mul_pow]; linear_combination h
    exact (pow_left_inj₀ (by positivity) (by positivity) two_ne_zero).1 this

/-- pomozno -/
theorem kvk {B L u k : ℝ} (hB : 0 < B) (hL : 0 < L) (hu : 0 < u) (hk : 0 < k) : u ^ 2 * B / L ^ 2 ≤ k ^ 2 * B ↔ u ≤ k * L := by
  rw [div_le_iff₀ (by positivity), show k ^ 2 * B * L ^ 2 = (k * L) ^ 2 * B by ring, mul_le_mul_iff_left₀ hB, pow_le_pow_iff_left₀ hu.le (by positivity) two_ne_zero]

/-- pomozno – Najmanjša sila iz najmanjšega u = kL -/
theorem najmanjsa {p : Podpora} {B L u : ℝ} (hB : 0 < B) (hL : 0 < L) (hu : 0 < u) (a : Ukrivljena p B L ((u / L) ^ 2 * B))
    (b : ∀ k, 0 < k → Ukrivljena p B L (k ^ 2 * B) → u ≤ k * L) : IsLeast {F | 0 < F ∧ Ukrivljena p B L F} (u ^ 2 * B / L ^ 2) := by
  refine ⟨⟨by positivity, by rwa [show u ^ 2 * B / L ^ 2 = (u / L) ^ 2 * B by ring]⟩, ?_⟩; rintro F ⟨hF, h⟩; obtain ⟨k, hk, rfl⟩ := izk hB hF
  exact (kvk hB hL hu hk).2 (b k hk h)

/-- pomozno -/
theorem kr_cl {B L : ℝ} (hB : 0 < B) (hL : 0 < L) : IsLeast {F | 0 < F ∧ Ukrivljena .clenka B L F} (π ^ 2 * B / L ^ 2) := by
  refine najmanjsa hB hL pi_pos ((cl_iff hB hL (by have := pi_pos; positivity)).2 ?_) fun k hk h => ?_
  · rw [div_mul_cancel₀ _ hL.ne', sin_pi]
  · obtain ⟨n, hn, e⟩ := (sin0 (by positivity)).1 ((cl_iff hB hL hk).1 h); rw [e]; have : (1 : ℝ) ≤ n := by exact_mod_cast hn
    nlinarith [pi_pos]

/-- pomozno – Konzola: w = δ(1 − cos kx) -/
theorem ko_oblika {B L k : ℝ} {w w' : ℝ → ℝ} (hB : 0 < B) (hk : 0 < k) (h : Lega .konzola B L (k ^ 2 * B) w w') :
    ∀ x ∈ Icc 0 L, w x = w L * (1 - cos (k * x)) := by
  obtain ⟨u, h0, h1⟩ := h; intro x hx; have := (resi (c := w L) (q := 0) hk.ne' u.naklon (upr hB u fun x _ => by ring) x hx).1; rw [this, h0, h1]; ring

/-- pomozno -/
theorem ko_iff {B L k : ℝ} (hB : 0 < B) (hL : 0 < L) (hk : 0 < k) : Ukrivljena .konzola B L (k ^ 2 * B) ↔ cos (k * L) = 0 := by
  constructor
  · rintro ⟨w, w', h, x, hx, hw⟩; have o := ko_oblika hB hk h; have e := o L ⟨hL.le, le_rfl⟩; have : w L * cos (k * L) = 0 := by linarith
    rcases mul_eq_zero.1 this with e | e
    · exact (hw (by rw [o x hx, e, zero_mul])).elim
    · exact e
  · intro s; exact ⟨_, _, ⟨nast B L k 1 0 (-1) 0 fun x _ => by rw [s]; ring, by simp, by simp⟩, L, ⟨hL.le, le_rfl⟩, by simp [s]⟩

/-- pomozno -/
theorem cos0 {u : ℝ} (hu : 0 < u) (h : cos u = 0) : π / 2 ≤ u := by
  by_contra c
  exact (cos_pos_of_mem_Ioo ⟨by linarith [pi_pos], not_le.1 c⟩).ne' h

/-- pomozno -/
theorem kr_ko {B L : ℝ} (hB : 0 < B) (hL : 0 < L) : IsLeast {F | 0 < F ∧ Ukrivljena .konzola B L F} ((π / 2) ^ 2 * B / L ^ 2) := by
  have := pi_pos; refine najmanjsa hB hL (by positivity) ((ko_iff hB hL (by positivity)).2 ?_) fun k hk h => cos0 (by positivity) ((ko_iff hB hL hk).1 h)
  rw [div_mul_cancel₀ _ hL.ne', cos_pi_div_two]

/-- pomozno – Če je palica ravna (w = 0), je moment v notranjosti nič -/
theorem nenic {B L : ℝ} {M w w' : ℝ → ℝ} (h : Upogibnica B L M w w') (c : ∀ x ∈ Icc 0 L, w x = 0) (x : ℝ) (hx : x ∈ Ioo 0 L) : M x = 0 := by
  have d : ∀ y ∈ Ioo 0 L, w' y = 0 := fun y hy => by
    have z : w =ᶠ[nhds y] fun _ => 0 := Filter.eventually_of_mem (Ioo_mem_nhds hy.1 hy.2) fun z hz => c z ⟨hz.1.le, hz.2.le⟩
    exact (h.naklon y ⟨hy.1.le, hy.2.le⟩).unique ((hasDerivAt_const y (0 : ℝ)).congr_of_eventuallyEq z)
  obtain ⟨κ, a, b⟩ := h.ukrivljenost x ⟨hx.1.le, hx.2.le⟩; have z : w' =ᶠ[nhds x] fun _ => 0 := Filter.eventually_of_mem (Ioo_mem_nhds hx.1 hx.2) d
  rw [← b, a.unique ((hasDerivAt_const x (0 : ℝ)).congr_of_eventuallyEq z), mul_zero]

/-- pomozno – Vpeto–členek: ukrivljena lega natanko pri sin u = u cos u, u = kL -/
theorem vc_iff {B L k : ℝ} (hB : 0 < B) (hL : 0 < L) (hk : 0 < k) : Ukrivljena .vpetoClenek B L (k ^ 2 * B) ↔ sin (k * L) = k * L * cos (k * L) := by
  constructor
  · rintro ⟨w, w', ⟨Q, u, h0, h1, hl⟩, x, hx, hw⟩
    have o := resi (c := Q * L / (k ^ 2 * B)) (q := -(Q / (k ^ 2 * B))) hk.ne' u.naklon (upr hB u fun x _ => by field_simp; ring); rw [h0, h1] at o
    have o' : ∀ x ∈ Icc 0 L, w x = Q / (k ^ 2 * B) * (L - x - L * cos (k * x) + sin (k * x) / k) := fun x hx => by rw [(o x hx).1]; ring
    have e := o' L ⟨hL.le, le_rfl⟩; rw [hl] at e
    rcases mul_eq_zero.1 e.symm with e | e
    · exact (hw (by rw [o' x hx, e, zero_mul])).elim
    · field_simp at e; rw [mul_comm k L]; linear_combination e
  · intro s
    have n := nast B L k L (-1) (-L) (1 / k) (M := fun x => -(k ^ 2 * B) * (L + -1 * x + -L * cos (k * x) + 1 / k * sin (k * x)) + k ^ 2 * B * (L - x)) fun x _ => by ring
    refine ⟨_, _, ⟨k ^ 2 * B, n, by simp, by simp [hk.ne'], ?_⟩, ?_⟩
    · rw [s]; field_simp; ring
    · by_contra c
      push Not at c; have a := nenic n c (L / 2) ⟨by linarith, by linarith⟩; rw [c (L / 2) ⟨by linarith, by linarith⟩, mul_zero, zero_add, sub_half] at a
      exact (by positivity : 0 < k ^ 2 * B * (L / 2)).ne' a

/-- pomozno -/
theorem dtan (u : ℝ) : HasDerivAt (fun u => sin u - u * cos u) (u * sin u) u := by
  refine ((hasDerivAt_sin u).sub ((hasDerivAt_id u).mul (hasDerivAt_cos u))).congr_deriv ?_; simp

/-- pomozno – Najmanjša pozitivna rešitev enačbe tan u = u je u₀ ≈ 4,49 -/
theorem u0 : ∃ u : ℝ, 3 * π / 2 - 0.25 < u ∧ u < 3 * π / 2 - 0.2 ∧ sin u = u * cos u ∧ ∀ v, 0 < v → sin v = v * cos v → u ≤ v := by
  have p := pi_meji; have t : ∀ e : ℝ, sin (3 * π / 2 - e) = -cos e ∧ cos (3 * π / 2 - e) = -sin e := fun e => by
    rw [show 3 * π / 2 - e = π / 2 - e + π by ring, sin_add_pi, cos_add_pi, sin_pi_div_two_sub, cos_pi_div_two_sub]; exact ⟨rfl, rfl⟩
  have a1 := abs_le.1 (sin_bound (x := 0.25) (by norm_num [abs_of_pos])); have a2 := abs_le.1 (cos_bound (x := 0.25) (by norm_num [abs_of_pos]))
  have b1 := abs_le.1 (sin_bound (x := 0.2) (by norm_num [abs_of_pos])); have b2 := abs_le.1 (cos_bound (x := 0.2) (by norm_num [abs_of_pos]))
  norm_num [abs_of_pos] at a1 a2 b1 b2; have c : ContinuousOn (fun u : ℝ => sin u - u * cos u) (Icc (3 * π / 2 - 0.25) (3 * π / 2 - 0.2)) := by fun_prop
  have m := intermediate_value_Ioo' (by linarith) c
  have o : (0 : ℝ) ∈ Ioo (sin (3 * π / 2 - 0.2) - (3 * π / 2 - 0.2) * cos (3 * π / 2 - 0.2)) (sin (3 * π / 2 - 0.25) - (3 * π / 2 - 0.25) * cos (3 * π / 2 - 0.25)) := by
    rw [(t _).1, (t _).1, (t _).2, (t _).2]; norm_num
    constructor <;> nlinarith [a1.1, a1.2, a2.1, a2.2, b1.1, b1.2, b2.1, b2.2]
  obtain ⟨u, ⟨h1, h2⟩, h⟩ := m o; refine ⟨u, h1, h2, by linarith, fun v hv e => ?_⟩
  by_contra l
  rcases le_or_gt v π with q | q
  · exact (sinpoz hv q).ne' e
  · have s : StrictAntiOn (fun u : ℝ => sin u - u * cos u) (Icc π (2 * π)) := by
      refine strictAntiOn_of_deriv_neg (convex_Icc _ _) (by fun_prop) fun x hx => ?_
      rw [interior_Icc] at hx; rw [(dtan x).deriv]; have : sin x < 0 := by
        have := sin_pos_of_pos_of_lt_pi (x := x - π) (by linarith [hx.1]) (by linarith [hx.2]); rw [sin_sub_pi] at this; linarith
      nlinarith [hx.1]
    have := s ⟨q.le, by linarith [not_le.1 l]⟩ ⟨by linarith, by linarith⟩ (not_le.1 l); dsimp only at this h; linarith

/-- pomozno – Vpeto–vpeto: pod kL = 2π je mogoča samo ravna lega -/
theorem vv_meja {B L k : ℝ} (hB : 0 < B) (hL : 0 < L) (hk : 0 < k) (h : Ukrivljena .vpeta B L (k ^ 2 * B)) : 2 * π ≤ k * L := by
  obtain ⟨w, w', ⟨M₀, Q, u, h0, h1, hl, hl'⟩, x, hx, hw⟩ := h
  by_contra l
  have o := resi (c := M₀ / (k ^ 2 * B)) (q := Q / (k ^ 2 * B)) hk.ne' u.naklon (upr hB u fun x _ => by field_simp; ring); rw [h0, h1] at o
  generalize M₀ / (k ^ 2 * B) = c at o; generalize Q / (k ^ 2 * B) = q at o; obtain ⟨e1, e2⟩ := o L ⟨hL.le, le_rfl⟩; rw [hl] at e1; rw [hl'] at e2
  obtain ⟨v, hv⟩ : ∃ v, v = k * L / 2 := ⟨_, rfl⟩; have v0 : 0 < v := by rw [hv]; positivity
  have v1 : v < π := by linarith [not_le.1 l]
  rw [show k * L = 2 * v by linarith, sin_two_mul, cos_two_mul] at e1 e2; have s := sin_pos_of_pos_of_lt_pi v0 v1; have s2 := sin_sq_add_cos_sq v; have g := sinpoz v0 v1.le
  -- momentna in pomikovna enačba, deljeni s sin v
  have f2 : c * k * cos v + q * sin v = 0 := by
    refine mul_left_cancel₀ (mul_pos two_pos s).ne' ?_; linear_combination -e2 + 2 * q * s2
  have f1 : c * k * sin v ^ 2 + q * (v - sin v * cos v) = 0 := by
    have : k * L = 2 * v := by linarith
    have e : (0 : ℝ) * k = (c + q * L + (0 - c) * (2 * cos v ^ 2 - 1) + (0 - q) / k * (2 * sin v * cos v)) * k := by rw [← e1]
    field_simp at e; linear_combination -(1 / 2 : ℝ) * e + c * k * s2 - q / 2 * this
  have q0 : q = 0 := by
    have : q * (sin v - v * cos v) = 0 := by linear_combination sin v ^ 2 * f2 - cos v * f1 - q * sin v * s2
    exact (mul_eq_zero.1 this).resolve_right (by linarith)
  have c0 : c = 0 := by
    rw [q0, zero_mul, add_zero] at f1; exact (mul_eq_zero.1 ((mul_eq_zero.1 f1).resolve_right (by positivity))).resolve_right hk.ne'
  exact hw (by rw [(o x hx).1, q0, c0]; ring)

/-- pomozno -/
theorem kr_vv {B L : ℝ} (hB : 0 < B) (hL : 0 < L) : IsLeast {F | 0 < F ∧ Ukrivljena .vpeta B L F} ((2 * π) ^ 2 * B / L ^ 2) := by
  have := pi_pos; refine najmanjsa hB hL (by positivity) ?_ fun k hk h => vv_meja hB hL hk h
  have e : 2 * π / L * L = 2 * π := by field_simp
  exact ⟨_, _, ⟨(2 * π / L) ^ 2 * B, 0, nast B L (2 * π / L) 1 0 (-1) 0 fun x _ => by ring, by simp, by simp, by simp [e], by simp [e]⟩, L / 2, ⟨by linarith, by linarith⟩, by
    rw [show 2 * π / L * (L / 2) = π by field_simp]; norm_num⟩

/-- pomozno – Prečka na sredini: pod kL = 2π je mogoča samo ravna lega -/
theorem pr_meja {B L k : ℝ} (hB : 0 < B) (hL : 0 < L) (hk : 0 < k) (h : Ukrivljena .precka B L (k ^ 2 * B)) : 2 * π ≤ k * L := by
  obtain ⟨w, w', ⟨R, u, h0, hm, hl⟩, x, hx, hw⟩ := h
  by_contra l
  have o := resi (L := L / 2) (c := 0) (q := R / 2 / (k ^ 2 * B)) hk.ne' (fun x hx => u.naklon x ⟨hx.1, by linarith [hx.2]⟩) (fun x hx => by
    obtain ⟨κ, a, b⟩ := u.ukrivljenost x ⟨hx.1, by linarith [hx.2]⟩; rw [min_eq_left (by linarith [hx.2])] at b; refine a.congr_deriv (mul_left_cancel₀ hB.ne' ?_)
    rw [b]; field_simp; ring)
  have z : ∀ x, HasDerivAt (fun x => L - x) (-1) x := fun x => by simpa using (hasDerivAt_id x).const_sub L
  have o2 := resi (w := fun y => w (L - y)) (w' := fun y => -w' (L - y)) (L := L / 2) (c := 0) (q := R / 2 / (k ^ 2 * B)) hk.ne'
    (fun x hx => ((u.naklon (L - x) ⟨by linarith [hx.2], by linarith [hx.1]⟩).comp x (z x)).congr_deriv (by ring)) (fun x hx => by
    obtain ⟨κ, a, b⟩ := u.ukrivljenost (L - x) ⟨by linarith [hx.2], by linarith [hx.1]⟩; rw [min_eq_right (by linarith [hx.2])] at b
    refine (a.comp x (z x)).neg.congr_deriv (mul_left_cancel₀ hB.ne' ?_); rw [show B * -(κ * -1) = B * κ by ring, b]; field_simp; ring)
  simp only [sub_zero, hl, h0, mul_zero, zero_mul, zero_add, add_zero, zero_sub, neg_zero, sub_self] at o o2; generalize R / 2 / (k ^ 2 * B) = r at o o2
  obtain ⟨a1, a2⟩ := o (L / 2) ⟨by linarith, le_rfl⟩; obtain ⟨b1, b2⟩ := o2 (L / 2) ⟨by linarith, le_rfl⟩; rw [sub_half, hm] at b1; rw [sub_half] at b2; rw [hm] at a1
  have v0 : 0 < k * (L / 2) := by positivity
  have v1 : k * (L / 2) < π := by linarith [not_le.1 l]
  generalize hvv : k * (L / 2) = v at *; have s := sin_pos_of_pos_of_lt_pi v0 v1; have g := sinpoz v0 v1.le
  have e : (w' 0 - r) / k = (-w' L - r) / k := mul_right_cancel₀ s.ne' (by linarith); have e' : w' 0 - r = -w' L - r := by field_simp at e; exact e
  rw [← e'] at b2; have r1 : r + (w' 0 - r) * cos v = 0 := by linarith
  have r2 : r * v + (w' 0 - r) * sin v = 0 := by field_simp at a1; linear_combination -a1 / 2 - r * hvv
  have A : w' 0 - r = 0 := by
    have : (w' 0 - r) * (sin v - v * cos v) = 0 := by linear_combination r2 - v * r1
    exact (mul_eq_zero.1 this).resolve_right (by linarith)
  have r0 : r = 0 := by rw [A] at r1; linarith
  rcases le_total x (L / 2) with q | q
  · exact hw (by rw [(o x ⟨hx.1, q⟩).1, A, r0]; ring)
  · have := (o2 (L - x) ⟨by linarith [hx.2], by linarith⟩).1; rw [sub_sub_cancel, ← e', A, r0] at this; exact hw (by rw [this]; ring)

/-- pomozno -/
theorem kr_pr {B L : ℝ} (hB : 0 < B) (hL : 0 < L) : IsLeast {F | 0 < F ∧ Ukrivljena .precka B L F} ((2 * π) ^ 2 * B / L ^ 2) := by
  have := pi_pos; refine najmanjsa hB hL (by positivity) ?_ fun k hk h => pr_meja hB hL hk h
  have e : 2 * π / L * L = 2 * π := by field_simp
  have e2 : 2 * π / L * (L / 2) = π := by field_simp
  exact ⟨_, _, ⟨0, nast B L (2 * π / L) 0 0 0 1 fun x _ => by ring, by simp, by simp [e2], by simp [e]⟩, L / 4, ⟨by linarith, by linarith⟩, by
    rw [show 2 * π / L * (L / 4) = π / 2 by field_simp; norm_num]; norm_num⟩

/-- pomozno – Koeficienti uklonske dolžine vseh podpor -/
theorem beta_obstaja : ∃ β : Podpora → ℝ, (β .konzola = 2 ∧ β .clenka = 1 ∧ |β .vpetoClenek - 0.7| < 0.005 ∧ β .vpeta = 1 / 2 ∧ β .precka = 1 / 2) ∧
    ∀ p E I L, 0 < E → 0 < I → 0 < L → Krit p E I L (Fe E I (β p * L)) := by
  obtain ⟨u, h1, h2, h3, h4⟩ := u0; have p := pi_meji; have u0 : 0 < u := by linarith
  refine ⟨fun | .konzola => 2 | .clenka => 1 | .vpetoClenek => π / u | .vpeta => 1 / 2 | .precka => 1 / 2, ⟨rfl, rfl, ?_, rfl, rfl⟩, ?_⟩
  · exact ulo rfl u0 (by linarith) (by linarith)
  · intro p E I L hE hI hL; have hB : 0 < E * I := by positivity
    cases p <;> dsimp only [Krit, Fe]
    · convert kr_ko hB hL using 1; field_simp
    · convert kr_cl hB hL using 1; field_simp
    · have k : IsLeast {F | 0 < F ∧ Ukrivljena .vpetoClenek (E * I) L F} (u ^ 2 * (E * I) / L ^ 2) := by
        refine najmanjsa hB hL u0 ((vc_iff hB hL (by positivity)).2 ?_) fun k hk h => h4 _ (by positivity) ((vc_iff hB hL hk).1 h)
        rw [div_mul_cancel₀ _ hL.ne']; exact h3
      convert k using 1; have := pi_pos; field_simp
    · convert kr_vv hB hL using 1; field_simp
    · convert kr_pr hB hL using 1; field_simp

/-- Koeficient uklonske dolžine β; vrednosti in pomen (najmanjša sila z ukrivljeno lego je π²EI/(βL)²) sta izrek `beta_obstaja`. -/
noncomputable def β : Podpora → ℝ := beta_obstaja.choose

/-- pomozno -/
theorem beta : β .konzola = 2 ∧ β .clenka = 1 ∧ |β .vpetoClenek - 0.7| < 0.005 ∧ β .vpeta = 1 / 2 ∧ β .precka = 1 / 2 := beta_obstaja.choose_spec.1

/-- pomozno -/
theorem krit (p : Podpora) {E I L : ℝ} (h : 0 < E ∧ 0 < I ∧ 0 < L) : Krit p E I L (Fe E I (β p * L)) := beta_obstaja.choose_spec.2 p E I L h.1 h.2.1 h.2.2

/-- pomozno -/
theorem krE {p : Podpora} {E I L F : ℝ} (h : 0 < E ∧ 0 < I ∧ 0 < L) (k : Krit p E I L F) : F = Fe E I (β p * L) := k.unique (krit p h)

/-- pomozno -/
theorem pi_kub : 31.00625 < π ^ 3 ∧ π ^ 3 < 31.00629 := by 
  have p := pi_meji; exact ⟨lt_trans (by norm_num) (pow_lt_pow_left₀ p.1 (by norm_num) three_ne_zero), (pow_lt_pow_left₀ p.2 pi_pos.le three_ne_zero).trans (by norm_num)⟩

/-- pomozno – Približek večkratnika π² -/
theorem kpi2 {x k a e : ℝ} (h : x = k * π ^ 2) (b : 0 ≤ k ∧ a - e < k * 9.86959 ∧ k * 9.86961 < a + e) : |x - a| < e := by
  have := mul_le_mul_of_nonneg_left pi_kv.1.le b.1; have := mul_le_mul_of_nonneg_left pi_kv.2.le b.1; rw [h, abs_lt]; constructor <;> linarith [b.2.1, b.2.2]

/-- pomozno – Približek večkratnika π³ -/
theorem kpi3 {x k a e : ℝ} (h : x = k * π ^ 3) (b : 0 ≤ k ∧ a - e < k * 31.00625 ∧ k * 31.00629 < a + e) : |x - a| < e := by
  have := mul_le_mul_of_nonneg_left pi_kub.1.le b.1; have := mul_le_mul_of_nonneg_left pi_kub.2.le b.1; rw [h, abs_lt]; constructor <;> linarith [b.2.1, b.2.2]

/-- pomozno -/
theorem okh {E d L : ℝ} (h : 0 < E ∧ 0 < d ∧ 0 < L) : 0 < E ∧ 0 < Iz (kolobar 0 d) ∧ 0 < L :=
  ⟨h.1, by rw [ikrog h.2.1.le]; have := pi_pos; have := h.2.1; positivity, h.2.2⟩

/-- pomozno -/
theorem krC {E I L F : ℝ} (h : 0 < E ∧ 0 < I ∧ 0 < L) (k : Krit .clenka E I L F) : F = π ^ 2 * E * I / L ^ 2 := by rw [krE h k, Fe, beta.2.1, one_mul]

/-- pomozno -/
theorem krK {E I L F : ℝ} (h : 0 < E ∧ 0 < I ∧ 0 < L) (k : Krit .konzola E I L F) : F = π ^ 2 * E * I / (2 * L) ^ 2 := by rw [krE h k, Fe, beta.1]

/-- pomozno -/
theorem krP {E I L F : ℝ} (h : 0 < E ∧ 0 < I ∧ 0 < L) (k : Krit .precka E I L F) : F = π ^ 2 * E * I / (L / 2) ^ 2 := by
  rw [krE h k, Fe, beta.2.2.2.2, one_div_mul_eq_div]

/-- pomozno – Členkasta polna okrogla palica -/
theorem okrC {E d L F : ℝ} (h : 0 < E ∧ 0 < d ∧ 0 < L) (k : Krit .clenka E (Iz (kolobar 0 d)) L F) : F = E * d ^ 4 / (64 * L ^ 2) * π ^ 3 := by
  rw [krC (okh h) k, ikrog h.2.1.le]; have := h.2.2; field_simp

/-- pomozno – Okrogla konzola -/
theorem okrK {E d L F : ℝ} (h : 0 < E ∧ 0 < d ∧ 0 < L) (k : Krit .konzola E (Iz (kolobar 0 d)) L F) : F = E * d ^ 4 / (256 * L ^ 2) * π ^ 3 := by
  rw [krK (okh h) k, ikrog h.2.1.le]; have := h.2.2; field_simp; ring

/-- Vztrajnostni polmer i = √(I/A). -/
noncomputable def polmer (I A : ℝ) : ℝ := √(I / A)

/-- pomozno -/
theorem pol_krog {d : ℝ} (h : 0 < d) : polmer (Iz (kolobar 0 d)) (volume.real (kolobar 0 d)) = d / 4 := by
  have := pi_pos; rw [polmer, ikrog h.le, akrog h.le, show π * d ^ 4 / 64 / (π * d ^ 2 / 4) = (d / 4) ^ 2 by field_simp; norm_num, sqrt_sq (by positivity)]

/-- pomozno -/
theorem pol_kv {I A : ℝ} (h : 0 < I ∧ 0 < A) : polmer I A ^ 2 = I / A := sq_sqrt (div_nonneg h.1.le h.2.le)

/-- pomozno -/
theorem pol_poz {I A : ℝ} (h : 0 < I ∧ 0 < A) : 0 < polmer I A := sqrt_pos.2 (div_pos h.1 h.2)

/-- Mejna vitkost π√(E/σ_P). -/
noncomputable def mejna (E σP : ℝ) : ℝ := π * √(E / σP)

/-- pomozno -/
theorem mejna_jeklo : |mejna 200000 200 - 99.3| < 0.05 ∧ mejna 200000 200 = π * √1000 := by
  have a : mejna 200000 200 = √1000 * π := by rw [mejna, mul_comm]; norm_num
  refine ⟨?_, by rw [a, mul_comm]⟩; have : 31.6227 < √1000 ∧ √1000 < 31.6228 := ⟨by rw [lt_sqrt (by norm_num)]; norm_num, by rw [sqrt_lt' (by norm_num)]; norm_num⟩
  rw [a, abs_lt]; constructor <;> nlinarith [pi_meji.1, pi_meji.2]

/-- pomozno – Kritična napetost je pod mejo proporcionalnosti natanko nad mejno vitkostjo -/
theorem velja {E σP l : ℝ} (h : 0 < E ∧ 0 < σP ∧ 0 < l) : π ^ 2 * E / l ^ 2 ≤ σP ↔ mejna E σP ≤ l := by
  obtain ⟨hE, hs, hl⟩ := h; have := pi_pos
  rw [← pow_le_pow_iff_left₀ (by unfold mejna; positivity) hl.le two_ne_zero, mejna, mul_pow, sq_sqrt (by positivity), div_le_iff₀ (by positivity), ← mul_div_assoc, div_le_iff₀ hs,
    mul_comm σP]

/-- pomozno – Večkratnik ravnovesne lege je ravnovesna lega -/
theorem skala {p : Podpora} {B L F : ℝ} {w w' : ℝ → ℝ} (c : ℝ) (h : Lega p B L F w w') : Lega p B L F (fun x => c * w x) (fun x => c * w' x) := by
  have g : ∀ {M M' : ℝ → ℝ}, (∀ x, M' x = c * M x) → Upogibnica B L M w w' → Upogibnica B L M' (fun x => c * w x) (fun x => c * w' x) := fun hM u =>
    ⟨fun x hx => (u.naklon x hx).const_mul c, fun x hx => by
      obtain ⟨κ, a, b⟩ := u.ukrivljenost x hx; exact ⟨c * κ, a.const_mul c, by rw [hM, ← b]; ring⟩⟩
  cases p
  · exact ⟨g (fun x => by ring) h.1, by simp [h.2.1], by simp [h.2.2]⟩
  · exact ⟨g (fun x => by ring) h.1, by simp [h.2.1], by simp [h.2.2]⟩
  · obtain ⟨Q, u, h⟩ := h; exact ⟨c * Q, g (fun x => by ring) u, by simp [h.1], by simp [h.2.1], by simp [h.2.2]⟩
  · obtain ⟨M, Q, u, h⟩ := h; exact ⟨c * M, c * Q, g (fun x => by ring) u, by simp [h.1], by simp [h.2.1], by simp [h.2.2.1], by simp [h.2.2.2]⟩
  · obtain ⟨R, u, h⟩ := h; exact ⟨c * R, g (fun x => by ring) u, by simp [h.1], by simp [h.2.1], by simp [h.2.2]⟩

/-! ## Razlaga -/

/-- Pogoj F/A ≤ σ_T dovoli natanko sile do σ_T·A; palica iz naslednjega odstavka (E = 200 GPa, členka) pa ima ukrivljeno ravnovesno lego že pri osemnajstkrat manjši napetosti od σ_T = 235 MPa.
trditev: UNI-ULFKKT-STROJGRAD/uklon#trdnostna-misel
besedilo: »**Mamljiva, a napačna misel.** Iz osne obremenitve znaš izračunati napetost $\sigma = F/A$. Zato se zdi logično: stisnjena palica zdrži, dokler $\sigma$ ne doseže meje tečenja $\sigma_T$.« -/
theorem trdnostna_misel {A σT : ℝ} (hA : 0 < A) : (∀ F, F / A ≤ σT ↔ F ≤ σT * A) ∧
    ∃ F, Krit .clenka 200000 (Iz (kolobar 0 10)) 1000 F ∧ F / volume.real (kolobar 0 10) < 235 / 18 := by
  refine ⟨fun F => div_le_iff₀ hA, _, krit .clenka (okh (by norm_num)), ?_⟩
  have h := okrC (by norm_num) (krit .clenka (E := 200000) (I := Iz (kolobar 0 10)) (L := 1000) (okh (by norm_num)))
  rw [h, akrog (by norm_num), div_lt_iff₀ (by have := pi_pos; positivity)]; nlinarith [pi_kub.2, pi_meji.1]
example := trdnostna_misel (A := 1) (σT := 235) one_pos

/-- Presek π·10²/4, sila tečenja 235·A in kritična sila členkaste palice (E = 200 GPa, I = ∫ y² dA).
trditev: UNI-ULFKKT-STROJGRAD/uklon#palica-deset
besedilo: »Presek je $A = 78{,}54\,\mathrm{mm^2}$, pri $\sigma_T = 235\,\mathrm{MPa}$ bi palica nosila približno $18{,}5\,\mathrm{kN}$. V resnici se izboči že pri slabem kilonewtonu, skoraj dvajsetkrat manj.« -/
theorem palica_deset {F : ℝ} (k : Krit .clenka 200000 (Iz (kolobar 0 10)) 1000 F) : |volume.real (kolobar 0 10) - 78.54| < 0.005 ∧
    |235 * volume.real (kolobar 0 10) - 18500| < 50 ∧ 900 < F ∧ F < 1000 ∧ |235 * volume.real (kolobar 0 10) / F - 19.05| < 0.01 := by
  have h := okrC (by norm_num) k; have p := pi_kub; have p' := pi_meji; have f1 : 968.8 < F := by rw [h]; linarith
  have f2 : F < 969 := by rw [h]; linarith
  rw [akrog (by norm_num)]
  refine ⟨kpi (k := 25) (by ring) (by norm_num), kpi (k := 5875) (by ring) (by norm_num), by linarith, by linarith, ulo rfl (by linarith) (by linarith) (by linarith)⟩
example := palica_deset (krit _ (okh (by norm_num)))

/-- Za vse podpore: w = 0 je ravnovesna pri vsaki sili; pri F_kr so poljubno blizu nje ukrivljene ravnovesne lege, pri manjši tlačni sili pa nobene.
trditev: UNI-ULFKKT-STROJGRAD/uklon#kriticna-sila
besedilo: »**Definicija.** Ravna lega stisnjene palice je ravnovesna pri vsaki sili. **Kritična sila** $F_{kr}$ je najmanjša osna tlačna sila, pri kateri ima palica poleg ravne lege še sosednjo ukrivljeno ravnovesno lego (indiferentno ravnovesje, razcepišče ravnovesnih leg).« -/
theorem kriticna_sila (p : Podpora) {E I L F : ℝ} (_h : 0 < E ∧ 0 < I ∧ 0 < L) (k : Krit p E I L F) : (∀ F', Lega p (E * I) L F' (fun _ => 0) fun _ => 0) ∧
    (∀ ε > 0, ∃ w w', Lega p (E * I) L F w w' ∧ (∃ x ∈ Icc 0 L, w x ≠ 0) ∧ ∀ x ∈ Icc 0 L, |w x| < ε) ∧
    ∀ F', 0 < F' → F' < F → ∀ w w', Lega p (E * I) L F' w w' → ∀ x ∈ Icc 0 L, w x = 0 := by
  have nic : ∀ F', Lega p (E * I) L F' (fun _ => 0) fun _ => 0 := fun F' => by
    have g : ∀ {M : ℝ → ℝ}, (∀ x, M x = 0) → Upogibnica (E * I) L M (fun _ => 0) fun _ => 0 := fun hM =>
      ⟨fun x _ => hasDerivAt_const x _, fun x _ => ⟨0, hasDerivAt_const x _, by rw [hM, mul_zero]⟩⟩
    cases p
    · exact ⟨g fun x => by ring, rfl, rfl⟩
    · exact ⟨g fun x => by ring, rfl, rfl⟩
    · exact ⟨0, g fun x => by ring, rfl, rfl, rfl⟩
    · exact ⟨0, 0, g fun x => by ring, rfl, rfl, rfl, rfl⟩
    · exact ⟨0, g fun x => by ring, rfl, rfl, rfl⟩
  refine ⟨nic, fun ε hε => ?_, fun F' h0 h1 w w' l x hx => ?_⟩
  · obtain ⟨w, w', l, x, hx, hw⟩ := k.1.2; have c : ContinuousOn w (Icc 0 L) := by
      have u : ∀ x ∈ Icc 0 L, HasDerivAt w (w' x) x := by
        cases p
        · exact l.1.naklon
        · exact l.1.naklon
        · obtain ⟨_, u, _⟩ := l; exact u.naklon
        · obtain ⟨_, _, u, _⟩ := l; exact u.naklon
        · obtain ⟨_, u, _⟩ := l; exact u.naklon
      exact fun x hx => (u x hx).continuousAt.continuousWithinAt
    obtain ⟨C, hC⟩ := isCompact_Icc.exists_bound_of_continuousOn c; have C0 : 0 ≤ C := (norm_nonneg _).trans (hC x hx)
    refine ⟨_, _, skala (ε / (C + 1)) l, ⟨x, hx, mul_ne_zero (by positivity) hw⟩, fun y hy => ?_⟩; have := hC y hy; rw [norm_eq_abs] at this
    rw [abs_mul, abs_of_pos (by positivity), div_mul_eq_mul_div, div_lt_iff₀ (by linarith)]; nlinarith
  · by_contra c
    exact absurd (k.2 ⟨h0, w, w', l, x, hx, c⟩) (not_le.2 h1)
example := kriticna_sila (.vpeta) (by norm_num) (krit .vpeta (E := 1) (I := 1) (L := 1) (by norm_num))

/-- Izrek v modelu členkaste palice: ukrivljena ravnovesna lega obstaja natanko pri F_n, najmanjša taka sila je π²EI/L².
trditev: UNI-ULFKKT-STROJGRAD/uklon#eulerjev-izrek
besedilo: »**Eulerjev izrek.** Naj bo palica idealno ravna, iz homogenega linearno elastičnega materiala z modulom $E$, s stalnim presekom z najmanjšim vztrajnostnim momentom $I$ in dolžino $L$. Naj bo na obeh koncih členkasto podprta (konca se lahko vrtita, ne moreta pa se premakniti vstran), sila $F$ naj deluje točno v osi, odmiki naj bodo majhni. Potem ima palica ukrivljeno ravnovesno lego natanko pri silah $F_n = n^2 \pi^2 E I/L^2$, $n = 1, 2, \dots$, in kritična sila je« -/
theorem eulerjev_izrek {E I L : ℝ} (hE : 0 < E) (hI : 0 < I) (hL : 0 < L) :
    (∀ F, 0 < F → (Ukrivljena .clenka (E * I) L F ↔ ∃ n : ℕ, 1 ≤ n ∧ F = n ^ 2 * π ^ 2 * E * I / L ^ 2)) ∧ Krit .clenka E I L (π ^ 2 * E * I / L ^ 2) := by
  refine ⟨fun F hF => ?_, ?_⟩
  · simp only [mul_assoc _ E I]; exact cl_sile (mul_pos hE hI) hL hF
  · rw [mul_assoc]; exact kr_cl (mul_pos hE hI) hL
example := eulerjev_izrek (E := 200000) (I := 490) (L := 1000) (by norm_num) (by norm_num) (by norm_num)

/-- Kritična sila členkaste palice je natanko ta vrednost.
trditev: UNI-ULFKKT-STROJGRAD/uklon#eulerjeva-sila
besedilo: »$$F_{kr} = \frac{\pi^2 E I}{L^2}.$$« -/
theorem eulerjeva_sila {E I L F : ℝ} (h : 0 < E ∧ 0 < I ∧ 0 < L) : Krit .clenka E I L F ↔ F = π ^ 2 * E * I / L ^ 2 :=
  ⟨krC h, fun e => e ▸ (eulerjev_izrek h.1 h.2.1 h.2.2).2⟩
example := eulerjeva_sila (E := 200000) (I := 490) (L := 1000) (F := 1) (by norm_num)

/-- Vsaka ravnovesna lega: enačba w'' + k²w = 0, rešitev A sin kx + B cos kx, robna pogoja, pogoj za ukrivljeno lego in sila; pri sin kL = 0 je vsaka amplituda A ravnovesna.
trditev: UNI-ULFKKT-STROJGRAD/uklon#izpeljava-eulerja
besedilo: »Enačba upogibnice $EI\,w'' = M$ da $w'' + k^2 w = 0$ s $k^2 = F/(EI)$ in splošno rešitvijo $w = A \sin kx + B \cos kx$. Iz $w(0) = 0$ sledi $B = 0$, iz $w(L) = 0$ pa $A \sin kL = 0$. Ukrivljena lega pomeni $A \neq 0$, torej $\sin kL = 0$ in $kL = n\pi$. Iz $k^2 = F/(EI)$ dobimo $F_n = n^2\pi^2 EI/L^2$; najmanjša je pri $n = 1$. Amplituda $A$ ostane nedoločena: linearna teorija pove, pri kateri sili se palica izboči, ne pa, za koliko.« -/
theorem izpeljava_eulerja {E I L F k : ℝ} (h : 0 < E ∧ 0 < I ∧ 0 < L) (hk : 0 < k) (e : k ^ 2 = F / (E * I)) :
    (∀ w w', Lega .clenka (E * I) L F w w' → (∀ x ∈ Icc 0 L, HasDerivAt w' (-(k ^ 2 * w x)) x) ∧
      ∃ A B, (∀ x ∈ Icc 0 L, w x = A * sin (k * x) + B * cos (k * x)) ∧ B = 0 ∧ A * sin (k * L) = 0 ∧
        ((∃ x ∈ Icc 0 L, w x ≠ 0) → A ≠ 0 ∧ sin (k * L) = 0 ∧ ∃ n : ℕ, 1 ≤ n ∧ k * L = n * π ∧ F = n ^ 2 * π ^ 2 * E * I / L ^ 2)) ∧
    (sin (k * L) = 0 → ∀ A, Lega .clenka (E * I) L F (fun x => A * sin (k * x)) fun x => A * (k * cos (k * x))) ∧ Krit .clenka E I L (1 ^ 2 * π ^ 2 * E * I / L ^ 2) := by
  have m := (eulerjev_izrek h.1 h.2.1 h.2.2).2; obtain ⟨hE, hI, hL⟩ := h; have hB : 0 < E * I := by positivity
  have hF : F = k ^ 2 * (E * I) := by rw [e]; field_simp
  refine ⟨?_, ?_, by rw [one_pow, one_mul]; exact m⟩
  · intro w w' l; rw [hF] at l; have o := cl_oblika hB hk l; have m := o L ⟨hL.le, le_rfl⟩; rw [l.2.2] at m
    refine ⟨fun x hx => (upr (k := k) (c := 0) (q := 0) hB l.1 (fun x _ => by ring) x hx).congr_deriv (by ring), w' 0 / k, 0, fun x hx => by rw [o x hx]; ring, rfl, m.symm, ?_⟩
    rintro ⟨x, hx, hw⟩; have a : w' 0 / k ≠ 0 := fun a => hw (by rw [o x hx, a, zero_mul])
    have s := (mul_eq_zero.1 m.symm).resolve_left a; obtain ⟨n, hn, q⟩ := (sin0 (by positivity)).1 s; refine ⟨a, s, n, hn, q, ?_⟩
    rw [hF, show k = n * π / L by rw [← q]; field_simp]; ring
  · intro s A; rw [hF]; have := skala A (show Lega .clenka (E * I) L (k ^ 2 * (E * I)) _ _ from ⟨nast (E * I) L k 0 0 0 1 fun x _ => by ring, by simp, by simp [s]⟩)
    simpa using this
example := izpeljava_eulerja (E := 1) (I := 1) (L := 1) (F := 4) (k := 2) (by norm_num) (by norm_num) (by norm_num)

/-- Ploskovni integral ∫ y² dA po krogu premera d.
trditev: UNI-ULFKKT-STROJGRAD/uklon#vztrajnostni-moment
besedilo: »za poln krog $I = \pi d^4/64$« -/
theorem vztrajnostni_moment {d : ℝ} (h : 0 ≤ d) : ∫ q in kolobar 0 d, (q 0) ^ 2 = π * d ^ 4 / 64 := ikrog h
example := vztrajnostni_moment (d := 10) (by norm_num)

/-- Palica s premerom 10 mm in dolžino 1000 mm.
trditev: UNI-ULFKKT-STROJGRAD/uklon#slabi-kilonewton
besedilo: »Za našo jekleno palico ($E = 200\,\mathrm{GPa}$): $I = 490{,}87\,\mathrm{mm^4}$ in $F_{kr} \approx 969\,\mathrm{N}$. To je tisti »slabi kilonewton«.« -/
theorem slabi_kilonewton {F : ℝ} (k : Krit .clenka 200000 (Iz (kolobar 0 10)) 1000 F) : |Iz (kolobar 0 10) - 490.87| < 0.005 ∧ |F - 969| < 0.5 ∧ F < 1000 := by
  have a : |F - 969| < 0.5 := kpi3 (okrC (by norm_num) k) (by norm_num)
  exact ⟨kpi (k := 10 ^ 4 / 64) (by rw [ikrog (by norm_num)]; ring) (by norm_num), a, by linarith [(abs_lt.1 a).2]⟩
example := slabi_kilonewton (krit _ (okh (by norm_num)))

/-- Isti E in I, dolžini L in 2L; sila ni polovica prejšnje.
trditev: UNI-ULFKKT-STROJGRAD/uklon#dvojna-dolzina
besedilo: »Četrtina prejšnje. $L$ je v formuli na kvadrat v imenovalcu, zato dvakrat daljša palica nosi $2^2 = 4$-krat manj, ne dvakrat manj.« -/
theorem dvojna_dolzina {E I L F F' : ℝ} (h : 0 < E ∧ 0 < I ∧ 0 < L) (k : Krit .clenka E I L F) (k' : Krit .clenka E I (2 * L) F') : F' = F / 4 ∧ F' = F / 2 ^ 2 ∧ F' ≠ F / 2 := by
  have e : F' = F / 4 := by rw [krC h k, krC ⟨h.1, h.2.1, by linarith [h.2.2]⟩ k']; have := h.2.2; field_simp; norm_num
  exact ⟨e, by rw [e]; norm_num, by have := k.1.1; rw [e]; intro; linarith⟩
example := dvojna_dolzina (E := 1) (I := 1) (L := 1) (by norm_num) (krit _ (by norm_num)) (krit _ (by norm_num))

/-- Kritična sila pri vsaki podpori je kritična sila členkaste palice dolžine βL; β in razmerje do členkaste (1/β²) sta vrednosti iz tabele.
trditev: UNI-ULFKKT-STROJGRAD/uklon#uklonska-dolzina
besedilo: »**Podpore spremenijo dolžino.** Pri drugih podporah se palica izboči v drugačno obliko. Namesto $L$ vstavimo **uklonsko dolžino** $L_u = \beta L$.« -/
theorem uklonska_dolzina {E I L F : ℝ} (h : 0 < E ∧ 0 < I ∧ 0 < L) : (∀ p, 0 < β p ∧ (Krit p E I L F ↔ Krit .clenka E I (β p * L) F)) ∧
    β .konzola = 2 ∧ β .clenka = 1 ∧ |β .vpetoClenek - 0.7| < 0.005 ∧ β .vpeta = 0.5 ∧
    1 / β .konzola ^ 2 = 1 / 4 ∧ 1 / β .clenka ^ 2 = 1 ∧ |1 / β .vpetoClenek ^ 2 - 2| < 0.1 ∧ 1 / β .vpeta ^ 2 = 4 := by
  obtain ⟨b1, b2, b3, b4, b5⟩ := beta; have c := abs_lt.1 b3; have poz : ∀ p, 0 < β p := by
    intro p; cases p
    · rw [b1]; norm_num
    · rw [b2]; norm_num
    · linarith [c.1]
    · rw [b4]; norm_num
    · rw [b5]; norm_num
  refine ⟨fun p => ⟨poz p, ?_⟩, b1, b2, b3, by rw [b4]; norm_num, by rw [b1]; norm_num, by rw [b2]; norm_num, ulo rfl (by nlinarith [c.1]) (by nlinarith [c.1, c.2]) (by nlinarith [c.1, c.2]), by rw [b4]; norm_num⟩
  have h' : 0 < E ∧ 0 < I ∧ 0 < β p * L := ⟨h.1, h.2.1, mul_pos (poz p) h.2.2⟩
  constructor <;> intro k
  · rw [krE h k]; have := krit .clenka h'; rwa [b2, one_mul] at this
  · rw [krC h' k]; exact krit p h
example := uklonska_dolzina (E := 1) (I := 1) (L := 1) (F := 1) (by norm_num)

/-- Za konzolo, členkasto, vpeto–členkasto, obojestransko vpeto palico in palico s prečko.
trditev: UNI-ULFKKT-STROJGRAD/uklon#splosna-oblika
besedilo: »$$F_{kr} = \frac{\pi^2 E I}{L_u^2}, \qquad L_u = \beta L.$$« -/
theorem splosna_oblika (p : Podpora) {E I L Lu F : ℝ} (h : 0 < E ∧ 0 < I ∧ 0 < L) (e : Lu = β p * L) : Krit p E I L F ↔ F = π ^ 2 * E * I / Lu ^ 2 := by
  subst e; exact ⟨krE h, fun k => k ▸ krit p h⟩
example := splosna_oblika (.konzola) (E := 1) (I := 1) (L := 1) (F := 1) (by norm_num) rfl

/-- pomozno – Vse o konzoli: enačba, oblika, pogoj na vrhu, najmanjši kL -/
theorem konzola {E I L F k : ℝ} {w w' : ℝ → ℝ} (h : 0 < E ∧ 0 < I ∧ 0 < L) (hk : 0 < k) (e : k ^ 2 = F / (E * I)) (l : Lega .konzola (E * I) L F w w') :
    (∀ x ∈ Icc 0 L, HasDerivAt w' (k ^ 2 * w L - k ^ 2 * w x) x) ∧ (∀ x ∈ Icc 0 L, w x = w L * (1 - cos (k * x))) ∧ w L * cos (k * L) = 0 ∧
    (w L ≠ 0 → cos (k * L) = 0 ∧ π / 2 ≤ k * L) := by
  have hB : 0 < E * I := mul_pos h.1 h.2.1; have hF : F = k ^ 2 * (E * I) := by rw [e, div_mul_cancel₀ _ hB.ne']
  rw [hF] at l; have o := ko_oblika hB hk l; have m := o L ⟨h.2.2.le, le_rfl⟩; have m' : w L * cos (k * L) = 0 := by linarith
  refine ⟨fun x hx => (upr (k := k) (c := w L) (q := 0) hB l.1 (fun x _ => by ring) x hx).congr_deriv (by ring), o, m', fun d => ?_⟩
  have c := (mul_eq_zero.1 m').resolve_left d; exact ⟨c, cos0 (mul_pos hk h.2.2) c⟩

/-- pomozno – Četrt sinusnega vala je ravnovesna lega konzole -/
theorem konzola_zgled : Lega .konzola (1 * 1) 1 ((π / 2) ^ 2) (fun x => 1 + 0 * x + -1 * cos (π / 2 * x) + 0 * sin (π / 2 * x))
    (fun x => 0 - -1 * (π / 2) * sin (π / 2 * x) + 0 * (π / 2) * cos (π / 2 * x)) :=
  ⟨nast (1 * 1) 1 (π / 2) 1 0 (-1) 0 fun x _ => by simp, by simp, by simp⟩

/-- Lega konzole (w(L) = δ) zadošča enačbi, ima zapisano obliko in cos kL = 0; najmanjša rešitev je π/2, zato je F_kr = π²EI/(2L)² in β = 2.
trditev: UNI-ULFKKT-STROJGRAD/uklon#izpeljava-konzole
besedilo: »V prerezu $x$ ima sila ročico $\delta - w$, zato $EI\,w'' = F(\delta - w)$ oziroma $w'' + k^2 w = k^2 \delta$. Rešitev, ki izpolni pogoja vpetja $w(0) = 0$ in $w'(0) = 0$, je $w = \delta(1 - \cos kx)$. Pogoj $w(L) = \delta$ da $\cos kL = 0$, najmanjša rešitev je $kL = \pi/2$. Zato $F_{kr} = \pi^2 EI/(4L^2) = \pi^2 EI/(2L)^2$ in $\beta = 2$.« -/
theorem izpeljava_konzole {E I L F k δ : ℝ} {w w' : ℝ → ℝ} (h : 0 < E ∧ 0 < I ∧ 0 < L) (hk : 0 < k) (e : k ^ 2 = F / (E * I)) (l : Lega .konzola (E * I) L F w w') (hδ : w L = δ)
    (d : δ ≠ 0) : (∀ x ∈ Icc 0 L, HasDerivAt w' (k ^ 2 * δ - k ^ 2 * w x) x) ∧ (∀ x ∈ Icc 0 L, w x = δ * (1 - cos (k * x))) ∧ cos (k * L) = 0 ∧ π / 2 ≤ k * L ∧ cos (π / 2) = 0 ∧
    Krit .konzola E I L (π ^ 2 * E * I / (4 * L ^ 2)) ∧ π ^ 2 * E * I / (4 * L ^ 2) = π ^ 2 * E * I / (2 * L) ^ 2 ∧ β .konzola = 2 := by
  subst hδ; obtain ⟨a, b, -, c⟩ := konzola h hk e l; refine ⟨a, b, (c d).1, (c d).2, cos_pi_div_two, ?_, by ring, beta.1⟩; have := krit .konzola h
  rwa [Fe, beta.1, show (2 * L) ^ 2 = 4 * L ^ 2 by ring] at this
example := izpeljava_konzole (E := 1) (I := 1) (L := 1) (k := π / 2) (F := (π / 2) ^ 2) (by norm_num) (by positivity) (by norm_num) konzola_zgled rfl (by simp)

/-- Pravokotnik: vztrajnostni moment okoli poljubne težiščne osi (kot θ) ni manjši od bh³/12, če je h < b. Pri različnih podporah in I v dveh ravninah je najmanjša sila z ukrivljeno lego v kateri od ravnin manjša od obeh.
trditev: UNI-ULFKKT-STROJGRAD/uklon#sibka-os
besedilo: »**Katera os.** Palica se vedno izboči tja, kjer je najšibkejša. Pri pravokotnem preseku $b \times h$ s $h < b$ je odločilen $I = b h^3/12$, z manjšo stranico na tretjo potenco. Če so podpore v obeh ravninah različne (npr. prečka prepreči izbočenje le v eni smeri), izračunamo $F_{kr}$ za vsako smer posebej, s pripadajočima $I$ in $L_u$; odloča manjša.« -/
theorem sibka_os {b h : ℝ} (hh : 0 < h) (hb : h < b) (p q : Podpora) {E I I' L F F' : ℝ} (k : Krit p E I L F) (k' : Krit q E I' L F') : Iz (prav b h) = b * h ^ 3 / 12 ∧
    (∀ θ, b * h ^ 3 / 12 ≤ ∫ x in prav b h, (cos θ * x 0 + sin θ * x 1) ^ 2) ∧
    IsLeast {F | 0 < F ∧ (Ukrivljena p (E * I) L F ∨ Ukrivljena q (E * I') L F)} (min F F') := by
  obtain ⟨a1, a2, -, a4⟩ := iprav (hh.trans hb).le hh.le; refine ⟨a1, fun θ => ?_, ?_⟩
  · have K : IsCompact (prav b h) := by
      have c := (isCompact_Icc (a := -(h / 2)) (b := h / 2)).prod (isCompact_Icc (a := -(b / 2)) (b := b / 2))
      refine (((Homeomorph.finTwoArrow (X := ℝ)).isCompact_preimage.2 c).image (PiLp.continuous_toLp 2 (fun _ : Fin 2 => ℝ))).of_isClosed_subset ?_ fun x hx => ⟨x.ofLp, ⟨hx.1, hx.2⟩, rfl⟩
      exact (isClosed_Icc.preimage (by fun_prop : Continuous fun x : R2 => x 0)).inter (isClosed_Icc.preimage (by fun_prop : Continuous fun x : R2 => x 1))
    have i : ∀ f : R2 → ℝ, Continuous f → IntegrableOn f (prav b h) := fun f hf => hf.continuousOn.integrableOn_compact K
    have e : (fun x : R2 => (cos θ * x 0 + sin θ * x 1) ^ 2) = fun x => (cos θ ^ 2 * (x 0) ^ 2 + 2 * cos θ * sin θ * (x 0 * x 1)) + sin θ ^ 2 * (x 1) ^ 2 := by funext x; ring
    rw [e, integral_add (i _ (by fun_prop)) (i _ (by fun_prop)), integral_add (i _ (by fun_prop)) (i _ (by fun_prop)), integral_const_mul, integral_const_mul, integral_const_mul, a4]
    rw [Iz] at a1; rw [Iy] at a2; rw [a1, a2]; have s := sin_sq_add_cos_sq θ; have : b * h ^ 3 ≤ h * b ^ 3 := by
      have : h ^ 2 ≤ b ^ 2 := by nlinarith
      nlinarith [mul_le_mul_of_nonneg_left this (mul_pos hh (hh.trans hb)).le]
    rw [show cos θ ^ 2 = 1 - sin θ ^ 2 by linarith]; linarith [mul_le_mul_of_nonneg_left this (sq_nonneg (sin θ))]
  · have := k.union k'; refine ⟨?_, ?_⟩
    · rcases this.1 with x | x
      · exact ⟨x.1, .inl x.2⟩
      · exact ⟨x.1, .inr x.2⟩
    · rintro x ⟨h0, y | y⟩
      · exact this.2 (.inl ⟨h0, y⟩)
      · exact this.2 (.inr ⟨h0, y⟩)
example := sibka_os (b := 30) (h := 3) (by norm_num) (by norm_num) .clenka .precka (E := 1) (I := 1) (I' := 2) (L := 1) (krit _ (by norm_num)) (krit _ (by norm_num))

/-- Pravokotnik 30 × 3 mm, isti E in L, členkasto (dlani); sili čez ploščato stran in čez rob.
trditev: UNI-ULFKKT-STROJGRAD/uklon#ravnilo
besedilo: »Ker je vztrajnostni moment okoli osi, vzporedne s široko stranjo, mnogo manjši: debelina nastopa na tretjo potenco. Pri ravnilu $30 \times 3\,\mathrm{mm}$ je razmerje $(30/3)^2 = 100$. Izbočenje izbere manjši $I$ in s tem manjšo kritično silo.« -/
theorem ravnilo {E L F F' : ℝ} (h : 0 < E ∧ 0 < L) (k : Krit .clenka E (Iz (prav 30 3)) L F) (k' : Krit .clenka E (Iy (prav 30 3)) L F') :
    Iy (prav 30 3) / Iz (prav 30 3) = (30 / 3) ^ 2 ∧ ((30 : ℝ) / 3) ^ 2 = 100 ∧ F' / F = 100 ∧ F < F' := by
  obtain ⟨a, b, -⟩ := iprav (b := 30) (h := 3) (by norm_num) (by norm_num); rw [a] at k; rw [b] at k'
  have e : F' = 100 * F := by rw [krC ⟨h.1, by norm_num, h.2⟩ k, krC ⟨h.1, by norm_num, h.2⟩ k']; ring
  have := k.1.1; refine ⟨by rw [a, b]; norm_num, by norm_num, by rw [e]; field_simp, by linarith⟩
example := ravnilo (E := 3000) (L := 300) (by norm_num) (krit _ ⟨by norm_num, by rw [(iprav (by norm_num) (by norm_num)).1]; norm_num, by norm_num⟩)
  (krit _ ⟨by norm_num, by rw [(iprav (by norm_num) (by norm_num)).2.1]; norm_num, by norm_num⟩)

/-- pomozno – Kritična napetost v odvisnosti od vitkosti -/
theorem napetost {p : Podpora} {E I A L F Lu i lam : ℝ} (h : 0 < E ∧ 0 < I ∧ 0 < L) (hA : 0 < A) (k : Krit p E I L F) (hLu : Lu = β p * L) (hi : i = polmer I A) (hl : lam = Lu / i) :
    F / A = π ^ 2 * E * I / (A * Lu ^ 2) ∧ π ^ 2 * E * I / (A * Lu ^ 2) = π ^ 2 * E * i ^ 2 / Lu ^ 2 ∧ π ^ 2 * E * i ^ 2 / Lu ^ 2 = π ^ 2 * E / lam ^ 2 ∧ 0 < lam := by
  have b := ((uklonska_dolzina (F := F) h).1 p).1; have hL := h.2.2; have i0 : 0 < i := hi ▸ pol_poz ⟨h.2.1, hA⟩; have L0 : 0 < Lu := by rw [hLu]; positivity
  refine ⟨by rw [krE h k, Fe, ← hLu]; field_simp, by rw [hi, pol_kv ⟨h.2.1, hA⟩]; field_simp, by rw [hl]; field_simp, by rw [hl]; positivity⟩

/-- Poljuben presek z I in A ter poljubna podpora; za poln krog i iz ploskovnih integralov.
trditev: UNI-ULFKKT-STROJGRAD/uklon#vitkost
besedilo: »Kritična napetost je $\sigma_{kr} = F_{kr}/A = \pi^2 E/\lambda^2$, kjer je $\lambda = L_u/i$ **vitkost** in $i = \sqrt{I/A}$ vztrajnostni polmer (za poln krog $i = d/4$).« -/
theorem vitkost {p : Podpora} {E I A L F Lu i lam d : ℝ} (h : 0 < E ∧ 0 < I ∧ 0 < L) (hA : 0 < A) (k : Krit p E I L F) (hLu : Lu = β p * L) (hi : i = √(I / A)) (hl : lam = Lu / i)
    (hd : 0 < d) : F / A = π ^ 2 * E / lam ^ 2 ∧ √(Iz (kolobar 0 d) / volume.real (kolobar 0 d)) = d / 4 := by
  obtain ⟨a, b, c, -⟩ := napetost h hA k hLu hi hl; exact ⟨by rw [a, b, c], pol_krog hd⟩
example := vitkost (E := 1) (I := 1) (A := 1) (L := 1) (d := 1) (by norm_num) (by norm_num) (krit .clenka (by norm_num)) rfl rfl rfl (by norm_num)

/-- Enakosti po vrsti in pogoj σ_kr ≤ σ_P ⇔ λ ≥ π√(E/σ_P).
trditev: UNI-ULFKKT-STROJGRAD/uklon#mejna-vitkost
besedilo: »*Izpeljava.* $\sigma_{kr} = \dfrac{\pi^2 E I}{A L_u^2} = \dfrac{\pi^2 E\, i^2}{L_u^2} = \dfrac{\pi^2 E}{\lambda^2}$. Euler velja, če je $\sigma_{kr} \le \sigma_P$ (meja proporcionalnosti), torej za $\lambda \ge \lambda_P = \pi\sqrt{E/\sigma_P}$ (**mejna vitkost**).« -/
theorem mejna_vitkost {p : Podpora} {E I A L F Lu i lam σP : ℝ} (h : 0 < E ∧ 0 < I ∧ 0 < L) (hA : 0 < A) (hs : 0 < σP) (k : Krit p E I L F) (hLu : Lu = β p * L) (hi : i = √(I / A))
    (hl : lam = Lu / i) : F / A = π ^ 2 * E * I / (A * Lu ^ 2) ∧ π ^ 2 * E * I / (A * Lu ^ 2) = π ^ 2 * E * i ^ 2 / Lu ^ 2 ∧ π ^ 2 * E * i ^ 2 / Lu ^ 2 = π ^ 2 * E / lam ^ 2 ∧
    (F / A ≤ σP ↔ π * √(E / σP) ≤ lam) := by
  obtain ⟨a, b, c, d⟩ := napetost h hA k hLu hi hl; exact ⟨a, b, c, by rw [a, b, c]; exact velja ⟨h.1, hs, d⟩⟩
example := mejna_vitkost (E := 1) (I := 1) (A := 1) (L := 1) (σP := 1) (by norm_num) (by norm_num) (by norm_num) (krit .clenka (by norm_num)) rfl rfl rfl

/-- E = 200 000 MPa, σ_P = 200 MPa; σ_kr = π²E/λ². Naša palica: d = 10 mm, L_u = 1000 mm, i = d/4.
trditev: UNI-ULFKKT-STROJGRAD/uklon#vitkost-jekla
besedilo: »Pri jeklu ($E = 200\,\mathrm{GPa}$, meja proporcionalnosti okoli $200\,\mathrm{MPa}$) je $\lambda_P = \pi\sqrt{1000} \approx 99{,}3$, Euler je torej zanesljiv za približno $\lambda \gtrsim 100$. Naša palica ima $\lambda = 1000/2{,}5 = 400$, je torej zelo vitka.« -/
theorem vitkost_jekla : mejna 200000 200 = π * √1000 ∧ |mejna 200000 200 - 99.3| < 0.05 ∧ (∀ l : ℝ, 100 ≤ l → π ^ 2 * 200000 / l ^ 2 ≤ 200) ∧ (∀ l : ℝ, 0 < l → l ≤ 99 → 200 < π ^ 2 * 200000 / l ^ 2) ∧
    polmer (Iz (kolobar 0 10)) (volume.real (kolobar 0 10)) = 2.5 ∧ 1000 / polmer (Iz (kolobar 0 10)) (volume.real (kolobar 0 10)) = 400 := by
  have m := abs_lt.1 mejna_jeklo.1
  refine ⟨mejna_jeklo.2, mejna_jeklo.1, fun l hl => (velja ⟨by norm_num, by norm_num, by linarith⟩).2 (by linarith [m.2]), fun l h0 hl => ?_, ?_, ?_⟩
  · by_contra c
    have := (velja (E := 200000) (σP := 200) ⟨by norm_num, by norm_num, h0⟩).1 (not_lt.1 c); linarith [m.1]
  all_goals rw [pol_krog (by norm_num)]; norm_num
example := vitkost_jekla.2.2.1 100 le_rfl

/-! ## Rešeni primeri -/

/-- Členkasta okrogla palica: I kot integral, kritična sila in varnost.
trditev: UNI-ULFKKT-STROJGRAD/uklon#primer1-obrazec
besedilo: »$I = \dfrac{\pi d^4}{64}$, $\quad F_{kr} = \dfrac{\pi^2 E I}{L^2}$, $\quad n = \dfrac{F_{kr}}{F}$« -/
theorem primer1_obrazec {E d L F Fk n : ℝ} (h : 0 < E ∧ 0 < d ∧ 0 < L) (k : Krit .clenka E (Iz (kolobar 0 d)) L Fk) (hn : Fk = n * F) (hF : 0 < F) :
    Iz (kolobar 0 d) = π * d ^ 4 / 64 ∧ Fk = π ^ 2 * E * Iz (kolobar 0 d) / L ^ 2 ∧ n = Fk / F := ⟨ikrog h.2.1.le, krC (okh h) k, by rw [hn]; field_simp⟩
example := primer1_obrazec (E := 1) (d := 1) (L := 1) (F := 1) (by norm_num) (krit _ (okh (by norm_num))) (by ring) one_pos

/-- Integral ∫ y² dA za d = 15 mm.
trditev: UNI-ULFKKT-STROJGRAD/uklon#primer1-moment
besedilo: »Vztrajnostni moment: $I = \dfrac{\pi \cdot 15^4}{64}\,\mathrm{mm^4} \approx 2485\,\mathrm{mm^4}$.« -/
theorem primer1_moment : Iz (kolobar 0 15) = π * 15 ^ 4 / 64 ∧ |Iz (kolobar 0 15) - 2485| < 0.5 :=
  ⟨ikrog (by norm_num), kpi (k := 15 ^ 4 / 64) (by rw [ikrog (by norm_num)]; ring) (by norm_num)⟩

/-- β členkaste palice je izpeljan (1).
trditev: UNI-ULFKKT-STROJGRAD/uklon#primer1-dolzina
besedilo: »Členkasta konca pomenita $L_u = L = 700\,\mathrm{mm}$, zato $L^2 = 490\,000\,\mathrm{mm^2}$.« -/
theorem primer1_dolzina {L Lu : ℝ} (hL : L = 700) (h : Lu = β .clenka * L) : Lu = L ∧ Lu = 700 ∧ Lu ^ 2 = 490000 := by
  subst hL; rw [beta.2.1] at h; rw [h]; norm_num
example := primer1_dolzina rfl rfl

/-- Števec z zaokroženim I = 2485 in z nezaokroženim; MPa·mm² = 10⁶ Pa · 10⁻⁶ m² = N.
trditev: UNI-ULFKKT-STROJGRAD/uklon#primer1-stevec
besedilo: »Števec: $\pi^2 \cdot 11\,000\,\mathrm{MPa} \cdot 2485\,\mathrm{mm^4} \approx 2{,}698 \cdot 10^8\,\mathrm{N\,mm^2}$ (MPa krat mm² je N).« -/
theorem primer1_stevec : |π ^ 2 * 11000 * 2485 - 2.698 * 10 ^ 8| < 0.0005 * 10 ^ 8 ∧ |π ^ 2 * 11000 * Iz (kolobar 0 15) - 2.698 * 10 ^ 8| < 0.0005 * 10 ^ 8 ∧
    ∀ σ A : ℝ, (10 ^ 6 * σ) * (A / 10 ^ 6) = σ * A := by
  refine ⟨kpi2 (k := 11000 * 2485) (by ring) (by norm_num), kpi3 (k := 11000 * 15 ^ 4 / 64) (by rw [ikrog (by norm_num)]; ring) (by norm_num), fun σ A => by ring⟩

/-- Zapisani količnik in prava kritična sila palice.
trditev: UNI-ULFKKT-STROJGRAD/uklon#primer1-sila
besedilo: »$F_{kr} \approx \dfrac{2{,}698 \cdot 10^8}{490\,000}\,\mathrm{N} \approx 551\,\mathrm{N}$.« -/
theorem primer1_sila {F : ℝ} (k : Krit .clenka 11000 (Iz (kolobar 0 15)) 700 F) : |2.698 * 10 ^ 8 / 490000 - (551 : ℝ)| < 0.5 ∧ |F - 551| < 0.5 ∧ |F / 180 - 3.1| < 0.05 := by
  have h := okrC (by norm_num) k; exact ⟨by norm_num [abs_lt], kpi3 h (by norm_num), kpi3 (k := 11000 * 15 ^ 4 / (64 * 700 ^ 2) / 180) (by rw [h]; ring) (by norm_num)⟩
example := primer1_sila (krit _ (okh (by norm_num)))

/-- pomozno – Votla konzola oziroma cev -/
theorem cevh {E d D L : ℝ} (h : 0 < E ∧ 0 < L) (h' : 0 ≤ d ∧ d < D) : 0 < E ∧ 0 < Iz (kolobar d D) ∧ 0 < L := by
  refine ⟨h.1, ?_, h.2⟩; rw [icev ⟨h'.1, h'.2.le⟩]; have := pow_lt_pow_left₀ h'.2 h'.1 four_ne_zero; have : 0 < D ^ 4 - d ^ 4 := by linarith
  have := pi_pos; positivity

/-- Vpeta cev s prostim vrhom.
trditev: UNI-ULFKKT-STROJGRAD/uklon#primer2-obrazec
besedilo: »$I = \dfrac{\pi (D^4 - d^4)}{64}$, $\quad L_u = 2L$, $\quad F_{kr} = \dfrac{\pi^2 E I}{L_u^2}$« -/
theorem primer2_obrazec {E d D L Lu F : ℝ} (h : 0 < E ∧ 0 < L) (h' : 0 ≤ d ∧ d < D) (hLu : Lu = β .konzola * L) (k : Krit .konzola E (Iz (kolobar d D)) L F) :
    Iz (kolobar d D) = π * (D ^ 4 - d ^ 4) / 64 ∧ Lu = 2 * L ∧ F = π ^ 2 * E * Iz (kolobar d D) / Lu ^ 2 := by
  rw [beta.1] at hLu; exact ⟨icev ⟨h'.1, h'.2.le⟩, hLu, by rw [hLu]; exact krK (cevh h h') k⟩
example := primer2_obrazec (E := 1) (d := 1) (D := 2) (L := 1) (by norm_num) (by norm_num) rfl (krit _ (cevh (by norm_num) (by norm_num)))

/-- D = 35, d = 29.
trditev: UNI-ULFKKT-STROJGRAD/uklon#primer2-razlika
besedilo: »$D^4 - d^4 = 1\,500\,625 - 707\,281 = 793\,344\,\mathrm{mm^4}$.« -/
theorem primer2_razlika {D d : ℝ} (hD : D = 35) (hd : d = 29) : D ^ 4 = 1500625 ∧ d ^ 4 = 707281 ∧ D ^ 4 - d ^ 4 = 793344 := by subst hD hd; norm_num
example := primer2_razlika rfl rfl

/-- Ploskovni integral po kolobarju.
trditev: UNI-ULFKKT-STROJGRAD/uklon#primer2-moment
besedilo: »$I = \pi \cdot 793\,344/64\,\mathrm{mm^4} \approx 38\,943\,\mathrm{mm^4}$.« -/
theorem primer2_moment : Iz (kolobar 29 35) = π * 793344 / 64 ∧ |Iz (kolobar 29 35) - 38943| < 0.5 := by
  have h : Iz (kolobar 29 35) = π * 793344 / 64 := by rw [icev (by norm_num)]; norm_num
  exact ⟨h, kpi (k := 793344 / 64) (by rw [h]; ring) (by norm_num)⟩

/-- Kritična sila konzole dolžine L je kritična sila členkaste palice dolžine 2L; β = 2.
trditev: UNI-ULFKKT-STROJGRAD/uklon#primer2-dolzina
besedilo: »Konzola se izboči kot polovica členkaste palice dvojne dolžine, zato $L_u = 2 \cdot 1500 = 3000\,\mathrm{mm}$.« -/
theorem primer2_dolzina {E I L F : ℝ} (h : 0 < E ∧ 0 < I ∧ 0 < L) : (Krit .konzola E I L F ↔ Krit .clenka E I (2 * L) F) ∧ β .konzola * 1500 = 2 * 1500 ∧ β .konzola * 1500 = 3000 := by
  have := ((uklonska_dolzina (F := F) h).1 .konzola).2; rw [beta.1] at this ⊢; exact ⟨this, rfl, by norm_num⟩
example := primer2_dolzina (E := 1) (I := 1) (L := 1) (F := 1) (by norm_num)

/-- pomozno -/
theorem p2 {F : ℝ} (k : Krit .konzola 70000 (Iz (kolobar 29 35)) 1500 F) : F = 70000 * 793344 / (64 * 3000 ^ 2) * π ^ 3 := by
  rw [krK (cevh (by norm_num) (by norm_num)) k, primer2_moment.1]; ring

/-- Z zaokroženim I in kritična sila cevi.
trditev: UNI-ULFKKT-STROJGRAD/uklon#primer2-sila
besedilo: »$F_{kr} = \dfrac{\pi^2 \cdot 70\,000 \cdot 38\,943}{3000^2}\,\mathrm{N} \approx 2989\,\mathrm{N}$.« -/
theorem primer2_sila {F : ℝ} (k : Krit .konzola 70000 (Iz (kolobar 29 35)) 1500 F) : |π ^ 2 * 70000 * 38943 / 3000 ^ 2 - 2989| < 0.5 ∧ |F - 2989| < 0.5 :=
  ⟨kpi2 (k := 70000 * 38943 / 3000 ^ 2) (by ring) (by norm_num), kpi3 (p2 k) (by norm_num)⟩
example := primer2_sila (krit _ (cevh (by norm_num) (by norm_num)))

/-- Teža mg in varnost F_kr/G.
trditev: UNI-ULFKKT-STROJGRAD/uklon#primer2-varnost
besedilo: »Teža zvočnika: $25 \cdot 9{,}81 = 245{,}25\,\mathrm{N}$, varnost $n \approx 2989/245 \approx 12$.« -/
theorem primer2_varnost {F G : ℝ} (hG : G = 25 * 9.81) (k : Krit .konzola 70000 (Iz (kolobar 29 35)) 1500 F) : G = 245.25 ∧ |2989 / 245 - (12 : ℝ)| < 0.5 ∧ |F / G - 12| < 0.5 := by
  subst hG; exact ⟨by norm_num, by norm_num [abs_lt], kpi3 (k := 70000 * 793344 / (64 * 3000 ^ 2) / (25 * 9.81)) (by rw [p2 k]; ring) (by norm_num)⟩
example := primer2_varnost rfl (krit _ (cevh (by norm_num) (by norm_num)))

/-- Teža je manjša od kritične sile; F' je napačni račun z β = 1.
trditev: UNI-ULFKKT-STROJGRAD/uklon#primer2-odgovor
besedilo: »Odgovor: cev je varna proti uklonu (kritična sila okoli $3\,\mathrm{kN}$). Če bi pozabili na $\beta = 2$, bi dobili štirikrat preveč, približno $12\,\mathrm{kN}$.« -/
theorem primer2_odgovor {F F' : ℝ} (k : Krit .konzola 70000 (Iz (kolobar 29 35)) 1500 F) (hF' : F' = Fe 70000 (Iz (kolobar 29 35)) 1500) :
    25 * 9.81 < F ∧ |F - 3000| < 500 ∧ F' = 4 * F ∧ F' ≠ F ∧ |F' - 12000| < 500 := by
  have a := kpi3 (a := 2989) (e := 0.5) (p2 k) (by norm_num); have b := abs_lt.1 a; have e : F' = 4 * F := by rw [hF', Fe, krK (cevh (by norm_num) (by norm_num)) k]; ring
  refine ⟨by linarith [b.1], abs_lt.2 ⟨by linarith [b.1], by linarith [b.2]⟩, e, by intro; linarith [b.1], by rw [e]; exact abs_lt.2 ⟨by linarith [b.1], by linarith [b.2]⟩⟩
example := primer2_odgovor (krit _ (cevh (by norm_num) (by norm_num))) rfl

/-- Sila zadošča (F_kr ≥ nF) natanko, ko je I ≥ I_potr, in pri polnem krogu natanko, ko je d ≥ d_p.
trditev: UNI-ULFKKT-STROJGRAD/uklon#primer3-obrazec
besedilo: »$F_{kr} = n F$, $\quad I_{\text{potr}} = \dfrac{F_{kr} L^2}{\pi^2 E}$, $\quad d_p = \sqrt[4]{\dfrac{64\, I_{\text{potr}}}{\pi}}$« -/
theorem primer3_obrazec {E L F n : ℝ} (h : 0 < E ∧ 0 < L ∧ 0 < F ∧ 0 < n) : (∀ I Fk, 0 < I → Krit .clenka E I L Fk → (n * F ≤ Fk ↔ n * F * L ^ 2 / (π ^ 2 * E) ≤ I)) ∧
    ∃ dp, 0 < dp ∧ dp ^ 4 = 64 * (n * F * L ^ 2 / (π ^ 2 * E)) / π ∧ ∀ d Fk, 0 < d → Krit .clenka E (Iz (kolobar 0 d)) L Fk → (n * F ≤ Fk ↔ dp ≤ d) := by
  obtain ⟨hE, hL, hF, hn⟩ := h; have := pi_pos; have a : ∀ I Fk, 0 < I → Krit .clenka E I L Fk → (n * F ≤ Fk ↔ n * F * L ^ 2 / (π ^ 2 * E) ≤ I) := fun I Fk hI k => by
    rw [krC ⟨hE, hI, hL⟩ k, le_div_iff₀ (by positivity), div_le_iff₀ (by positivity), mul_comm I]
  obtain ⟨m, m0, m1, m2⟩ := najm 4 (by norm_num) (show 0 < 64 * (n * F * L ^ 2 / (π ^ 2 * E)) / π by positivity); refine ⟨a, m, m0, m1, fun d Fk hd k => ?_⟩
  rw [a _ _ (okh ⟨hE, hd, hL⟩).2.1 k, ← m2 d hd, ikrog hd.le, div_le_iff₀ this, le_div_iff₀ (by norm_num)]
  constructor <;> intro <;> linarith
example := primer3_obrazec (E := 200000) (L := 800) (F := 12000) (n := 3) (by norm_num)

/-- pomozno – Vztrajnostni polmer cevi -/
theorem pol_cev {d D : ℝ} (h : 0 ≤ d ∧ d < D) : polmer (Iz (kolobar d D)) (volume.real (kolobar d D)) = √(D ^ 2 + d ^ 2) / 4 := by
  have := pi_pos; have q : 0 < D ^ 2 - d ^ 2 := by nlinarith
  rw [polmer, icev ⟨h.1, h.2.le⟩, ploscina ⟨h.1, h.2.le⟩, show π * (D ^ 4 - d ^ 4) / 64 / (π * (D ^ 2 - d ^ 2) / 4) = (D ^ 2 + d ^ 2) / 4 ^ 2 by
    rw [show D ^ 4 - d ^ 4 = (D ^ 2 - d ^ 2) * (D ^ 2 + d ^ 2) by ring]; field_simp; norm_num, sqrt_div (by positivity), sqrt_sq (by norm_num)]

/-- Cev z d = 0,75 D: I in i iz ploskovnih integralov; Euler velja (σ_kr ≤ σ_P) natanko za λ = L_u/i ≥ λ_P.
trditev: UNI-ULFKKT-STROJGRAD/uklon#primer3-cev
besedilo: »cev: $I = \dfrac{\pi D^4 (1 - 0{,}75^4)}{64}$, $\quad i = \dfrac{\sqrt{D^2 + d^2}}{4}$, $\quad \lambda = \dfrac{L_u}{i}$, $\quad \lambda_P = \pi\sqrt{\dfrac{E}{\sigma_P}}$« -/
theorem primer3_cev {D d E σP L F lam : ℝ} (h : 0 < D ∧ d = 0.75 * D ∧ 0 < E ∧ 0 < σP ∧ 0 < L) (k : Krit .clenka E (Iz (kolobar d D)) L F) (hl : lam = L / (√(D ^ 2 + d ^ 2) / 4)) :
    Iz (kolobar d D) = π * D ^ 4 * (1 - 0.75 ^ 4) / 64 ∧ √(Iz (kolobar d D) / volume.real (kolobar d D)) = √(D ^ 2 + d ^ 2) / 4 ∧
    (F / volume.real (kolobar d D) ≤ σP ↔ π * √(E / σP) ≤ lam) := by
  obtain ⟨hD, hd, hE, hs, hL⟩ := h; have b : 0 ≤ d ∧ d < D := ⟨by rw [hd]; positivity, by linarith⟩
  have A : 0 < volume.real (kolobar d D) := by rw [ploscina ⟨b.1, b.2.le⟩]; have := pi_pos; have : 0 < D ^ 2 - d ^ 2 := by nlinarith [b.1, b.2]
                                               positivity
  refine ⟨by rw [icev ⟨b.1, b.2.le⟩, hd]; ring, pol_cev b, ?_⟩
  exact (mejna_vitkost (cevh ⟨hE, hL⟩ b) A hs k rfl rfl (by rw [beta.2.1, one_mul]; exact hl.trans (by rw [← pol_cev b, polmer]))).2.2.2
example := primer3_cev (D := 1) (E := 1) (σP := 1) (L := 1) ⟨by norm_num, rfl, by norm_num⟩ (krit _ (cevh (by norm_num) (by norm_num))) rfl

/-- Varnost n = F_kr/F je 3 natanko pri tej sili.
trditev: UNI-ULFKKT-STROJGRAD/uklon#primer3-sila
besedilo: »Potrebna kritična sila: $F_{kr} = 3 \cdot 12\,000 = 36\,000\,\mathrm{N}$.« -/
theorem primer3_sila (Fk : ℝ) : (Fk / 12000 = 3 ↔ Fk = 3 * 12000) ∧ (Fk / 12000 = 3 ↔ Fk = 36000) := by
  constructor <;> rw [div_eq_iff (by norm_num)]; norm_num

/-- Za poljuben presek (I) členkaste palice L = 800 mm iz jekla: F_kr ≥ 36 000 N natanko pri I ≥ I_potr.
trditev: UNI-ULFKKT-STROJGRAD/uklon#primer3-moment
besedilo: »Eulerjevo formulo obrnemo na $I$: $I_{\text{potr}} = \dfrac{36\,000 \cdot 800^2}{\pi^2 \cdot 200\,000}\,\mathrm{mm^4} \approx 11\,672\,\mathrm{mm^4}$. Ta zahteva velja za oba preseka, ker sta $L_u$ in $E$ enaka.« -/
theorem primer3_moment : |36000 * 800 ^ 2 / (π ^ 2 * 200000) - 11672| < 0.5 ∧ ∀ I F, 0 < I → Krit .clenka 200000 I 800 F → (36000 ≤ F ↔ 36000 * 800 ^ 2 / (π ^ 2 * 200000) ≤ I) := by
  have p := pi_kv; refine ⟨ulo rfl (by positivity) (by linarith) (by linarith), fun I F hI k => ?_⟩
  have := (primer3_obrazec (E := 200000) (L := 800) (F := 12000) (n := 3) (by norm_num)).1 I F hI k; norm_num at this ⊢; exact this
example := primer3_moment.2 1 _ one_pos (krit _ (by norm_num))

/-- Najmanjši premer polne palice d_p (tudi z zaokroženim I = 11 672) in palica 24 mm.
trditev: UNI-ULFKKT-STROJGRAD/uklon#primer3-polna
besedilo: »Polna palica, iz $I = \pi d^4/64$: $d_p = \sqrt[4]{64 \cdot 11\,672/\pi}\,\mathrm{mm} \approx 22{,}1\,\mathrm{mm}$. (Standardna palica $24\,\mathrm{mm}$ bi imela $I \approx 16\,286\,\mathrm{mm^4}$ in $F_{kr} \approx 50{,}2\,\mathrm{kN}$.)« -/
theorem primer3_polna : (∃ dp, dp ^ 4 = 64 * (36000 * 800 ^ 2 / (π ^ 2 * 200000)) / π ∧ |dp - 22.1| < 0.05 ∧ |dp - 22.08| < 0.005 ∧
      ∀ d F, 0 < d → Krit .clenka 200000 (Iz (kolobar 0 d)) 800 F → (36000 ≤ F ↔ dp ≤ d)) ∧ (∀ d, 0 < d → d ^ 4 = 64 * 11672 / π → |d - 22.1| < 0.05) ∧
    |Iz (kolobar 0 24) - 16286| < 0.5 ∧ ∀ F, Krit .clenka 200000 (Iz (kolobar 0 24)) 800 F → |F - 50200| < 50 := by
  obtain ⟨dp, h0, h1, h2⟩ := (primer3_obrazec (E := 200000) (L := 800) (F := 12000) (n := 3) (by norm_num)).2; have p := pi_kub; have p' := pi_meji
  have e : dp ^ 4 = 7372800 / π ^ 3 := by rw [h1]; have := pi_pos; field_simp; norm_num
  have a1 : (22.08 - 0.005 : ℝ) ^ 4 < dp ^ 4 := by rw [e, lt_div_iff₀ (by positivity)]; norm_num; linarith
  have a2 : dp ^ 4 < (22.08 + 0.005 : ℝ) ^ 4 := by rw [e, div_lt_iff₀ (by positivity)]; norm_num; linarith
  have q := kor 4 h0.le (by norm_num) a1 a2; have q' := abs_lt.1 q
  refine ⟨⟨dp, by rw [h1]; norm_num, abs_lt.2 ⟨by linarith [q'.1], by linarith [q'.2]⟩, q, fun d F hd k => ?_⟩, fun d hd h => ?_, ?_, fun F k => kpi3 (okrC (by norm_num) k) (by norm_num)⟩
  · have := h2 d F hd k; norm_num at this; exact this
  · refine kor 4 hd.le (by norm_num) ?_ ?_
    · rw [h, lt_div_iff₀ pi_pos]; norm_num; linarith
    · rw [h, div_lt_iff₀ pi_pos]; norm_num; linarith
  · exact kpi (k := 24 ^ 4 / 64) (by rw [ikrog (by norm_num)]; ring) (by norm_num)
example := primer3_polna.1.choose_spec.2.2.2 24 _ (by norm_num) (krit _ (okh (by norm_num)))
example := primer3_polna.2.1 _ (rpow_pos_of_pos (by have := pi_pos; positivity : (0 : ℝ) < 64 * 11672 / π) (4 : ℝ)⁻¹)
  (by have := rpow_inv_natCast_pow (by have := pi_pos; positivity : (0 : ℝ) ≤ 64 * 11672 / π) four_ne_zero; norm_num at this ⊢; exact this)
example := primer3_polna.2.2.2 _ (krit _ (okh (by norm_num)))

/-- Cev z d = 0,75 D: enak I kot polna palica natanko pri D⁴(1 − 0,75⁴) = d_p⁴; najmanjši D za F_kr ≥ 36 000 N; četrti koren iz 0,6836.
trditev: UNI-ULFKKT-STROJGRAD/uklon#primer3-zunanji
besedilo: »Cev potrebuje isti $I$: $D^4 (1 - 0{,}75^4) = d_p^4$. Ker je $1 - 0{,}75^4 \approx 0{,}6836$, je $D = d_p/\sqrt[4]{0{,}6836} \approx 22{,}08/0{,}9093\,\mathrm{mm} \approx 24{,}3\,\mathrm{mm}$ (z nezaokroženimi vmesnimi vrednostmi $24{,}29\,\mathrm{mm}$) in $d \approx 18{,}2\,\mathrm{mm}$. Isti $I$ dobimo z malo večjim zunanjim premerom, ker je material daleč od osi.« -/
theorem primer3_zunanji : (∀ D dp : ℝ, 0 < D → 0 < dp → (Iz (kolobar (0.75 * D) D) = Iz (kolobar 0 dp) ↔ D ^ 4 * (1 - 0.75 ^ 4) = dp ^ 4)) ∧ |1 - 0.75 ^ 4 - (0.6836 : ℝ)| < 0.00005 ∧
    (∀ x : ℝ, 0 < x → x ^ 4 = 0.6836 → |x - 0.9093| < 0.00005) ∧ |22.08 / 0.9093 - (24.3 : ℝ)| < 0.05 ∧
    ∃ D, |D - 24.3| < 0.05 ∧ |D - 24.29| < 0.005 ∧ |0.75 * D - 18.2| < 0.05 ∧ ∀ D' F, 0 < D' → Krit .clenka 200000 (Iz (kolobar (0.75 * D') D')) 800 F → (36000 ≤ F ↔ D ≤ D') := by
  have p := pi_kub; have c : ∀ D : ℝ, 0 < D → Iz (kolobar (0.75 * D) D) = π * (D ^ 4 * (1 - 0.75 ^ 4)) / 64 := fun D hD => by rw [icev ⟨by positivity, by linarith⟩]; ring
  refine ⟨fun D dp hD hd => ?_, by norm_num [abs_lt], fun x hx h => kor 4 hx.le (by norm_num) (by rw [h]; norm_num) (by rw [h]; norm_num), by norm_num [abs_lt], ?_⟩
  · rw [c D hD, ikrog hd.le, div_left_inj₀ (by norm_num), mul_right_inj' pi_pos.ne']
  · obtain ⟨m, m0, m1, m2⟩ := najm 4 (by norm_num) (show 0 < 7372800 / (1 - 0.75 ^ 4) / π ^ 3 by have := pi_pos; norm_num; positivity)
    have a1 : (24.29 - 0.005 : ℝ) ^ 4 < m ^ 4 := by rw [m1, lt_div_iff₀ (by positivity)]; norm_num; linarith
    have a2 : m ^ 4 < (24.29 + 0.005 : ℝ) ^ 4 := by rw [m1, div_lt_iff₀ (by positivity)]; norm_num; linarith
    have q := kor 4 m0.le (by norm_num) a1 a2; have q' := abs_lt.1 q
    refine ⟨m, abs_lt.2 ⟨by linarith [q'.1], by linarith [q'.2]⟩, q, abs_lt.2 ⟨by linarith [q'.1], by linarith [q'.2]⟩, fun D F hD k => ?_⟩
    rw [krC (cevh (by norm_num) ⟨by positivity, by linarith⟩) k, ← m2 D hD, c D hD, div_le_iff₀ (by positivity), div_le_iff₀ (by norm_num), le_div_iff₀ (by norm_num)]
    constructor <;> intro h <;> linarith
example := primer3_zunanji.2.2.1 (0.6836 ^ ((4 : ℝ)⁻¹)) (by positivity) (by have := rpow_inv_natCast_pow (by norm_num : (0 : ℝ) ≤ 0.6836) four_ne_zero; norm_num at this ⊢; exact this)
example := primer3_zunanji.2.2.2.2.choose_spec.2.2.2 25 _ (by norm_num) (krit _ (cevh (by norm_num) (by norm_num)))
example := primer3_zunanji.1 25 22 (by norm_num) (by norm_num)

/-- Ploščini prerezov z zapisanima premeroma, razmerje in prihranek; pri enakem I je razmerje natanko √0,28 ne glede na velikost.
trditev: UNI-ULFKKT-STROJGRAD/uklon#primer3-ploscini
besedilo: »Ploščini: polna $A = \pi \cdot 22{,}08^2/4\,\mathrm{mm^2} \approx 383\,\mathrm{mm^2}$, cev $A = \pi \cdot 24{,}29^2 \cdot (1 - 0{,}75^2)/4\,\mathrm{mm^2} \approx 203\,\mathrm{mm^2}$. Razmerje $\approx 0{,}53$: cev porabi okoli $47\,\%$ manj jekla.« -/
theorem primer3_ploscini {A A' : ℝ} (h : A = volume.real (kolobar 0 22.08)) (h' : A' = volume.real (kolobar (0.75 * 24.29) 24.29)) : A = π * 22.08 ^ 2 / 4 ∧ |A - 383| < 0.5 ∧
    A' = π * 24.29 ^ 2 * (1 - 0.75 ^ 2) / 4 ∧ |A' - 203| < 0.5 ∧ |A' / A - 0.53| < 0.005 ∧ |(1 - A' / A) * 100 - 47| < 0.5 ∧
    ∀ D d : ℝ, 0 < D → 0 < d → Iz (kolobar (0.75 * D) D) = Iz (kolobar 0 d) → (volume.real (kolobar (0.75 * D) D) / volume.real (kolobar 0 d)) ^ 2 = 0.28 := by
  have := pi_pos; rw [akrog (by norm_num)] at h; have e : A' = π * 24.29 ^ 2 * (1 - 0.75 ^ 2) / 4 := by rw [h', ploscina (by norm_num)]; ring
  have r : A' / A = 24.29 ^ 2 * (1 - 0.75 ^ 2) / 22.08 ^ 2 := by rw [e, h]; field_simp
  refine ⟨h, kpi (k := 22.08 ^ 2 / 4) (by rw [h]; ring) (by norm_num), e, kpi (k := 24.29 ^ 2 * (1 - 0.75 ^ 2) / 4) (by rw [e]; ring) (by norm_num), ?_, ?_, fun D d hD hd q => ?_⟩
  · rw [r]; norm_num [abs_lt]
  · rw [r]; norm_num [abs_lt]
  · have q' := (primer3_zunanji.1 D d hD hd).1 q
    rw [ploscina ⟨by positivity, by linarith⟩, akrog hd.le, show π * (D ^ 2 - (0.75 * D) ^ 2) / 4 / (π * d ^ 2 / 4) = 0.4375 * D ^ 2 / d ^ 2 by field_simp; ring, div_pow, ← pow_mul,
      ← q', mul_pow, ← pow_mul]
    field_simp; norm_num; ring
example := primer3_ploscini rfl rfl

/-- E = 200 000 MPa, σ_P = 200 MPa.
trditev: UNI-ULFKKT-STROJGRAD/uklon#primer3-meja
besedilo: »Mejna vitkost: $\lambda_P = \pi\sqrt{200\,000/200} \approx 99{,}3$.« -/
theorem primer3_meja : |π * √(200000 / 200) - 99.3| < 0.05 := mejna_jeklo.1

/-- Vztrajnostna polmera iz ploskovnih integralov; σ_kr = π²E/λ² je v obeh primerih pod 200 MPa.
trditev: UNI-ULFKKT-STROJGRAD/uklon#primer3-vitkosti
besedilo: »Polna palica: $i = 22{,}08/4 \approx 5{,}52\,\mathrm{mm}$, $\lambda \approx 800/5{,}52 \approx 145 > 99{,}3$. Cev: $i = 24{,}29 \cdot \sqrt{1 + 0{,}75^2}/4 \approx 7{,}59\,\mathrm{mm}$, $\lambda \approx 105 > 99{,}3$. Euler velja v obeh primerih, pri cevi že blizu meje.« -/
theorem primer3_vitkosti {i i' lam lam' : ℝ} (h : i = √(Iz (kolobar 0 22.08) / volume.real (kolobar 0 22.08))) (h' : i' = √(Iz (kolobar (0.75 * 24.29) 24.29) / volume.real (kolobar (0.75 * 24.29) 24.29)))
    (hl : lam = 800 / i) (hl' : lam' = 800 / i') : i = 22.08 / 4 ∧ i = 5.52 ∧ |lam - 145| < 0.5 ∧ 99.3 < lam ∧ i' = 24.29 * √(1 + 0.75 ^ 2) / 4 ∧ |i' - 7.59| < 0.005 ∧
    |lam' - 105| < 0.5 ∧ 99.3 < lam' ∧ π ^ 2 * 200000 / lam ^ 2 ≤ 200 ∧ π ^ 2 * 200000 / lam' ^ 2 ≤ 200 := by
  have m := (abs_lt.1 mejna_jeklo.1).2; have a : i = 22.08 / 4 := h.trans (pol_krog (by norm_num))
  have s : √(1 + 0.75 ^ 2) = (1.25 : ℝ) := by rw [show (1 + 0.75 ^ 2 : ℝ) = 1.25 ^ 2 by norm_num, sqrt_sq (by norm_num)]
  have b : i' = 24.29 * √(1 + 0.75 ^ 2) / 4 := by
    refine h'.trans ((pol_cev (by norm_num)).trans ?_)
    rw [show (24.29 : ℝ) ^ 2 + (0.75 * 24.29) ^ 2 = 24.29 ^ 2 * (1 + 0.75 ^ 2) by ring, sqrt_mul (by positivity), sqrt_sq (by norm_num)]
  have b' := b; rw [s] at b'; have l1 : 144 < lam ∧ |lam - 145| < 0.5 := by rw [hl, a]; norm_num [abs_lt]
  have l2 : 105 < lam' ∧ |lam' - 105| < 0.5 := by rw [hl', b']; norm_num [abs_lt]
  refine ⟨a, by rw [a]; norm_num, l1.2, by linarith [l1.1], b, by rw [b']; norm_num [abs_lt], l2.2, by linarith [l2.1], ?_, ?_⟩
  · exact (velja ⟨by norm_num, by norm_num, by linarith [l1.1]⟩).2 (by linarith [l1.1])
  · exact (velja ⟨by norm_num, by norm_num, by linarith [l2.1]⟩).2 (by linarith [l2.1])
example := primer3_vitkosti rfl rfl rfl rfl

/-- Vpeto–členkasta okrogla palica (β je izpeljan, na 0,005 enak 0,7).
trditev: UNI-ULFKKT-STROJGRAD/uklon#primer4-obrazec
besedilo: »$I = \dfrac{\pi d^4}{64}$, $\quad L_u = \beta L$, $\quad F_{kr} = \dfrac{\pi^2 E I}{L_u^2}$« -/
theorem primer4_obrazec {E d L Lu F : ℝ} (h : 0 < E ∧ 0 < d ∧ 0 < L) (hLu : Lu = β .vpetoClenek * L) (k : Krit .vpetoClenek E (Iz (kolobar 0 d)) L F) :
    Iz (kolobar 0 d) = π * d ^ 4 / 64 ∧ F = π ^ 2 * E * Iz (kolobar 0 d) / Lu ^ 2 ∧ |Lu / L - 0.7| < 0.005 :=
  ⟨ikrog h.2.1.le, by rw [hLu]; exact krE (okh h) k, by rw [hLu, mul_div_cancel_right₀ _ h.2.2.ne']; exact beta.2.2.1⟩
example := primer4_obrazec (E := 1) (d := 1) (L := 1) (by norm_num) rfl (krit _ (okh (by norm_num)))

/-- Integral za d = 8 mm.
trditev: UNI-ULFKKT-STROJGRAD/uklon#primer4-moment
besedilo: »$I = \pi \cdot 8^4/64\,\mathrm{mm^4} \approx 201{,}06\,\mathrm{mm^4}$.« -/
theorem primer4_moment : Iz (kolobar 0 8) = π * 8 ^ 4 / 64 ∧ |Iz (kolobar 0 8) - 201.06| < 0.005 :=
  ⟨ikrog (by norm_num), kpi (k := 64) (by rw [ikrog (by norm_num)]; ring) (by norm_num)⟩

/-- Zaokrožen β = 0,7; s točnim β je odstopanje pod 2 mm.
trditev: UNI-ULFKKT-STROJGRAD/uklon#primer4-dolzina
besedilo: »$L_u = 0{,}7 \cdot 350 = 245\,\mathrm{mm}$.« -/
theorem primer4_dolzina : (0.7 : ℝ) * 350 = 245 ∧ |β .vpetoClenek * 350 - 245| < 2 := by
  have := abs_lt.1 beta.2.2.1; exact ⟨by norm_num, abs_lt.2 ⟨by linarith [this.1], by linarith [this.2]⟩⟩

/-- Račun z β = 0,7 in I = 201,06; prava kritična sila F (s točnim β) se od njega loči za manj kot 100 N. λ = 245/2 = 122,5 je nad mejno vitkostjo.
trditev: UNI-ULFKKT-STROJGRAD/uklon#primer4-sila
besedilo: »$F_{kr} = \dfrac{\pi^2 \cdot 200\,000 \cdot 201{,}06}{245^2}\,\mathrm{N} \approx 6612\,\mathrm{N}$, varnost $\approx 6612/150 \approx 44$. Ost je kratka, zato je uklon daleč. Vitkost je $\lambda = 245/2 \approx 123$, Euler torej velja.« -/
theorem primer4_sila {F i : ℝ} (k : Krit .vpetoClenek 200000 (Iz (kolobar 0 8)) 350 F) (hi : i = √(Iz (kolobar 0 8) / volume.real (kolobar 0 8))) :
    |π ^ 2 * 200000 * 201.06 / 245 ^ 2 - 6612| < 0.5 ∧ |6612 / 150 - (44 : ℝ)| < 0.5 ∧ |F - 6612| < 100 ∧ |F / 150 - 44| < 1 ∧ i = 2 ∧ |245 / i - 123| ≤ 0.5 ∧
    mejna 200000 200 < 245 / i := by
  have b := abs_lt.1 beta.2.2.1; have m := (abs_lt.1 mejna_jeklo.1).2; have p := pi_kub; have e := krE (okh (by norm_num)) k; rw [Fe, primer4_moment.1] at e
  have a : i = 2 := by rw [hi]; exact (pol_krog (by norm_num)).trans (by norm_num)
  have l1 : (0.695 * 350) ^ 2 ≤ (β .vpetoClenek * 350) ^ 2 := by refine pow_le_pow_left₀ (by norm_num) (by linarith [b.1]) 2
  have l2 : (β .vpetoClenek * 350) ^ 2 ≤ (0.705 * 350) ^ 2 := by refine pow_le_pow_left₀ (by linarith [b.1]) (by linarith [b.2]) 2
  have f : |F - 6612| < 100 := by
    refine ulo e (by linarith [l1]) ?_ ?_ <;> ring_nf at l1 l2 ⊢ <;> linarith
  have f' := abs_lt.1 f
  refine ⟨kpi2 (k := 200000 * 201.06 / 245 ^ 2) (by ring) (by norm_num), by norm_num [abs_lt], f, abs_lt.2 ⟨by linarith [f'.1], by linarith [f'.2]⟩, a, by rw [a]; norm_num, by rw [a]; linarith⟩
example := primer4_sila (krit _ (okh (by norm_num))) rfl

/-! ## Pogoste napake in povzetek -/

/-- Palica s premerom 10 mm in dolžino 1 m: pri kritični sili je napetost F/A okoli dvajsetkrat pod mejo tečenja 235 MPa.
trditev: UNI-ULFKKT-STROJGRAD/uklon#napaka-tecenje
besedilo: »Misel »dokler je napetost pod mejo tečenja, je vse v redu« pri vitki palici odpove: izboči se pri dvajsetkrat manjši sili.« -/
theorem napaka_tecenje {F : ℝ} (k : Krit .clenka 200000 (Iz (kolobar 0 10)) 1000 F) : F / volume.real (kolobar 0 10) < 235 ∧ Ukrivljena .clenka (200000 * Iz (kolobar 0 10)) 1000 F ∧
    |235 * volume.real (kolobar 0 10) / F - 20| < 1 := by
  obtain ⟨a, -, b, c, d⟩ := palica_deset k; have a := abs_lt.1 a; have d := abs_lt.1 d
  exact ⟨by rw [div_lt_iff₀ (by linarith [a.1])]; linarith [a.1], k.1.2, abs_lt.2 ⟨by linarith [d.1], by linarith [d.2]⟩⟩
example := napaka_tecenje (krit _ (okh (by norm_num)))

/-- Konzola in členkasta palica z istimi E, I, L; z L namesto L_u bi dobili štirikrat preveč.
trditev: UNI-ULFKKT-STROJGRAD/uklon#napaka-dolzina
besedilo: »**$L$ namesto $L_u$.** Pri konzoli je $L_u = 2L$, kritična sila je štirikrat manjša od členkaste. Najprej določi podpore, potem $\beta$.« -/
theorem napaka_dolzina {E I L F F' : ℝ} (h : 0 < E ∧ 0 < I ∧ 0 < L) (k : Krit .konzola E I L F) (k' : Krit .clenka E I L F') : β .konzola * L = 2 * L ∧ F = F' / 4 ∧ F ≠ Fe E I L := by
  have e : F = F' / 4 := by rw [krK h k, krC h k']; have := h.2.2; field_simp; norm_num
  have p := k'.1.1; refine ⟨by rw [beta.1], e, ?_⟩; rw [Fe, ← krC h k', e]; intro; linarith
example := napaka_dolzina (E := 1) (I := 1) (L := 1) (by norm_num) (krit _ (by norm_num)) (krit _ (by norm_num))

/-- pomozno – Polarni moment je dvakratnik -/
theorem jdvai {d : ℝ} (h : 0 ≤ d) : Jp (kolobar 0 d) = 2 * Iz (kolobar 0 d) := by rw [jkrog h, ikrog h]; ring

/-- J = ∫ ρ² dA in I = ∫ y² dA po istem krogu; vstavljeni J podvoji pravo kritično silo (pri vsaki podpori).
trditev: UNI-ULFKKT-STROJGRAD/uklon#napaka-polarni
besedilo: »**Polarni $J$ namesto $I$.** Iz torzije si zapomniš $J = \pi d^4/32$ in ga vstaviš. Ker je $J = 2I$, dobiš dvakrat preveliko kritično silo. Uklon je upogib, zato $I = \pi d^4/64$.« -/
theorem napaka_polarni {p : Podpora} {E d L F : ℝ} (h : 0 < E ∧ 0 < d ∧ 0 < L) (k : Krit p E (Iz (kolobar 0 d)) L F) : Jp (kolobar 0 d) = π * d ^ 4 / 32 ∧
    Iz (kolobar 0 d) = π * d ^ 4 / 64 ∧ Jp (kolobar 0 d) = 2 * Iz (kolobar 0 d) ∧ Fe E (Jp (kolobar 0 d)) (β p * L) = 2 * F ∧ Fe E (Jp (kolobar 0 d)) (β p * L) ≠ F := by
  have e : Fe E (Jp (kolobar 0 d)) (β p * L) = 2 * F := by rw [krE (okh h) k, jdvai h.2.1.le, Fe, Fe]; ring
  have := k.1.1; exact ⟨jkrog h.2.1.le, ikrog h.2.1.le, jdvai h.2.1.le, e, by rw [e]; intro; linarith⟩
example := napaka_polarni (E := 1) (d := 1) (L := 1) (by norm_num) (krit .clenka (okh (by norm_num)))

/-- Velja za vse obravnavane podpore; F je najmanjša tlačna sila z ukrivljeno ravnovesno lego.
trditev: UNI-ULFKKT-STROJGRAD/uklon#povzetek-sila
besedilo: »Eulerjeva kritična sila: $F_{kr} = \pi^2 E I / L_u^2$, $L_u = \beta L$.« -/
theorem povzetek_sila (p : Podpora) {E I L Lu : ℝ} (h : 0 < E ∧ 0 < I ∧ 0 < L) (e : Lu = β p * L) :
    Ukrivljena p (E * I) L (π ^ 2 * E * I / Lu ^ 2) ∧ ∀ F, 0 < F → F < π ^ 2 * E * I / Lu ^ 2 → ¬Ukrivljena p (E * I) L F := by
  subst e; have k := krit p h; exact ⟨k.1.2, fun F h0 h1 c => absurd (k.2 ⟨h0, c⟩) (not_le.2 h1)⟩
example := povzetek_sila (.vpetoClenek) (E := 1) (I := 1) (L := 1) (by norm_num) rfl

/-- Jeklo (E = 200 GPa, σ_P = 200 MPa), poljuben presek in podpora: nad vitkostjo 100 je σ_kr = F_kr/A pod mejo proporcionalnosti, pod 99 pa nad njo.
trditev: UNI-ULFKKT-STROJGRAD/uklon#povzetek-vitkost
besedilo: »Euler velja v elastičnem območju; pri jeklu za vitkost $\lambda = L_u/i \gtrsim 100$, $i = \sqrt{I/A}$.« -/
theorem povzetek_vitkost {p : Podpora} {I A L F i lam : ℝ} (h : 0 < I ∧ 0 < A ∧ 0 < L) (k : Krit p 200000 I L F) (hi : i = √(I / A)) (hl : lam = β p * L / i) :
    (100 ≤ lam → F / A ≤ 200) ∧ (lam ≤ 99 → 200 < F / A) := by
  obtain ⟨a, b, c, d⟩ := napetost (p := p) ⟨by norm_num, h.1, h.2.2⟩ h.2.1 k rfl hi hl; rw [a, b, c]; exact ⟨vitkost_jekla.2.2.1 lam, vitkost_jekla.2.2.2.1 lam d⟩
example := (povzetek_vitkost (I := 1) (A := 1) (L := 100) (by norm_num) (krit .clenka (by norm_num)) rfl rfl).1 (by rw [beta.2.1]; norm_num)
example := (povzetek_vitkost (I := 1) (A := 1) (L := 1) (by norm_num) (krit .clenka (by norm_num)) rfl rfl).2 (by rw [beta.2.1]; norm_num)

/-! ## Za izpit -/

/-- pomozno – Moment pravokotnika in pogoji za kritične sile opornice -/
theorem oph {b h : ℝ} (hb : 0 < b) (hh : 0 < h) : (0 < (11000 : ℝ) ∧ 0 < Iz (prav b h) ∧ 0 < (3000 : ℝ)) ∧ (0 < (11000 : ℝ) ∧ 0 < Iy (prav b h) ∧ 0 < (3000 : ℝ)) := by
  obtain ⟨a, c, -⟩ := iprav hb.le hh.le; rw [a, c]; refine ⟨⟨?_, ?_, ?_⟩, ?_, ?_, ?_⟩ <;> positivity

/-- pomozno – Sili opornice: močna os (členka) in šibka os (s prečko) -/
theorem ops {b h F F' : ℝ} (hb : 0 < b) (hh : 0 < h) (k : Krit .clenka 11000 (Iz (prav b h)) 3000 F) (k' : Krit .precka 11000 (Iy (prav b h)) 3000 F') :
    F = 11000 * (b * h ^ 3) / (12 * 3000 ^ 2) * π ^ 2 ∧ F' = 11000 * (h * b ^ 3) / (12 * 1500 ^ 2) * π ^ 2 := by
  obtain ⟨a, c, -⟩ := iprav hb.le hh.le; rw [krC (oph hb hh).1 k, krP (oph hb hh).2 k', a, c]; constructor <;> ring

/-- Vztrajnostna momenta sta ploskovna integrala; β za členkasto palico in za palico s prečko na sredini (izpeljano).
trditev: UNI-ULFKKT-STROJGRAD/uklon#naloga1-osi
besedilo: »Močna os: $I = b h^3/12$, $L_u = L = 3000\,\mathrm{mm}$. Šibka os: $I = h b^3/12$, prečka razpolovi uklonsko dolžino, $L_u = L/2 = 1500\,\mathrm{mm}$.« -/
theorem naloga1_osi {b h : ℝ} (hb : 0 < b) (hh : 0 < h) : Iz (prav b h) = b * h ^ 3 / 12 ∧ β .clenka * 3000 = 3000 ∧ Iy (prav b h) = h * b ^ 3 / 12 ∧ β .precka * 3000 = 3000 / 2 ∧
    β .precka * 3000 = 1500 := by
  obtain ⟨a, c, -⟩ := iprav hb.le hh.le; rw [beta.2.1, beta.2.2.2.2]; exact ⟨a, by norm_num, c, by norm_num, by norm_num⟩
example := naloga1_osi (b := 1) (h := 1) one_pos one_pos

/-- F je kritična sila okoli močne, F' okoli šibke osi (s prečko).
trditev: UNI-ULFKKT-STROJGRAD/uklon#naloga1-razmerje
besedilo: »Enaka varnost pomeni enaki kritični sili, kar da enačbo $\dfrac{b h^3}{12 L^2} = \dfrac{h b^3}{12 (L/2)^2}$, torej $h^2 = 4 b^2$ in $h = 2b$.« -/
theorem naloga1_razmerje {b h F F' : ℝ} (hb : 0 < b) (hh : 0 < h) (k : Krit .clenka 11000 (Iz (prav b h)) 3000 F) (k' : Krit .precka 11000 (Iy (prav b h)) 3000 F') :
    (F = F' ↔ b * h ^ 3 / (12 * 3000 ^ 2) = h * b ^ 3 / (12 * (3000 / 2) ^ 2)) ∧ (F = F' ↔ h ^ 2 = 4 * b ^ 2) ∧ (F = F' ↔ h = 2 * b) := by
  obtain ⟨e, e'⟩ := ops hb hh k k'; have p : π ^ 2 ≠ 0 := by have := pi_pos; positivity
  have a : F = F' ↔ b * h ^ 3 / (12 * 3000 ^ 2) = h * b ^ 3 / (12 * (3000 / 2) ^ 2) := by
    rw [e, e', mul_left_inj' p]; constructor <;> intro q <;> linarith
  have c : F = F' ↔ h ^ 2 = 4 * b ^ 2 := by
    rw [a]
    constructor <;> intro q
    · refine mul_left_cancel₀ (mul_pos hb hh).ne' ?_; linear_combination 12 * 3000 ^ 2 * q
    · linear_combination b * h / (12 * 3000 ^ 2) * q
  refine ⟨a, c, c.trans ⟨fun q => ?_, fun q => by rw [q]; ring⟩⟩; exact (pow_left_inj₀ hh.le (by positivity) two_ne_zero).1 (by rw [q]; ring)
example := naloga1_razmerje (b := 1) (h := 2) (by norm_num) (by norm_num) (krit _ (oph (by norm_num) (by norm_num)).1) (krit _ (oph (by norm_num) (by norm_num)).2)

/-- Varnost F_kr/F = 3 pri F = 10 000 N.
trditev: UNI-ULFKKT-STROJGRAD/uklon#naloga1-sila
besedilo: »Potrebna kritična sila: $F_{kr} = 3 \cdot 10\,000 = 30\,000\,\mathrm{N}$.« -/
theorem naloga1_sila {Fk : ℝ} (h : Fk / 10000 = 3) : Fk = 3 * 10000 ∧ Fk = 30000 := by rw [div_eq_iff (by norm_num)] at h; exact ⟨h, by rw [h]; norm_num⟩
example := naloga1_sila (Fk := 30000) (by norm_num)

/-- I pravokotnika b × 2b; kritična sila je 30 000 N natanko pri tem b⁴.
trditev: UNI-ULFKKT-STROJGRAD/uklon#naloga1-cetrta-potenca
besedilo: »Pri $h = 2b$ je $I = b (2b)^3/12 = 2b^4/3$. Iz $F_{kr} = \pi^2 E I/L^2$: $b^4 = \dfrac{3 F_{kr} L^2}{2 \pi^2 E} = \dfrac{3 \cdot 30\,000 \cdot 3000^2}{2 \pi^2 \cdot 11\,000}\,\mathrm{mm^4} \approx 3{,}73 \cdot 10^6\,\mathrm{mm^4}$.« -/
theorem naloga1_cetrta_potenca {b F : ℝ} (hb : 0 < b) (k : Krit .clenka 11000 (Iz (prav b (2 * b))) 3000 F) : Iz (prav b (2 * b)) = b * (2 * b) ^ 3 / 12 ∧
    Iz (prav b (2 * b)) = 2 * b ^ 4 / 3 ∧ (F = 30000 ↔ b ^ 4 = 3 * 30000 * 3000 ^ 2 / (2 * π ^ 2 * 11000)) ∧ |3 * 30000 * 3000 ^ 2 / (2 * π ^ 2 * 11000) - 3.73 * 10 ^ 6| < 0.005 * 10 ^ 6 := by
  have a := (iprav hb.le (by positivity : 0 ≤ 2 * b)).1; have p := pi_kv; refine ⟨a, by rw [a]; ring, ?_, ulo rfl (by positivity) (by linarith) (by linarith)⟩
  rw [krC (oph hb (by positivity)).1 k, a, div_eq_iff (by norm_num), eq_div_iff (by positivity)]
  constructor <;> intro q <;> linarith
example := naloga1_cetrta_potenca (b := 1) one_pos (krit _ (oph (by norm_num) (by norm_num)).1)

/-- Vztrajnostna polmera pravokotnika okoli obeh osi iz ploskovnih integralov; pri h = 2b sta vitkosti enaki, pri h = 87,9 mm in tudi z i = 25,4 mm je λ ≈ 118.
trditev: UNI-ULFKKT-STROJGRAD/uklon#naloga1-vitkost
besedilo: »Vitkost okoli močne osi: $i = h/\sqrt{12} \approx 25{,}4\,\mathrm{mm}$, $\lambda = 3000/25{,}4 \approx 118$. Okoli šibke osi: $i = b/\sqrt{12}$, $L_u = 1500\,\mathrm{mm}$, kar da isto vitkost $\approx 118$. Ker je $118 > 100$, Euler velja.« -/
theorem naloga1_vitkost {b h i i' : ℝ} (hh : h = 87.9) (hb : h = 2 * b) (hi : i = √(Iz (prav b h) / volume.real (prav b h))) (hi' : i' = √(Iy (prav b h) / volume.real (prav b h))) :
    i = h / √12 ∧ |i - 25.4| < 0.05 ∧ |3000 / 25.4 - (118 : ℝ)| < 0.5 ∧ |3000 / i - 118| < 0.5 ∧ i' = b / √12 ∧ 1500 / i' = 3000 / i ∧ 100 < 3000 / i := by
  have b0 : 0 < b := by linarith
  have h0 : 0 < h := by linarith
  obtain ⟨a, c, d, -⟩ := iprav b0.le h0.le
  have e : i = h / √12 := by rw [hi, a, d, show b * h ^ 3 / 12 / (b * h) = h ^ 2 / 12 by field_simp, sqrt_div (by positivity), sqrt_sq h0.le]
  have e' : i' = b / √12 := by rw [hi', c, d, show h * b ^ 3 / 12 / (b * h) = b ^ 2 / 12 by field_simp, sqrt_div (by positivity), sqrt_sq b0.le]
  have s : 3.464 < √12 ∧ √12 < 3.4642 := ⟨by rw [lt_sqrt (by norm_num)]; norm_num, by rw [sqrt_lt' (by norm_num)]; norm_num⟩; have q : |3000 / i - 118| < 0.5 := by
    refine ulo (p := 3000 * √12) (q := 87.9) (by rw [e, hh]; field_simp) (by norm_num) ?_ ?_ <;> norm_num <;> linarith [s.1, s.2]
  refine ⟨e, ulo (p := h) (q := √12) e (by positivity) (by rw [hh]; norm_num; linarith [s.2]) (by rw [hh]; norm_num; linarith [s.1]), by norm_num [abs_lt], q, e', ?_, by linarith [(abs_lt.1 q).1]⟩
  rw [e, e', hb]; field_simp; norm_num
example := naloga1_vitkost rfl (by norm_num : (87.9 : ℝ) = 2 * 43.95) rfl rfl

/-- Prečni prerez 45 × 90 mm: kritični sili v obeh smereh.
trditev: UNI-ULFKKT-STROJGRAD/uklon#naloga1-letev
besedilo: »Letev $45 \times 90\,\mathrm{mm}$: v obeh smereh je $F_{kr} = \dfrac{\pi^2 \cdot 11\,000 \cdot 45 \cdot 90^3}{12 \cdot 3000^2}\,\mathrm{N} \approx 32{,}98\,\mathrm{kN}$, varnost $\approx 32{,}98/10 \approx 3{,}3$.« -/
theorem naloga1_letev {F F' : ℝ} (k : Krit .clenka 11000 (Iz (prav 45 90)) 3000 F) (k' : Krit .precka 11000 (Iy (prav 45 90)) 3000 F') :
    F = F' ∧ F = π ^ 2 * 11000 * 45 * 90 ^ 3 / (12 * 3000 ^ 2) ∧ |F / 1000 - 32.98| < 0.005 ∧ |F / 10000 - 3.3| < 0.05 := by
  obtain ⟨e, e'⟩ := ops (by norm_num) (by norm_num) k k'
  exact ⟨by rw [e, e']; ring, by rw [e]; ring, kpi2 (k := 11000 * (45 * 90 ^ 3) / (12 * 3000 ^ 2) / 1000) (by rw [e]; ring) (by norm_num),
    kpi2 (k := 11000 * (45 * 90 ^ 3) / (12 * 3000 ^ 2) / 10000) (by rw [e]; ring) (by norm_num)⟩
example := naloga1_letev (krit _ (oph (by norm_num) (by norm_num)).1) (krit _ (oph (by norm_num) (by norm_num)).2)

/-- Najmanjša širina b₀ pri h = 2b za kritično silo vsaj 30 000 N, njena vitkost in varnost letve (tudi v smeri s prečko).
trditev: UNI-ULFKKT-STROJGRAD/uklon#naloga1-odgovor
besedilo: »Odgovor: optimalno razmerje je $h/b = 2$; potrebujemo vsaj $b \approx 44\,\mathrm{mm}$ in $h \approx 88\,\mathrm{mm}$; vitkost $118$ dovoljuje Eulerja; letev $45 \times 90\,\mathrm{mm}$ ima varnost okoli $3{,}3$.« -/
theorem naloga1_odgovor : (∃ b₀, |b₀ - 44| < 0.5 ∧ |2 * b₀ - 88| < 0.5 ∧ (∀ b F, 0 < b → Krit .clenka 11000 (Iz (prav b (2 * b))) 3000 F → (30000 ≤ F ↔ b₀ ≤ b)) ∧
      |3000 / (2 * b₀ / √12) - 118| < 0.5) ∧ ∀ F, Krit .clenka 11000 (Iz (prav 45 90)) 3000 F ∨ Krit .precka 11000 (Iy (prav 45 90)) 3000 F → |F / 10000 - 3.3| < 0.05 := by
  have p := pi_kv; constructor
  · obtain ⟨m, m0, m1, m2⟩ := najm 4 (by norm_num) (show 0 < 3 * 30000 * 3000 ^ 2 / (2 * π ^ 2 * 11000) by have := pi_pos; positivity)
    have q := kor (x := m) (a := 43.95) (e := 0.05) 4 m0.le (by norm_num) (by rw [m1, lt_div_iff₀ (by positivity)]; norm_num; linarith)
      (by rw [m1, div_lt_iff₀ (by positivity)]; norm_num; linarith)
    have q' := abs_lt.1 q; refine ⟨m, abs_lt.2 ⟨by linarith [q'.1], by linarith [q'.2]⟩, abs_lt.2 ⟨by linarith [q'.1], by linarith [q'.2]⟩, fun b F hb k => ?_, ?_⟩
    · rw [krC (oph hb (by positivity)).1 k, (iprav hb.le (by positivity : 0 ≤ 2 * b)).1, ← m2 b hb, div_le_iff₀ (by positivity), le_div_iff₀ (by norm_num)]
      constructor <;> intro <;> linarith
    · have s : 3.464 < √12 ∧ √12 < 3.4642 := ⟨by rw [lt_sqrt (by norm_num)]; norm_num, by rw [sqrt_lt' (by norm_num)]; norm_num⟩
      refine ulo (p := 3000 * √12) (q := 2 * m) (by field_simp) (by positivity) ?_ ?_ <;> linarith [s.1, s.2, q'.1, q'.2]
  · rintro F (k | k)
    · exact (naloga1_letev k (krit _ (oph (by norm_num) (by norm_num)).2)).2.2.2
    · have l := naloga1_letev (krit _ (oph (by norm_num) (by norm_num)).1) k; rw [← l.1]; exact l.2.2.2
example := naloga1_odgovor.1.choose_spec.2.2.1 45 _ (by norm_num) (krit _ (oph (by norm_num) (by norm_num)).1)
example := naloga1_odgovor.2 _ (.inl (krit _ (oph (by norm_num) (by norm_num)).1))

/-- Lega konzole z odmikom vrha δ: EI·w'' = F(δ − w) da zapisano enačbo.
trditev: UNI-ULFKKT-STROJGRAD/uklon#naloga2-enacba
besedilo: »Konzola: os $x$ od vpetja, vrh se odmakne za $\delta$. Moment v prerezu $x$ je $F(\delta - w)$, zato $w'' + k^2 w = k^2\delta$, $k^2 = F/(EI)$.« -/
theorem naloga2_enacba {E I L F k δ : ℝ} {w w' : ℝ → ℝ} (h : 0 < E ∧ 0 < I ∧ 0 < L) (hk : 0 < k) (e : k ^ 2 = F / (E * I)) (l : Lega .konzola (E * I) L F w w') (hδ : w L = δ) :
    ∀ x ∈ Icc 0 L, E * I * deriv w' x = F * (δ - w x) ∧ deriv w' x + k ^ 2 * w x = k ^ 2 * δ := by
  subst hδ; intro x hx; have a := ((konzola h hk e l).1 x hx).deriv; have := h.1; have := h.2.1; rw [a]; exact ⟨by rw [e]; field_simp, by ring⟩
example := naloga2_enacba (E := 1) (I := 1) (L := 1) (k := π / 2) (F := (π / 2) ^ 2) (by norm_num) (by positivity) (by norm_num) konzola_zgled rfl

/-- Vsaka rešitev enačbe w'' = k²(δ − w) na [0, L] ima to obliko; robna pogoja določita A in B.
trditev: UNI-ULFKKT-STROJGRAD/uklon#naloga2-resitev
besedilo: »Splošna rešitev je $w = A \sin kx + B \cos kx + \delta$. Iz $w'(0) = 0$ sledi $A = 0$, iz $w(0) = 0$ pa $B = -\delta$, torej $w = \delta(1 - \cos kx)$.« -/
theorem naloga2_resitev {k L δ : ℝ} {w w' : ℝ → ℝ} (hk : 0 < k) (a : ∀ x ∈ Icc 0 L, HasDerivAt w (w' x) x) (b : ∀ x ∈ Icc 0 L, HasDerivAt w' (k ^ 2 * δ - k ^ 2 * w x) x) :
    ∃ A B, (∀ x ∈ Icc 0 L, w x = A * sin (k * x) + B * cos (k * x) + δ) ∧ (w' 0 = 0 ↔ A = 0) ∧ (w 0 = 0 ↔ B = -δ) ∧
      (w' 0 = 0 → w 0 = 0 → ∀ x ∈ Icc 0 L, w x = δ * (1 - cos (k * x))) := by
  have o := resi (c := δ) (q := 0) hk.ne' a fun x hx => (b x hx).congr_deriv (by ring)
  refine ⟨w' 0 / k, w 0 - δ, fun x hx => by rw [(o x hx).1]; ring, by simp [hk.ne'], ⟨fun h => by rw [h]; ring, fun h => by linarith⟩, fun h1 h0 x hx => by rw [(o x hx).1, h1, h0]; ring⟩
example := naloga2_resitev (δ := 1) (L := 1) (by positivity : 0 < π / 2) konzola_zgled.1.naklon (fun x hx => (odvW (π / 2) 1 0 (-1) 0 x).2.congr_deriv (by ring))

/-- Pogoj na vrhu konzole in najmanjši pozitivni kL s cos kL = 0.
trditev: UNI-ULFKKT-STROJGRAD/uklon#naloga2-pogoj
besedilo: »Na vrhu $w(L) = \delta$ da $\delta \cos kL = 0$. Za $\delta \neq 0$ je $\cos kL = 0$, najmanjša rešitev $kL = \pi/2$.« -/
theorem naloga2_pogoj {k L δ : ℝ} {w : ℝ → ℝ} (hw : ∀ x ∈ Icc 0 L, w x = δ * (1 - cos (k * x))) (hL : 0 < L) (hk : 0 < k) (h : w L = δ) :
    δ * cos (k * L) = 0 ∧ (δ ≠ 0 → cos (k * L) = 0 ∧ π / 2 ≤ k * L) ∧ IsLeast {u | 0 < u ∧ cos u = 0} (π / 2) := by
  have a := hw L ⟨hL.le, le_rfl⟩; have m : δ * cos (k * L) = 0 := by linarith
  refine ⟨m, fun d => ?_, ⟨by have := pi_pos; positivity, cos_pi_div_two⟩, fun u hu => cos0 hu.1 hu.2⟩; have c := (mul_eq_zero.1 m).resolve_left d
  exact ⟨c, cos0 (mul_pos hk hL) c⟩
example := naloga2_pogoj (k := π / 2) (L := 1) (δ := 1) (w := fun x => 1 * (1 - cos (π / 2 * x))) (fun x _ => rfl) one_pos (by positivity) (by simp)

/-- kL = π/2 da silo, ki je kritična; oblika δ(1 − cos kx) je zrcaljena polovica loka členkaste palice dolžine 2L: v razdalji x od vpetja je δ − w enak odmiku loka δ sin(πs/(2L)) pri s = L + x.
trditev: UNI-ULFKKT-STROJGRAD/uklon#naloga2-konzola
besedilo: »$F_{kr} = k^2 EI = \dfrac{\pi^2 EI}{4L^2} = \dfrac{\pi^2 EI}{(2L)^2}$, zato $L_u = 2L$ in $\beta = 2$. Oblika je četrt sinusnega vala, polovica loka členkaste palice dolžine $2L$.« -/
theorem naloga2_konzola {E I L F k δ : ℝ} (h : 0 < E ∧ 0 < I ∧ 0 < L) (e : k ^ 2 = F / (E * I)) (hk : k * L = π / 2) : F = k ^ 2 * (E * I) ∧ F = π ^ 2 * (E * I) / (4 * L ^ 2) ∧
    F = π ^ 2 * (E * I) / (2 * L) ^ 2 ∧ Krit .konzola E I L F ∧ β .konzola * L = 2 * L ∧ β .konzola = 2 ∧ ∀ x, δ - δ * (1 - cos (k * x)) = δ * sin (π * (L + x) / (2 * L)) := by
  obtain ⟨hE, hI, hL⟩ := h; have a : F = k ^ 2 * (E * I) := by rw [e]; field_simp
  have k' : k = π / (2 * L) := by field_simp; linarith
  have b : F = π ^ 2 * (E * I) / (2 * L) ^ 2 := by rw [a, k']; ring
  refine ⟨a, by rw [b]; ring, b, ?_, by rw [beta.1], beta.1, fun x => ?_⟩
  · have := krit .konzola ⟨hE, hI, hL⟩; rwa [Fe, beta.1, mul_assoc, ← b] at this
  · rw [show π * (L + x) / (2 * L) = k * x + π / 2 by rw [k']; field_simp; ring, sin_add_pi_div_two]; ring
example := naloga2_konzola (E := 1) (I := 1) (L := 1) (k := π / 2) (δ := 1) (by norm_num) (by rw [mul_one, div_one]) (mul_one _)

/-- Poljubna podpora in presek; za jeklo E/σ_P = 1000.
trditev: UNI-ULFKKT-STROJGRAD/uklon#naloga2-mejna
besedilo: »Mejna vitkost: $\sigma_{kr} = F_{kr}/A = \pi^2 E i^2/L_u^2 = \pi^2 E/\lambda^2$. Pogoj $\sigma_{kr} \le \sigma_P$ da $\lambda \ge \lambda_P = \pi\sqrt{E/\sigma_P} = \pi\sqrt{1000} \approx 99{,}3$.« -/
theorem naloga2_mejna {p : Podpora} {E I A L F Lu i lam σP : ℝ} (h : 0 < E ∧ 0 < I ∧ 0 < L) (hA : 0 < A) (hs : 0 < σP) (k : Krit p E I L F) (hLu : Lu = β p * L) (hi : i = √(I / A))
    (hl : lam = Lu / i) : F / A = π ^ 2 * E * i ^ 2 / Lu ^ 2 ∧ F / A = π ^ 2 * E / lam ^ 2 ∧ (F / A ≤ σP ↔ π * √(E / σP) ≤ lam) ∧ (E = 200000 → σP = 200 → π * √(E / σP) = π * √1000) ∧
    |π * √1000 - 99.3| < 0.05 := by
  obtain ⟨a, b, c, d⟩ := mejna_vitkost h hA hs k hLu hi hl
  exact ⟨by rw [a, b], by rw [a, b, c], d, fun x y => by rw [x, y]; exact mejna_jeklo.2, by rw [← mejna_jeklo.2]; exact mejna_jeklo.1⟩
example := (naloga2_mejna (E := 200000) (I := 1) (A := 1) (L := 1) (σP := 200) (by norm_num) (by norm_num) (by norm_num) (krit .konzola (by norm_num)) rfl rfl rfl).2.2.2.1 rfl rfl

/-- Konzola L = 600 mm, d = 30 mm; i iz ploskovnih integralov, σ_kr = π²E/λ².
trditev: UNI-ULFKKT-STROJGRAD/uklon#naloga2-vitkost
besedilo: »Konzola: $L_u = 1200\,\mathrm{mm}$, $i = 30/4 = 7{,}5\,\mathrm{mm}$, $\lambda = 1200/7{,}5 = 160 > 99{,}3$, zato Euler velja.« -/
theorem naloga2_vitkost {Lu i lam : ℝ} (hLu : Lu = β .konzola * 600) (hi : i = √(Iz (kolobar 0 30) / volume.real (kolobar 0 30))) (hl : lam = Lu / i) :
    Lu = 1200 ∧ i = 30 / 4 ∧ i = 7.5 ∧ lam = 160 ∧ mejna 200000 200 < 160 ∧ π ^ 2 * 200000 / lam ^ 2 ≤ 200 := by
  have a : i = 30 / 4 := hi.trans (pol_krog (by norm_num)); have b : Lu = 1200 := by rw [hLu, beta.1]; norm_num
  have c : lam = 160 := by rw [hl, a, b]; norm_num
  have m := (abs_lt.1 mejna_jeklo.1).2; exact ⟨b, a, by rw [a]; norm_num, c, by linarith, by rw [c]; exact (velja (by norm_num)).2 (by linarith)⟩
example := naloga2_vitkost rfl rfl rfl

/-- I iz ploskovnega integrala, sila z zaokroženim I in prava kritična sila konzole.
trditev: UNI-ULFKKT-STROJGRAD/uklon#naloga2-sila
besedilo: »$I = \pi \cdot 30^4/64\,\mathrm{mm^4} \approx 39\,761\,\mathrm{mm^4}$, $F_{kr} = \dfrac{\pi^2 \cdot 200\,000 \cdot 39\,761}{1200^2}\,\mathrm{N} \approx 54{,}5\,\mathrm{kN}$.« -/
theorem naloga2_sila {F : ℝ} (k : Krit .konzola 200000 (Iz (kolobar 0 30)) 600 F) : Iz (kolobar 0 30) = π * 30 ^ 4 / 64 ∧ |Iz (kolobar 0 30) - 39761| < 0.5 ∧
    |π ^ 2 * 200000 * 39761 / 1200 ^ 2 / 1000 - 54.5| < 0.05 ∧ |F / 1000 - 54.5| < 0.05 :=
  ⟨ikrog (by norm_num), kpi (k := 30 ^ 4 / 64) (by rw [ikrog (by norm_num)]; ring) (by norm_num), kpi2 (k := 200000 * 39761 / 1200 ^ 2 / 1000) (by ring) (by norm_num),
    kpi3 (k := 200000 * 30 ^ 4 / (256 * 600 ^ 2) / 1000) (by rw [okrK (by norm_num) k]; ring) (by norm_num)⟩
example := naloga2_sila (krit _ (okh (by norm_num)))

/-- Kritična napetost F/A je pod mejo proporcionalnosti 200 MPa.
trditev: UNI-ULFKKT-STROJGRAD/uklon#naloga2-odgovor
besedilo: »Odgovor: konzola ima $\beta = 2$; Euler zanjo velja ($\lambda = 160$), kritična sila je približno $54{,}5\,\mathrm{kN}$.« -/
theorem naloga2_odgovor {F : ℝ} (k : Krit .konzola 200000 (Iz (kolobar 0 30)) 600 F) : β .konzola = 2 ∧ F / volume.real (kolobar 0 30) ≤ 200 ∧
    β .konzola * 600 / √(Iz (kolobar 0 30) / volume.real (kolobar 0 30)) = 160 ∧ |F / 1000 - 54.5| < 0.05 := by
  have l := (naloga2_vitkost rfl rfl rfl).2.2.2.1; refine ⟨beta.1, ?_, l, (naloga2_sila k).2.2.2⟩
  refine (povzetek_vitkost ⟨(okh (E := 1) (L := 1) (by norm_num)).2.1, ?_, by norm_num⟩ k rfl rfl).1 (by rw [l]; norm_num)
  rw [akrog (by norm_num)]; have := pi_pos; positivity
example := naloga2_odgovor (krit _ (okh (by norm_num)))

/-! ## Drugače -/

/-- Obrazec s Pa, m⁴ in m da isto število (njutonov) kot z MPa, mm⁴ in mm.
trditev: UNI-ULFKKT-STROJGRAD/uklon#enote
besedilo: »**$F_{kr} = \pi^2 E I/L_u^2$**: z $E$ v MPa dobiš njutone.« -/
theorem enote (E I Lu : ℝ) : Fe (10 ^ 6 * E) (I / 1000 ^ 4) (Lu / 1000) = Fe E I Lu := by
  unfold Fe; by_cases h : Lu = 0
  · simp [h]
  · field_simp; ring

/-- Členkasta jeklena palica (E = 200 000 MPa); i = d/4 iz ploskovnih integralov.
trditev: UNI-ULFKKT-STROJGRAD/uklon#primer-s-stevilkami
besedilo: »Primer s številkami: jeklena palica $d = 20\,\mathrm{mm}$, $L = 2\,\mathrm{m}$, oba členka. $I \approx 7854\,\mathrm{mm^4}$, $L_u = 2000\,\mathrm{mm}$, $F_{kr} \approx 3876\,\mathrm{N}$, $\lambda = 2000/5 = 400$.« -/
theorem primer_s_stevilkami {F i : ℝ} (k : Krit .clenka 200000 (Iz (kolobar 0 20)) 2000 F) (hi : i = √(Iz (kolobar 0 20) / volume.real (kolobar 0 20))) :
    |Iz (kolobar 0 20) - 7854| < 0.5 ∧ β .clenka * 2000 = 2000 ∧ |F - 3876| < 0.5 ∧ i = 5 ∧ 2000 / i = 400 := by
  have a : i = 5 := by rw [hi]; exact (pol_krog (by norm_num)).trans (by norm_num)
  exact ⟨kpi (k := 20 ^ 4 / 64) (by rw [ikrog (by norm_num)]; ring) (by norm_num), by rw [beta.2.1, one_mul], kpi3 (okrC (by norm_num) k) (by norm_num), a, by rw [a]; norm_num⟩
example := primer_s_stevilkami (krit _ (okh (by norm_num))) rfl

/-- Oblika sin(nπx/L) je ravnovesna pri F_n = n²F_kr in ima ničle natanko v krajiščih n lokov (x = jL/n); s prečko na sredini je kritična sila 4F_kr, oblika n = 1 pa ima na sredini odmik.
trditev: UNI-ULFKKT-STROJGRAD/uklon#visje-oblike
besedilo: »**Višje oblike.** Rešitve $kL = n\pi$ iz Razlage z $n \ge 2$ dajo sile $F_n = n^2 F_{kr}$ in oblike z $n$ loki. Palica jih doseže le, če nižje oblike preprečimo: prečka na sredini prepove obliko $n = 1$, zato je nosilnost $F_2 = 4F_{kr}$.« -/
theorem visje_oblike {E I L F F' : ℝ} (h : 0 < E ∧ 0 < I ∧ 0 < L) (k : Krit .clenka E I L F) (k' : Krit .precka E I L F') :
    (∀ n : ℕ, 1 ≤ n → Lega .clenka (E * I) L (n ^ 2 * F) (fun x => sin (n * π / L * x)) (fun x => n * π / L * cos (n * π / L * x)) ∧
      ∀ x ∈ Icc 0 L, (sin (n * π / L * x) = 0 ↔ ∃ j : ℕ, j ≤ n ∧ x = j * L / n)) ∧ F' = 2 ^ 2 * F ∧ F' = 4 * F ∧ sin (π / L * (L / 2)) ≠ 0 := by
  obtain ⟨hE, hI, hL⟩ := id h; have hp := pi_pos; have e : F' = 4 * F := by rw [krP h k', krC h k]; field_simp; norm_num
  refine ⟨fun n hn => ⟨?_, fun x hx => ?_⟩, by rw [e]; norm_num, e, by rw [show π / L * (L / 2) = π / 2 by field_simp]; simp⟩
  · have := (izpeljava_eulerja (F := n ^ 2 * F) (k := n * π / L) h (by positivity) (by rw [krC h k]; field_simp)).2.1 (by rw [div_mul_cancel₀ _ hL.ne']; exact sin_nat_mul_pi n) 1
    simpa using this
  · have n0 : (0 : ℝ) < n := by positivity
    constructor
    · intro s
      rcases hx.1.eq_or_lt with z | z
      · exact ⟨0, by omega, by rw [← z]; simp⟩
      · obtain ⟨j, -, hj⟩ := (sin0 (by positivity)).1 s; have q : x = j * L / n := by field_simp at hj ⊢; linarith
        refine ⟨j, ?_, q⟩; have : (j : ℝ) * L ≤ n * L := by have := hx.2; rw [q, div_le_iff₀ n0] at this; linarith
        exact_mod_cast le_of_mul_le_mul_right this hL
    · rintro ⟨j, -, rfl⟩; rw [show (n : ℝ) * π / L * (j * L / n) = j * π by field_simp]; exact sin_nat_mul_pi j
example := visje_oblike (E := 1) (I := 1) (L := 1) (by norm_num) (krit _ (by norm_num)) (krit _ (by norm_num))

/-- Pod kritično silo je zapisani w edina rešitev s členkoma w(0) = w(L) = 0 (v je naklon razlike w − w₀ sin(πx/L)); amplituda je večja od w₀ in gre proti ∞.
trditev: UNI-ULFKKT-STROJGRAD/uklon#nepopolna-palica
besedilo: »Če ima začetno obliko $w_0 \sin(\pi x/L)$, ima rešitev enačbe $EI\,\bigl(w - w_0 \sin(\pi x/L)\bigr)'' = -Fw$ obliko $w = \dfrac{w_0}{1 - F/F_{kr}} \sin(\pi x/L)$. Odmik raste že pod kritično silo in pri $F \to F_{kr}$ narašča čez vse meje.« -/
theorem nepopolna_palica {E I L F Fk w₀ : ℝ} (h : 0 < E ∧ 0 < I ∧ 0 < L) (k : Krit .clenka E I L Fk) (hF : 0 < F) (hF' : F < Fk) (h0 : 0 < w₀) :
    (∀ w v : ℝ → ℝ, Upogibnica (E * I) L (fun x => -F * w x) (fun x => w x - w₀ * sin (π * x / L)) v → w 0 = 0 → w L = 0 → ∀ x ∈ Icc 0 L, w x = w₀ / (1 - F / Fk) * sin (π * x / L)) ∧
    (∃ v, Upogibnica (E * I) L (fun x => -F * (w₀ / (1 - F / Fk) * sin (π * x / L))) (fun x => w₀ / (1 - F / Fk) * sin (π * x / L) - w₀ * sin (π * x / L)) v) ∧
    w₀ < w₀ / (1 - F / Fk) ∧ Filter.Tendsto (fun F => w₀ / (1 - F / Fk)) (nhdsWithin Fk (Iio Fk)) Filter.atTop := by
  obtain ⟨hE, hI, hL⟩ := id h; have hp := pi_pos; have k0 := k.1.1; have hB : 0 < E * I := by positivity
  have q : 0 < 1 - F / Fk := by rw [sub_pos, div_lt_one k0]; exact hF'
  have q1 : 1 - F / Fk < 1 := by have : 0 < F / Fk := by positivity
                                 linarith
  have eF : Fk = (π / L) ^ 2 * (E * I) := by rw [krC h k]; ring
  obtain ⟨C, hC⟩ : ∃ C, C = w₀ / (1 - F / Fk) := ⟨_, rfl⟩; have hC' : (C - w₀) * Fk = F * C := by
    have : C * (1 - F / Fk) = w₀ := by rw [hC]; field_simp
    have t : F / Fk * Fk = F := by field_simp
    linear_combination C * t + Fk * this
  have arg : ∀ x, π * x / L = π / L * x := fun x => by ring
  have N := fun a : ℝ => fun x => odvW (π / L) 0 0 0 a x
  rw [← hC]; simp only [arg]
  refine ⟨fun w v u w0 wL => ?_, ⟨fun x => 0 - 0 * (π / L) * sin (π / L * x) + (C - w₀) * (π / L) * cos (π / L * x), ⟨fun x _ => ?_, fun x _ => ⟨_, (N (C - w₀) x).2, ?_⟩⟩⟩, ?_, ?_⟩
  · -- razlika do nastavka reši enačbo ravne palice pod silo F < F_kr
    have l : Lega .clenka (E * I) L F (fun x => w x - C * sin (π / L * x)) (fun x => v x - (0 - 0 * (π / L) * sin (π / L * x) + (C - w₀) * (π / L) * cos (π / L * x))) := by
      refine ⟨⟨fun x hx => (((u.naklon x hx).sub (N (C - w₀) x).1).congr_of_eventuallyEq (Filter.Eventually.of_forall fun y => ?_)), fun x hx => ?_⟩, by simp [w0], ?_⟩
      · simp only [Pi.sub_apply]; ring
      · obtain ⟨κ, a, b⟩ := u.ukrivljenost x hx; refine ⟨_, a.sub (N (C - w₀) x).2, ?_⟩; rw [mul_sub, b]
        linear_combination (sin (π / L * x)) * hC' - (C - w₀) * sin (π / L * x) * eF
      · dsimp only; rw [wL, div_mul_cancel₀ _ hL.ne', sin_pi]; ring
    intro x hx; have := (kriticna_sila .clenka h k).2.2 F hF hF' _ _ l x hx; linarith
  · refine (N (C - w₀) x).1.congr_of_eventuallyEq (Filter.Eventually.of_forall fun y => ?_)
    ring
  · linear_combination (-sin (π / L * x)) * hC' + (C - w₀) * sin (π / L * x) * eF
  · rw [hC, lt_div_iff₀ q]; nlinarith
  · have t : Filter.Tendsto (fun F => 1 - F / Fk) (nhdsWithin Fk (Iio Fk)) (nhdsWithin 0 (Ioi 0)) := by
      refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
      · have c : Continuous fun F => 1 - F / Fk := by fun_prop
        have := (c.tendsto Fk).mono_left (nhdsWithin_le_nhds (s := Iio Fk)); rwa [div_self k0.ne', sub_self] at this
      · filter_upwards [self_mem_nhdsWithin] with y hy
        rw [mem_Ioi, sub_pos, div_lt_one k0]; exact hy
    simpa [div_eq_mul_inv] using (tendsto_inv_nhdsGT_zero.comp t).const_mul_atTop h0
example := nepopolna_palica (E := 1) (I := 1) (L := 1) (F := 1) (w₀ := 1) (by norm_num) (krit _ (by norm_num)) one_pos (by rw [Fe, beta.2.1]; norm_num; nlinarith [pi_meji.1]) one_pos

/-- pomozno – Odvodi sinusa in kosinusa z linearnim argumentom -/
theorem dsin (a k : ℝ) : deriv (fun x => a * sin (k * x)) = (fun x => (a * k) * cos (k * x)) ∧ deriv (fun x => a * cos (k * x)) = fun x => (-(a * k)) * sin (k * x) := by
  constructor <;> funext x
  · have := (odvW k 0 0 0 a x).1.deriv; simpa using this
  · have := (odvW k 0 0 a 0 x).1.deriv; simpa using this

/-- Nihanje w = sin(πx/L)cos(2πft) izpolni gibalno enačbo μ·w_tt = −EI·w_xxxx − F·w_xx tlačene palice (μ masa na dolžino). -/
def Niha (B L μ F f : ℝ) : Prop := ∀ x t : ℝ, μ * deriv (deriv fun t => sin (π / L * x) * cos (2 * π * f * t)) t =
  -B * deriv (deriv (deriv (deriv fun x => cos (2 * π * f * t) * sin (π / L * x)))) x - F * deriv (deriv fun x => cos (2 * π * f * t) * sin (π / L * x)) x

/-- pomozno -/
theorem niha {B L μ F f : ℝ} (hL : 0 < L) : Niha B L μ F f ↔ μ * (2 * π * f) ^ 2 = B * (π / L) ^ 4 - F * (π / L) ^ 2 := by
  simp only [Niha, (dsin _ _).1, (dsin _ _).2]; constructor
  · intro q; have := q (L / 2) 0; rw [show π / L * (L / 2) = π / 2 by field_simp, sin_pi_div_two, mul_zero, cos_zero] at this; linear_combination -this
  · intro q x t; linear_combination -(sin (π / L * x) * cos (2 * π * f * t)) * q

/-- Prečno nihanje μ·w_tt = −EI·w_xxxx − F·w_xx (μ masa na dolžino, zakon gibanja je model): osnovna oblika sin(πx/L)cos(2πft) ga izpolni natanko pri tej frekvenci; f₀ je frekvenca pri F = 0.
trditev: UNI-ULFKKT-STROJGRAD/uklon#ton-palice
besedilo: »Povezava z zvokom: za členkasto palico pod tlačno silo $F$ velja za osnovno lastno frekvenco upogibnega nihanja $f^2 = f_0^2 (1 - F/F_{kr})$. Ko se sila približuje kritični, ton palice pada proti nič.« -/
theorem ton_palice {E I L F Fk μ f f₀ : ℝ} (h : 0 < E ∧ 0 < I ∧ 0 < L) (hμ : 0 < μ) (k : Krit .clenka E I L Fk)
    (h0 : Niha (E * I) L μ 0 f₀) : (Niha (E * I) L μ F f ↔ f ^ 2 = f₀ ^ 2 * (1 - F / Fk)) ∧ Filter.Tendsto (fun F => f₀ ^ 2 * (1 - F / Fk)) (nhds Fk) (nhds 0) := by
  obtain ⟨hE, hI, hL⟩ := id h; have hp := pi_pos; have k0 := k.1.1; have b := (niha hL).1 h0; have eF : Fk = (π / L) ^ 2 * (E * I) := by rw [krC h k]; ring
  constructor
  · rw [niha hL]; have c : f₀ ^ 2 * (1 - F / Fk) * (μ * (2 * π) ^ 2) = E * I * (π / L) ^ 4 - F * (π / L) ^ 2 := by
      have : f₀ ^ 2 * (μ * (2 * π) ^ 2) = (π / L) ^ 2 * Fk := by rw [eF]; linear_combination b
      have t : F / Fk * Fk = F := by field_simp
      linear_combination (1 - F / Fk) * this - (π / L) ^ 2 * t + (π / L) ^ 2 * eF
    rw [← c, show μ * (2 * π * f) ^ 2 = f ^ 2 * (μ * (2 * π) ^ 2) by ring]; exact mul_left_inj' (by positivity)
  · have c : Continuous fun F => f₀ ^ 2 * (1 - F / Fk) := by fun_prop
    have := c.tendsto Fk; rwa [div_self k0.ne', sub_self, mul_zero] at this
example := ton_palice (E := 1) (I := 1) (L := 1) (μ := 1) (F := 1) (f := 1) (f₀ := π / 2) (by norm_num) one_pos (krit _ (by norm_num)) ((niha one_pos).2 (by ring))

/-! ## Preveri se -/

/-- Napačna pot: J namesto I da 7,75 kN, dvakrat preveč; prava sila je 3,88 kN.
trditev: UNI-ULFKKT-STROJGRAD/uklon#vprasanje-polarni
besedilo: »Vstavil si polarni $J = \pi d^4/32$. Uklon je upogib, potreben je $I = \pi d^4/64$.« -/
theorem vprasanje_polarni {F : ℝ} (k : Krit .clenka 200000 (Iz (kolobar 0 20)) 2000 F) : Jp (kolobar 0 20) = π * 20 ^ 4 / 32 ∧ Iz (kolobar 0 20) = π * 20 ^ 4 / 64 ∧
    |Fe 200000 (Jp (kolobar 0 20)) 2000 / 1000 - 7.75| < 0.005 ∧ |F / 1000 - 3.88| < 0.005 := by
  refine ⟨jkrog (by norm_num), ikrog (by norm_num), kpi3 (k := 200000 * (20 ^ 4 / 32) / 2000 ^ 2 / 1000) (by rw [Fe, jkrog (by norm_num)]; ring) (by norm_num), ?_⟩
  exact kpi3 (k := 200000 * 20 ^ 4 / (64 * 2000 ^ 2) / 1000) (by rw [okrC (by norm_num) k]; ring) (by norm_num)
example := vprasanje_polarni (krit _ (okh (by norm_num)))

/-- Napačna pot: L_u = 2L da 0,97 kN, kar je kritična sila konzole, četrtina prave.
trditev: UNI-ULFKKT-STROJGRAD/uklon#vprasanje-konzola
besedilo: »Uporabil si $L_u = 2L$, ki velja za konzolo. Pri dveh členkih je $\beta = 1$.« -/
theorem vprasanje_konzola {F F' : ℝ} (k : Krit .clenka 200000 (Iz (kolobar 0 20)) 2000 F) (k' : Krit .konzola 200000 (Iz (kolobar 0 20)) 2000 F') :
    Fe 200000 (Iz (kolobar 0 20)) (2 * 2000) = F' ∧ |F' / 1000 - 0.97| < 0.005 ∧ F' = F / 4 ∧ β .konzola = 2 ∧ β .clenka = 1 :=
  ⟨by rw [krK (okh (by norm_num)) k', Fe], kpi3 (k := 200000 * 20 ^ 4 / (256 * 2000 ^ 2) / 1000) (by rw [okrK (by norm_num) k']; ring) (by norm_num),
    (napaka_dolzina (okh (by norm_num)) k' k).2.1, beta.1, beta.2.1⟩
example := vprasanje_konzola (krit _ (okh (by norm_num))) (krit _ (okh (by norm_num)))

/-- Integral, račun z zaokroženim I in prava kritična sila.
trditev: UNI-ULFKKT-STROJGRAD/uklon#vprasanje-sila
besedilo: »$I = \pi \cdot 20^4/64 \approx 7854\,\mathrm{mm^4}$, $F_{kr} = \pi^2 \cdot 200\,000 \cdot 7854/2000^2 \approx 3876\,\mathrm{N}$.« -/
theorem vprasanje_sila {F : ℝ} (k : Krit .clenka 200000 (Iz (kolobar 0 20)) 2000 F) : Iz (kolobar 0 20) = π * 20 ^ 4 / 64 ∧ |Iz (kolobar 0 20) - 7854| < 0.5 ∧
    |π ^ 2 * 200000 * 7854 / 2000 ^ 2 - 3876| < 0.5 ∧ |F - 3876| < 0.5 :=
  ⟨ikrog (by norm_num), (primer_s_stevilkami k rfl).1, kpi2 (k := 200000 * 7854 / 2000 ^ 2) (by ring) (by norm_num), (primer_s_stevilkami k rfl).2.2.1⟩
example := vprasanje_sila (krit _ (okh (by norm_num)))

/-- Premera d in 2d pri isti dolžini in isti podpori; ploščina se poveča le štirikrat.
trditev: UNI-ULFKKT-STROJGRAD/uklon#vprasanje-premer
besedilo: »$I = \pi d^4/64$, zato $2^4 = 16$.« -/
theorem vprasanje_premer {p : Podpora} {E d L F F' : ℝ} (h : 0 < E ∧ 0 < d ∧ 0 < L) (k : Krit p E (Iz (kolobar 0 d)) L F) (k' : Krit p E (Iz (kolobar 0 (2 * d))) L F') :
    Iz (kolobar 0 d) = π * d ^ 4 / 64 ∧ F' = 2 ^ 4 * F ∧ F' = 16 * F ∧ volume.real (kolobar 0 (2 * d)) = 4 * volume.real (kolobar 0 d) := by
  have d2 : 0 < 2 * d := by linarith [h.2.1]
  have e : F' = 16 * F := by rw [krE (okh h) k, krE (okh ⟨h.1, d2, h.2.2⟩) k', Fe, Fe, ikrog h.2.1.le, ikrog d2.le]; ring
  exact ⟨ikrog h.2.1.le, by rw [e]; norm_num, e, by rw [akrog d2.le, akrog h.2.1.le]; ring⟩
example := vprasanje_premer (E := 1) (d := 1) (L := 1) (by norm_num) (krit .clenka (okh (by norm_num))) (krit _ (okh (by norm_num)))

/-- Integral ∫ y² dA po polnem krogu; pri d > 0 je natanko polovica polarnega J = ∫ ρ² dA.
trditev: UNI-ULFKKT-STROJGRAD/uklon#vprasanje-moment
besedilo: »Za poln krog je $I = \pi d^4/64$ pravilen.« -/
theorem vprasanje_moment {d : ℝ} (h : 0 < d) : ∫ q in kolobar 0 d, (q 0) ^ 2 = π * d ^ 4 / 64 ∧ ∫ q in kolobar 0 d, (q 0) ^ 2 = (∫ q in kolobar 0 d, ‖q‖ ^ 2) / 2 := by
  have := jdvai h.le; rw [Jp, Iz] at this; exact ⟨ikrog h.le, by rw [this]; ring⟩
example := vprasanje_moment (d := 20) (by norm_num)

/-- Konzola L = 1000 mm; F' je napačni račun z L_u = 0,5·1000 mm.
trditev: UNI-ULFKKT-STROJGRAD/uklon#vprasanje-koraki
besedilo: »Konzola ima $\beta = 2$, torej $L_u = 2000\,\mathrm{mm}$. Z $0{,}5$ bi dobil $16$-krat preveliko silo, kar je zelo nevarno.« -/
theorem vprasanje_koraki {E I F F' : ℝ} (h : 0 < E ∧ 0 < I) (k : Krit .konzola E I 1000 F) (hF' : F' = Fe E I (0.5 * 1000)) : β .konzola = 2 ∧ β .konzola * 1000 = 2000 ∧ F' = 16 * F ∧ F < F' := by
  have e : F' = 16 * F := by rw [krK ⟨h.1, h.2, by norm_num⟩ k, hF', Fe]; ring
  have := k.1.1; exact ⟨beta.1, by rw [beta.1]; norm_num, e, by linarith⟩
example := vprasanje_koraki (E := 1) (I := 1) (by norm_num) (krit _ (by norm_num)) rfl
end Evklid.Lekcije.UNI_ULFKKT_STROJGRAD.Uklon
