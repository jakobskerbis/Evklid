/-
vir: content/lessons/UNI-ULFKKT-STROJGRAD/upogib-nosilcev.md
sha256: f7a627a25cbc3f7ac506fb2856cc2fba643e343ab4cd8fb58e470d7a80006260
Model: nosilec na osi x je dan s seznamom točkovnih sil `s` (lega, velikost navzgor; reakcije so sile) in zvezno obremenitvijo q(x) navzdol. Prečna sila `T s q x` je vsota
sil levo od prereza x (na mestu sile vrednost tik levo), moment `Mo s q x` je vsota njihovih momentov glede na prerez (pozitiven, če so spodnja vlakna v nategu), `Ravno` je
ravnovesje sil in momentov celega nosilca. Konzola ima prosti konec v x = 0 in vpetje v x = L. Presek je omejena merljiva množica S v ravnini (vodoravno, z), I(c) = ∫ (z − c)² dA.
Bernoullijeva hipoteza (ε = (z − c)/ρ), Hookov zakon in ravnovesje v prerezu so predpostavke (`Upogib`); Navierova enačba in lega nevtralne osi sta izpeljani. `Najv S m s`: s je
največja vrednost |m z / I| na preseku s težiščem na z = 0. Cev je kolobar s premeroma d, D. Enote: N, mm, N/mm² = MPa (kN m = 10⁶ N mm, N m = 10³ N mm); »≈« so meje na zapisana mesta.
Ni v Leanu: definiciji prečne sile in momenta (definiciji `T`, `Mo`), dogovor o predznaku, veljavnost Bernoullijeve hipoteze, upogibnica in največja povesa (dokazano v lekciji
UNI-UMFS-MEH2/upogibnica), uklon, stroškovni in snovni razlogi (keramika, dlesen, mišice), cevni mostovi, gredi, profili I iz preglednic, zgodba, besedila nalog, navodila za izpit.
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
set_option linter.unnecessarySeqFocus false

namespace Evklid.Lekcije.UNI_ULFKKT_STROJGRAD.UpogibNosilcev

open Real

/-! ## Orodje: liki v ravnini in njihovi momenti -/
/-- Pravokotnik [a, b] × [c, d] v ravnini (y, z). -/ def prav (a b c d : ℝ) : Set (ℝ × ℝ) := Set.Icc a b ×ˢ Set.Icc c d
/-- Moment lika ∫ yⁱ zʲ dA; i = j = 0 je ploščina. -/ noncomputable def mom (i j : ℕ) (S : Set (ℝ × ℝ)) : ℝ := ∫ p in S, p.1 ^ i * p.2 ^ j
/-- pomozno -/ theorem mom_ploscina (S : Set (ℝ × ℝ)) : mom 0 0 S = MeasureTheory.volume.real S := by
  simp [mom, MeasureTheory.Measure.real]
/-- pomozno -/ theorem mom_prav (i j : ℕ) {a b c d : ℝ} (h1 : a ≤ b) (h2 : c ≤ d) :
    mom i j (prav a b c d) = (b ^ (i + 1) - a ^ (i + 1)) / (i + 1) * ((d ^ (j + 1) - c ^ (j + 1)) / (j + 1)) := by
  rw [mom, prav, MeasureTheory.Measure.volume_eq_prod, MeasureTheory.setIntegral_prod_mul (fun x : ℝ => x ^ i) (fun y : ℝ => y ^ j),
    MeasureTheory.integral_Icc_eq_integral_Ioc, MeasureTheory.integral_Icc_eq_integral_Ioc, ← intervalIntegral.integral_of_le h1,
    ← intervalIntegral.integral_of_le h2, integral_pow, integral_pow]
/-- pomozno -/ theorem zv_int {S : Set (ℝ × ℝ)} (hS : Bornology.IsBounded S) {f : ℝ × ℝ → ℝ} (hf : Continuous f) :
    MeasureTheory.IntegrableOn f S := by
  obtain ⟨r, hr⟩ := hS.subset_closedBall 0
  exact (hf.continuousOn.integrableOn_compact (isCompact_closedBall 0 r)).mono_set hr
/-- pomozno -/ theorem prav_omejen (a b c d : ℝ) : Bornology.IsBounded (prav a b c d) := (Metric.isBounded_Icc a b).prod (Metric.isBounded_Icc c d)
/-- pomozno -/ theorem prav_merljiv (a b c d : ℝ) : MeasurableSet (prav a b c d) := measurableSet_Icc.prod measurableSet_Icc
/-- Pravokotnika, ki se stikata kvečjemu na robu, se prekrivata v množici mere 0.
pomozno -/
theorem prav_loceno {a b c d a' b' c' d' : ℝ} (h : b ≤ a' ∨ b' ≤ a ∨ d ≤ c' ∨ d' ≤ c) :
    MeasureTheory.AEDisjoint MeasureTheory.volume (prav a b c d) (prav a' b' c' d') := by
  rw [MeasureTheory.AEDisjoint, prav, prav, Set.prod_inter_prod, MeasureTheory.Measure.volume_eq_prod, MeasureTheory.Measure.prod_prod,
    Set.Icc_inter_Icc, Set.Icc_inter_Icc, Real.volume_Icc, Real.volume_Icc, mul_eq_zero, ENNReal.ofReal_eq_zero, ENNReal.ofReal_eq_zero]
  rcases h with h | h | h | h
  · left; linarith [min_le_left b b', le_max_right a a']
  · left; linarith [min_le_right b b', le_max_left a a']
  · right; linarith [min_le_left d d', le_max_right c c']
  · right; linarith [min_le_right d d', le_max_left c c']
/-- pomozno -/ theorem mom_unija (i j : ℕ) {S U : Set (ℝ × ℝ)} (h : MeasureTheory.AEDisjoint MeasureTheory.volume S U) (hU : MeasurableSet U)
    (bS : Bornology.IsBounded S) (bU : Bornology.IsBounded U) : mom i j (S ∪ U) = mom i j S + mom i j U :=
  MeasureTheory.setIntegral_union₀ h hU.nullMeasurableSet (zv_int bS (by fun_prop)) (zv_int bU (by fun_prop))
/-- Kolobar z notranjim polmerom r in zunanjim R (za r = 0 krog). -/ def kolobar (r R : ℝ) : Set (ℝ × ℝ) := {p | r ^ 2 ≤ p.1 ^ 2 + p.2 ^ 2 ∧ p.1 ^ 2 + p.2 ^ 2 ≤ R ^ 2}
/-- pomozno -/ theorem mom_polarno (i j : ℕ) {S : Set (ℝ × ℝ)} {Θ : Set ℝ} {r R : ℝ} (hS : MeasurableSet S) (hΘ : MeasurableSet Θ) (h0 : 0 ≤ r) (h1 : r ≤ R)
    (h : ∀ ρ > 0, ∀ θ ∈ Set.Ioo (-π) π, (ρ * cos θ, ρ * sin θ) ∈ S ↔ ρ ∈ Set.Icc r R ∧ θ ∈ Θ) :
    mom i j S = (R ^ (i + j + 2) - r ^ (i + j + 2)) / (i + j + 2) * ∫ θ in Set.Ioo (-π) π ∩ Θ, cos θ ^ i * sin θ ^ j := by
  have e1 : ∫ ρ in Set.Ioi 0 ∩ Set.Icc r R, ρ ^ (i + j + 1) = (R ^ (i + j + 2) - r ^ (i + j + 2)) / (i + j + 2) := by
    have : ∫ ρ in Set.Ioi 0 ∩ Set.Icc r R, ρ ^ (i + j + 1) = ∫ ρ in Set.Ioc r R, ρ ^ (i + j + 1) := by
      rcases h0.eq_or_lt with rfl | h0
      · congr 2; ext x; simp only [Set.mem_inter_iff, Set.mem_Ioi, Set.mem_Icc, Set.mem_Ioc]
        exact ⟨fun h => ⟨h.1, h.2.2⟩, fun h => ⟨h.1, h.1.le, h.2⟩⟩
      · rw [Set.inter_eq_right.2 (fun x (hx : x ∈ Set.Icc r R) => Set.mem_Ioi.2 (h0.trans_le hx.1)), MeasureTheory.integral_Icc_eq_integral_Ioc]
    rw [this, ← intervalIntegral.integral_of_le h1, integral_pow]
    push_cast; ring_nf
  rw [← e1, mom, ← MeasureTheory.integral_indicator hS, ← integral_comp_polarCoord_symm,
    ← MeasureTheory.setIntegral_prod_mul (fun ρ : ℝ => ρ ^ (i + j + 1)) (fun θ => cos θ ^ i * sin θ ^ j), ← Set.prod_inter_prod,
    ← MeasureTheory.setIntegral_indicator (measurableSet_Icc.prod hΘ)]
  refine MeasureTheory.setIntegral_congr_fun (measurableSet_Ioi.prod measurableSet_Ioo) fun p hp => ?_
  have := h p.1 hp.1 p.2 hp.2
  by_cases hq : p ∈ Set.Icc r R ×ˢ Θ
  · have h2 : polarCoord.symm p ∈ S := this.2 hq
    simp only [Set.indicator_of_mem h2, Set.indicator_of_mem hq]
    simp only [polarCoord_symm_apply, smul_eq_mul]; ring
  · have h2 : polarCoord.symm p ∉ S := fun k => hq (this.1 k)
    simp only [Set.indicator_of_notMem h2, Set.indicator_of_notMem hq, smul_zero]
/-- pomozno -/ theorem polarno_kv (ρ θ : ℝ) : (ρ * cos θ) ^ 2 + (ρ * sin θ) ^ 2 = ρ ^ 2 := by
  linear_combination ρ ^ 2 * sin_sq_add_cos_sq θ
/-- pomozno -/ theorem kolobar_merljiv (r R : ℝ) : MeasurableSet (kolobar r R) := by
  have h : Measurable fun p : ℝ × ℝ => p.1 ^ 2 + p.2 ^ 2 := by fun_prop
  exact h measurableSet_Icc
/-- pomozno -/ theorem kolobar_omejen (r R : ℝ) : Bornology.IsBounded (kolobar r R) := by
  refine (Metric.isBounded_closedBall (x := (0 : ℝ × ℝ)) (r := |R|)).subset fun p hp => ?_
  have h := hp.2
  rw [mem_closedBall_zero_iff, Prod.norm_def, max_le_iff, Real.norm_eq_abs, Real.norm_eq_abs]
  exact ⟨sq_le_sq.1 (by linarith [sq_nonneg p.2]), sq_le_sq.1 (by linarith [sq_nonneg p.1])⟩
/-- pomozno -/ theorem mom_kolobar (i j : ℕ) {r R : ℝ} (h0 : 0 ≤ r) (h1 : r ≤ R) :
    mom i j (kolobar r R) = (R ^ (i + j + 2) - r ^ (i + j + 2)) / (i + j + 2) * ∫ θ in -π..π, cos θ ^ i * sin θ ^ j := by
  rw [mom_polarno (Θ := Set.univ) i j (kolobar_merljiv r R) MeasurableSet.univ h0 h1, Set.inter_univ,
    ← MeasureTheory.integral_Ioc_eq_integral_Ioo, intervalIntegral.integral_of_le (by linarith [pi_pos])]
  intro ρ hρ θ _
  simp only [kolobar, Set.mem_ofPred_eq, polarno_kv, Set.mem_univ, and_true, Set.mem_Icc]
  rw [pow_le_pow_iff_left₀ h0 hρ.le two_ne_zero, pow_le_pow_iff_left₀ hρ.le (h0.trans h1) two_ne_zero]

/-! ## Notranje sile v nosilcu -/
/-- Prečna sila v prerezu x: vsota zunanjih sil levo od njega. -/ noncomputable def T (s : List (ℝ × ℝ)) (q : ℝ → ℝ) (x : ℝ) : ℝ := (s.map fun p => if p.1 < x then p.2 else 0).sum - ∫ t in 0..x, q t
/-- Upogibni moment v prerezu x: vsota momentov istih sil glede na prerez. -/ noncomputable def Mo (s : List (ℝ × ℝ)) (q : ℝ → ℝ) (x : ℝ) : ℝ :=
  (s.map fun p => if p.1 < x then p.2 * (x - p.1) else 0).sum - ∫ t in 0..x, q t * (x - t)
/-- Ravnovesje sil in momentov (okoli x = 0) celega nosilca dolžine L. -/
structure Ravno (s : List (ℝ × ℝ)) (q : ℝ → ℝ) (L : ℝ) : Prop where
  sile : (s.map fun p => p.2).sum = ∫ t in 0..L, q t
  momenti : (s.map fun p => p.2 * p.1).sum = ∫ t in 0..L, q t * t
/-- pomozno -/ theorem T_c (s : List (ℝ × ℝ)) (c x : ℝ) : T s (fun _ => c) x = (s.map fun p => if p.1 < x then p.2 else 0).sum - c * x := by
  simp [T, mul_comm]
/-- pomozno -/ theorem int_c (c x : ℝ) : ∫ t in 0..x, c * (x - t) = c * x ^ 2 / 2 := by
  rw [intervalIntegral.integral_const_mul, intervalIntegral.integral_sub (by simp) (by simp), integral_id]; simp; ring
/-- pomozno -/ theorem Mo_c (s : List (ℝ × ℝ)) (c x : ℝ) : Mo s (fun _ => c) x = (s.map fun p => if p.1 < x then p.2 * (x - p.1) else 0).sum - c * x ^ 2 / 2 := by
  rw [Mo, int_c]
/-- pomozno -/ theorem Ravno_c (s : List (ℝ × ℝ)) (c L : ℝ) : Ravno s (fun _ => c) L ↔ (s.map fun p => p.2).sum = c * L ∧ (s.map fun p => p.2 * p.1).sum = c * L ^ 2 / 2 := by
  have e1 : ∫ _t in (0 : ℝ)..L, c = c * L := by simp [mul_comm]
  have e2 : ∫ t in (0 : ℝ)..L, c * t = c * L ^ 2 / 2 := by rw [intervalIntegral.integral_const_mul, integral_id]; ring
  exact ⟨fun h => ⟨h.1.trans e1, h.2.trans e2⟩, fun h => ⟨h.1.trans e1.symm, h.2.trans e2.symm⟩⟩
/-- pomozno -/ theorem vsota_d (s : List (ℝ × ℝ)) {x : ℝ} (h : ∀ p ∈ s, p.1 ≠ x) :
    HasDerivAt (fun y => (s.map fun p => if p.1 < y then p.2 else 0).sum) 0 x ∧
    HasDerivAt (fun y => (s.map fun p => if p.1 < y then p.2 * (y - p.1) else 0).sum) (s.map fun p => if p.1 < x then p.2 else 0).sum x := by
  induction s with
  | nil => simp only [List.map_nil, List.sum_nil]; exact ⟨hasDerivAt_const x (0 : ℝ), hasDerivAt_const x (0 : ℝ)⟩
  | cons p s ih =>
    obtain ⟨h1, h2⟩ := ih fun r hr => h r (List.mem_cons_of_mem _ hr)
    have hp := h p List.mem_cons_self
    simp only [List.map_cons, List.sum_cons]
    rcases hp.lt_or_gt with hp | hp
    · have ev : ∀ᶠ y in nhds x, p.1 < y := lt_mem_nhds hp
      constructor
      · have a : HasDerivAt (fun y => if p.1 < y then p.2 else 0) 0 x :=
          (hasDerivAt_const x p.2).congr_of_eventuallyEq (ev.mono fun y hy => ite_eq_left hy)
        simpa using a.fun_add h1
      · have a : HasDerivAt (fun y => if p.1 < y then p.2 * (y - p.1) else 0) p.2 x :=
          (((hasDerivAt_id' x).sub_const p.1).const_mul p.2 |>.congr_deriv (by ring)).congr_of_eventuallyEq (ev.mono fun y hy => ite_eq_left hy)
        simpa [hp] using a.fun_add h2
    · have ev : ∀ᶠ y in nhds x, ¬ p.1 < y := (gt_mem_nhds hp).mono fun y hy => not_lt.2 (le_of_lt hy)
      constructor
      · have a : HasDerivAt (fun y => if p.1 < y then p.2 else 0) 0 x :=
          (hasDerivAt_const x (0 : ℝ)).congr_of_eventuallyEq (ev.mono fun y hy => ite_eq_right hy)
        simpa using a.fun_add h1
      · have a : HasDerivAt (fun y => if p.1 < y then p.2 * (y - p.1) else 0) 0 x :=
          (hasDerivAt_const x (0 : ℝ)).congr_of_eventuallyEq (ev.mono fun y hy => ite_eq_right hy)
        simpa [not_lt.2 (le_of_lt hp)] using a.fun_add h2
/-- pomozno -/ theorem moment_int {q : ℝ → ℝ} (hq : Continuous q) (a x : ℝ) : ∫ t in a..x, q t * (x - t) = x * (∫ t in a..x, q t) - ∫ t in a..x, q t * t := by
  rw [← intervalIntegral.integral_const_mul, ← intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
    (Continuous.intervalIntegrable (by fun_prop) _ _)]
  congr 1; funext t; ring
/-- pomozno -/ theorem zvezi (s : List (ℝ × ℝ)) {q : ℝ → ℝ} (hq : Continuous q) {x : ℝ} (h : ∀ p ∈ s, p.1 ≠ x) :
    HasDerivAt (T s q) (-q x) x ∧ HasDerivAt (Mo s q) (T s q x) x := by
  obtain ⟨h1, h2⟩ := vsota_d s h
  have i1 : HasDerivAt (fun y => ∫ t in 0..y, q t) (q x) x := hq.integral_hasStrictDerivAt 0 x |>.hasDerivAt
  have i2 : HasDerivAt (fun y => ∫ t in 0..y, q t * t) (q x * x) x := (hq.mul continuous_id).integral_hasStrictDerivAt 0 x |>.hasDerivAt
  constructor
  · exact (h1.sub i1).congr_deriv (by ring)
  · have : Mo s q = fun y => (s.map fun p => if p.1 < y then p.2 * (y - p.1) else 0).sum - (y * (∫ t in 0..y, q t) - ∫ t in 0..y, q t * t) := by
      funext y; rw [Mo, moment_int hq]
    rw [this]
    exact (h2.sub (((hasDerivAt_id' x).mul i1).sub i2)).congr_deriv (by rw [T]; ring)
/-- pomozno -/ theorem Mo_zv (s : List (ℝ × ℝ)) {q : ℝ → ℝ} (hq : Continuous q) : Continuous (Mo s q) := by
  have : Mo s q = fun y => (s.map fun p => p.2 * max (y - p.1) 0).sum - (y * (∫ t in 0..y, q t) - ∫ t in 0..y, q t * t) := by
    funext y; rw [Mo, moment_int hq]
    congr 2
    refine List.map_congr_left fun p _ => ?_
    split_ifs with h
    · rw [max_eq_left (by linarith)]
    · rw [max_eq_right (by linarith), mul_zero]
  rw [this]
  have i1 : Continuous fun y => ∫ t in 0..y, q t := intervalIntegral.continuous_primitive (fun a b => hq.intervalIntegrable a b) 0
  have i2 : Continuous fun y => ∫ t in 0..y, q t * t := intervalIntegral.continuous_primitive (fun a b => (hq.mul continuous_id).intervalIntegrable a b) 0
  exact (continuous_list_sum s fun p _ => by fun_prop).sub ((continuous_id.mul i1).sub i2)
/-- Konzola s silo F navzdol na prostem koncu x = 0. -/ def konz (F : ℝ) : List (ℝ × ℝ) := [(0, -F)]
/-- Nosilec na podporah v 0 in L s silo F na sredini in reakcijama A, B. -/ noncomputable def pros (L F A B : ℝ) : List (ℝ × ℝ) := [(0, A), (L / 2, -F), (L, B)]
/-- Brez zvezne obremenitve. -/ def q0 : ℝ → ℝ := fun _ => 0
/-- pomozno -/ theorem q0_e : q0 = fun _ => 0 := rfl
/-- pomozno -/ theorem konz_TM {F a : ℝ} (ha : 0 < a) : T (konz F) q0 a = -F ∧ Mo (konz F) q0 a = -(F * a) := by
  rw [q0_e, T_c, Mo_c]; simp [konz, ha]
/-- pomozno -/ theorem konz_0 (F : ℝ) : Mo (konz F) q0 0 = 0 := by rw [q0_e, Mo_c]; simp [konz]
/-- pomozno -/ theorem konz_max {F L : ℝ} (hF : 0 ≤ F) (hL : 0 < L) : IsGreatest ((fun a => |Mo (konz F) q0 a|) '' Set.Icc 0 L) (F * L) := by
  constructor
  · exact ⟨L, ⟨hL.le, le_rfl⟩, by simp only [(konz_TM hL).2, abs_neg]; exact abs_of_nonneg (by positivity)⟩
  · rintro _ ⟨a, ha, rfl⟩
    rcases ha.1.eq_or_lt with h | h
    · simp only [← h, konz_0, abs_zero]; positivity
    · simp only [(konz_TM h).2, abs_neg]; rw [abs_of_nonneg (by positivity)]; exact mul_le_mul_of_nonneg_left ha.2 hF
/-- pomozno -/ theorem pros_ravno {L F A B : ℝ} (hL : 0 < L) : Ravno (pros L F A B) q0 L ↔ A = F / 2 ∧ B = F / 2 := by
  rw [q0_e, Ravno_c]
  simp only [pros, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  constructor
  · rintro ⟨h1, h2⟩
    have : L * (B - F / 2) = 0 := by linarith
    have := (mul_eq_zero.1 this).resolve_left hL.ne'
    constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; constructor <;> ring
/-- pomozno -/ theorem pros_TM {L : ℝ} (F : ℝ) (hL : 0 < L) {x : ℝ} :
    (0 < x → x ≤ L / 2 → T (pros L F (F / 2) (F / 2)) q0 x = F / 2 ∧ Mo (pros L F (F / 2) (F / 2)) q0 x = F / 2 * x) ∧
    (L / 2 < x → x ≤ L → T (pros L F (F / 2) (F / 2)) q0 x = F / 2 - F ∧ Mo (pros L F (F / 2) (F / 2)) q0 x = F / 2 * (L - x)) ∧
    Mo (pros L F (F / 2) (F / 2)) q0 0 = 0 := by
  rw [q0_e, T_c, Mo_c, Mo_c]
  refine ⟨fun h1 h2 => ?_, fun h1 h2 => ?_, ?_⟩
  · have h3 : ¬ L < x := by linarith
    simp [pros, h1, not_lt.2 h2, h3]
  · have h3 : 0 < x := by linarith
    simp [pros, h1, not_lt.2 h2, h3]; constructor <;> ring
  · have h3 : ¬ L / 2 < 0 := by linarith
    simp [pros, not_lt.2 hL.le, h3]
/-- pomozno -/ theorem pros_max {L F : ℝ} (hF : 0 ≤ F) (hL : 0 < L) : IsGreatest (Mo (pros L F (F / 2) (F / 2)) q0 '' Set.Icc 0 L) (F * L / 4) := by
  have k := fun x => pros_TM F hL (x := x)
  constructor
  · exact ⟨L / 2, ⟨by linarith, by linarith⟩, by rw [((k _).1 (by linarith) le_rfl).2]; ring⟩
  · rintro _ ⟨x, hx, rfl⟩
    rcases hx.1.eq_or_lt with h | h
    · rw [← h, (k 0).2.2]; positivity
    · rcases le_or_gt x (L / 2) with h2 | h2
      · rw [((k x).1 h h2).2]; nlinarith
      · rw [((k x).2.1 h2 hx.2).2]; nlinarith

/-! ## Presek -/
/-- Presek: omejena merljiva množica s pozitivno ploščino. -/
structure Lik (S : Set (ℝ × ℝ)) : Prop where
  merljiv : MeasurableSet S
  omejen : Bornology.IsBounded S
  ploscina : 0 < mom 0 0 S
/-- Vztrajnostni moment glede na os z = c. -/ noncomputable def Iy (S : Set (ℝ × ℝ)) (c : ℝ) : ℝ := ∫ p in S, (p.2 - c) ^ 2
/-- Višina težišča. -/ noncomputable def zT (S : Set (ℝ × ℝ)) : ℝ := mom 0 1 S / mom 0 0 S
/-- Čisti upogib: vlakno na višini z se raztegne za ε = (z − c)/ρ (prerezi ostanejo ravni), σ = E ε (Hooke), osne sile ni, moment notranjih sil je m. -/
structure Upogib (S : Set (ℝ × ℝ)) (E ρ m c : ℝ) (ε σ : ℝ × ℝ → ℝ) : Prop where
  ravni : ∀ p, ε p = (p.2 - c) / ρ
  hooke : ∀ p, σ p = E * ε p
  osna : ∫ p in S, σ p = 0
  moment : ∫ p in S, σ p * (p.2 - c) = m
/-- Skrajna razdalja od osi z = 0. -/ def Skrajna (S : Set (ℝ × ℝ)) (e : ℝ) : Prop := IsGreatest ((fun p : ℝ × ℝ => |p.2|) '' S) e
/-- Največja upogibna napetost |m z / I|. -/ def Najv (S : Set (ℝ × ℝ)) (m s : ℝ) : Prop := IsGreatest ((fun p : ℝ × ℝ => |m * p.2 / Iy S 0|) '' S) s
/-- pomozno -/ theorem Iy_mom {S : Set (ℝ × ℝ)} (h : Bornology.IsBounded S) (c : ℝ) : Iy S c = mom 0 2 S - 2 * c * mom 0 1 S + c ^ 2 * mom 0 0 S := by
  simp only [Iy, mom, ← MeasureTheory.integral_const_mul]
  rw [← MeasureTheory.integral_sub (zv_int h (by fun_prop)) (zv_int h (by fun_prop)),
    ← MeasureTheory.integral_add (zv_int h (by fun_prop)) (zv_int h (by fun_prop))]
  congr 1; funext p; ring
/-- pomozno -/ theorem Iy_poz {S : Set (ℝ × ℝ)} (h : Lik S) (c : ℝ) : 0 < Iy S c := by
  have h0 : 0 ≤ Iy S c := MeasureTheory.integral_nonneg fun p => sq_nonneg _
  refine h0.lt_of_ne fun e => ?_
  have h1 := (MeasureTheory.setIntegral_eq_zero_iff_of_nonneg_ae (Filter.Eventually.of_forall fun p => sq_nonneg _)
    (zv_int h.omejen (by fun_prop))).1 e.symm
  have h2 : MeasureTheory.volume (Set.univ ×ˢ {c} : Set (ℝ × ℝ)) = 0 := by
    rw [MeasureTheory.Measure.volume_eq_prod, MeasureTheory.Measure.prod_prod]; simp
  have h3 : MeasureTheory.volume S = 0 := by
    have h4 : ∀ᵐ p : ℝ × ℝ, p ∈ S → p ∈ (Set.univ ×ˢ {c} : Set (ℝ × ℝ)) := by
      filter_upwards [(MeasureTheory.ae_restrict_iff' h.merljiv).1 h1] with p hp hs
      have := pow_eq_zero_iff two_ne_zero |>.1 (hp hs)
      exact ⟨trivial, by simpa using sub_eq_zero.1 this⟩
    exact MeasureTheory.measure_mono_null_ae h4 h2
  have := h.ploscina
  rw [mom_ploscina, MeasureTheory.Measure.real, h3] at this
  simp at this
/-- pomozno -/ theorem navier {S : Set (ℝ × ℝ)} (h : Lik S) {E ρ m c : ℝ} {ε σ : ℝ × ℝ → ℝ} (hE : 0 < E) (hρ : ρ ≠ 0) (u : Upogib S E ρ m c ε σ) :
    ∫ p in S, σ p = E / ρ * ∫ p in S, (p.2 - c) ∧ ∫ p in S, (p.2 - c) = 0 ∧ c = zT S ∧ ∫ p in S, σ p * (p.2 - c) = E / ρ * ∫ p in S, (p.2 - c) ^ 2 ∧
      m = E * Iy S c / ρ ∧ E / ρ = m / Iy S c ∧ ∀ p, σ p = m * (p.2 - c) / Iy S c := by
  have hs : ∀ p, σ p = E / ρ * (p.2 - c) := fun p => by rw [u.hooke, u.ravni]; ring
  have k : E / ρ ≠ 0 := div_ne_zero hE.ne' hρ
  have a : ∫ p in S, σ p = E / ρ * ∫ p in S, (p.2 - c) := by simp only [hs, MeasureTheory.integral_const_mul]
  have b : ∫ p in S, (p.2 - c) = 0 := (mul_eq_zero.1 (a.symm.trans u.osna)).resolve_left k
  have d : ∫ p in S, (p.2 - c) = mom 0 1 S - c * mom 0 0 S := by
    simp only [mom, ← MeasureTheory.integral_const_mul]
    rw [← MeasureTheory.integral_sub (zv_int h.omejen (by fun_prop)) (zv_int h.omejen (by fun_prop))]
    congr 1; funext p; ring
  have f : ∫ p in S, σ p * (p.2 - c) = E / ρ * ∫ p in S, (p.2 - c) ^ 2 := by
    simp only [hs, ← MeasureTheory.integral_const_mul]; congr 1; funext p; ring
  have hI := Iy_poz h c
  have g : m = E / ρ * Iy S c := u.moment.symm.trans f
  refine ⟨a, b, ?_, f, by rw [g]; ring, by rw [g]; field_simp, fun p => by rw [hs, g]; field_simp⟩
  rw [zT, eq_div_iff h.ploscina.ne']; linarith
/-- Pravokotnik b × h in cev (kolobar) s premeroma d ≤ D, težišče v izhodišču. -/ noncomputable def Pr (b h : ℝ) : Set (ℝ × ℝ) := prav (-(b / 2)) (b / 2) (-(h / 2)) (h / 2)
@[inherit_doc Pr] noncomputable def Cev (d D : ℝ) : Set (ℝ × ℝ) := kolobar (d / 2) (D / 2)
/-- Odpornostni moment I/e, e je skrajna razdalja. -/ noncomputable def W (S : Set (ℝ × ℝ)) (e : ℝ) : ℝ := Iy S 0 / e
/-- pomozno -/ theorem pr {b h : ℝ} (hb : 0 < b) (hh : 0 < h) : Lik (Pr b h) ∧ mom 0 0 (Pr b h) = b * h ∧ zT (Pr b h) = 0 ∧ Iy (Pr b h) 0 = b * h ^ 3 / 12 ∧
    Skrajna (Pr b h) (h / 2) ∧ W (Pr b h) (h / 2) = b * h ^ 2 / 6 := by
  have e : ∀ i j : ℕ, mom i j (Pr b h) = _ := fun i j => mom_prav i j (by linarith) (by linarith)
  have h0 : mom 0 0 (Pr b h) = b * h := by rw [e]; norm_num
  have hI : Iy (Pr b h) 0 = b * h ^ 3 / 12 := by rw [Pr, Iy_mom (prav_omejen _ _ _ _), ← Pr]; simp only [e]; norm_num; ring
  refine ⟨⟨prav_merljiv _ _ _ _, prav_omejen _ _ _ _, by rw [h0]; positivity⟩, h0, by rw [zT, e 0 1]; norm_num, hI, ⟨?_, ?_⟩, ?_⟩
  · exact ⟨(0, h / 2), ⟨⟨by simp; linarith, by simp; linarith⟩, ⟨by simp; linarith, by simp⟩⟩, abs_of_pos (by linarith)⟩
  · rintro _ ⟨p, hp, rfl⟩; exact abs_le.2 hp.2
  · rw [W, hI]; field_simp; ring
/-- pomozno -/ theorem prL {b h : ℝ} (hb : 0 < b) (hh : 0 < h) : Lik (Pr b h) := (pr hb hh).1
/-- pomozno -/ theorem prZ {b h : ℝ} (hb : 0 < b) (hh : 0 < h) : zT (Pr b h) = 0 := (pr hb hh).2.2.1
/-- pomozno -/ theorem prS {b h : ℝ} (hb : 0 < b) (hh : 0 < h) : Skrajna (Pr b h) (h / 2) := (pr hb hh).2.2.2.2.1
/-- pomozno -/ theorem cev {d D : ℝ} (hd : 0 ≤ d) (hD : d < D) : Lik (Cev d D) ∧ mom 0 0 (Cev d D) = π / 4 * (D ^ 2 - d ^ 2) ∧ zT (Cev d D) = 0 ∧
    Iy (Cev d D) 0 = π * (D ^ 4 - d ^ 4) / 64 ∧ Skrajna (Cev d D) (D / 2) ∧ W (Cev d D) (D / 2) = π * (D ^ 4 - d ^ 4) / (32 * D) := by
  have hp := pi_pos
  have e := fun i j => mom_kolobar i j (r := d / 2) (R := D / 2) (by linarith) (by linarith)
  have h0 : mom 0 0 (Cev d D) = π / 4 * (D ^ 2 - d ^ 2) := by rw [Cev, e]; simp; ring
  have h1 : mom 0 1 (Cev d D) = 0 := by rw [Cev, e]; simp
  have h2 : mom 0 2 (Cev d D) = π * (D ^ 4 - d ^ 4) / 64 := by rw [Cev, e]; simp [integral_sin_sq]; ring
  have hI : Iy (Cev d D) 0 = π * (D ^ 4 - d ^ 4) / 64 := by rw [Cev, Iy_mom (kolobar_omejen _ _), ← Cev, h2]; ring
  have hq : 0 < D ^ 2 - d ^ 2 := by nlinarith
  refine ⟨⟨kolobar_merljiv _ _, kolobar_omejen _ _, by rw [h0]; positivity⟩, h0, by rw [zT, h1, zero_div], hI, ⟨?_, ?_⟩, ?_⟩
  · refine ⟨(0, D / 2), ⟨?_, ?_⟩, abs_of_pos (by linarith)⟩ <;> simp only [] <;> nlinarith
  · rintro _ ⟨p, hp, rfl⟩
    exact abs_le_of_sq_le_sq (by linarith [hp.2, sq_nonneg p.1]) (by linarith)
  · have : D ≠ 0 := by linarith
    rw [W, hI]; field_simp; ring
/-- pomozno -/ theorem najv {S : Set (ℝ × ℝ)} (h : Lik S) {e m s : ℝ} (hm : 0 ≤ m) (he : Skrajna S e) : Najv S m s ↔ s = m / W S e := by
  have hI := Iy_poz h 0
  have r : ∀ p : ℝ × ℝ, |m * p.2 / Iy S 0| = m * |p.2| / Iy S 0 := fun p => by rw [abs_div, abs_mul, abs_of_nonneg hm, abs_of_pos hI]
  have w : m / W S e = m * e / Iy S 0 := by rw [W]; field_simp
  have k : Najv S m (m / W S e) := by
    obtain ⟨⟨p, hp, hq⟩, h2⟩ := he
    refine ⟨⟨p, hp, ?_⟩, ?_⟩
    · simp only [] at hq ⊢; rw [r, hq, w]
    · rintro _ ⟨q, hq, rfl⟩
      simp only []; rw [r, w]
      have := h2 ⟨q, hq, rfl⟩
      simp only [] at this
      gcongr
  exact ⟨fun h => h.unique k, fun h => h ▸ k⟩
/-- pomozno -/ theorem pr_n {b h m s : ℝ} (hb : 0 < b) (hh : 0 < h) (hm : 0 ≤ m) : Najv (Pr b h) m s ↔ s = m / (b * h ^ 2 / 6) := by
  rw [najv (pr hb hh).1 hm (pr hb hh).2.2.2.2.1, (pr hb hh).2.2.2.2.2]
/-- pomozno -/ theorem cev_n {d D m s : ℝ} (hd : 0 ≤ d) (hD : d < D) (hm : 0 ≤ m) : Najv (Cev d D) m s ↔ s = m / (π * (D ^ 4 - d ^ 4) / (32 * D)) := by
  rw [najv (cev hd hD).1 hm (cev hd hD).2.2.2.2.1, (cev hd hD).2.2.2.2.2]
/-- pomozno -/ theorem pr_ex {b h : ℝ} (hb : 0 < b) (hh : 0 < h) : Upogib (Pr b h) 1 1 (Iy (Pr b h) 0) 0 (fun p => p.2) (fun p => p.2) := by
  refine ⟨fun p => by simp, fun p => by simp, ?_, ?_⟩
  · have := (pr hb hh).2.2.1
    rw [zT, div_eq_zero_iff, or_iff_left (pr hb hh).1.ploscina.ne', mom] at this
    simpa using this
  · rw [Iy]; congr 1; funext p; ring
/-- pomozno -/ theorem prI {b h : ℝ} (hb : 0 < b) (hh : 0 < h) : 0 ≤ Iy (Pr b h) 0 := (Iy_poz (pr hb hh).1 0).le
/-- pomozno -/ theorem pi_meji : 3.141592 < π ∧ π < 3.141593 := ⟨pi_gt_d6, pi_lt_d6⟩
/-- pomozno -/ theorem kolicnik {a b c e : ℝ} (hb : 0 < b) (h1 : (c - e) * b < a) (h2 : a < (c + e) * b) : |a / b - c| < e := by
  rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ hb, div_lt_iff₀ hb]; constructor <;> linarith

/-! ## Razlaga -/
/-- Ravnilo 30 × 2: F/A je le 0,08 MPa, največja upogibna napetost pri M = 750 N mm je 37,5 MPa, razmerje je 450.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#ravnilo-razmerje
besedilo: »Pravilni račun spodaj da $37{,}5\,\mathrm{MPa}$, kar je $450$-krat več.« -/
theorem ravnilo_razmerje : mom 0 0 (Pr 30 2) = 60 ∧ |5 / mom 0 0 (Pr 30 2) - 0.08| < 0.005 ∧ (∀ s, Najv (Pr 30 2) (5 * 150) s ↔ s = 37.5) ∧
    37.5 = 450 * (5 / mom 0 0 (Pr 30 2)) := by
  have h : mom 0 0 (Pr 30 2) = 60 := by rw [(pr (by norm_num) (by norm_num)).2.1]; norm_num
  rw [h]
  exact ⟨rfl, by norm_num [abs_lt], fun s => by rw [pr_n (by norm_num) (by norm_num) (by norm_num)]; norm_num, by norm_num⟩
/-- pomozno -/ theorem desni (s : List (ℝ × ℝ)) (x : ℝ) : (s.map fun p => if p.1 < x then p.2 else 0).sum + (s.map fun p => if p.1 < x then 0 else p.2).sum = (s.map fun p => p.2).sum ∧
    (s.map fun p => if p.1 < x then p.2 * (x - p.1) else 0).sum + (s.map fun p => if p.1 < x then 0 else p.2 * (x - p.1)).sum =
      x * (s.map fun p => p.2).sum - (s.map fun p => p.2 * p.1).sum := by
  induction s with
  | nil => simp
  | cons p s ih =>
    simp only [List.map_cons, List.sum_cons]
    constructor
    · split_ifs <;> linarith [ih.1]
    · split_ifs <;> linarith [ih.2]
/-- V ravnovesju je sila na desnem delu nasprotno enaka T, moment sil z desnega dela pa nasprotno enak M.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#levi-desni
besedilo: »Notranji sili na desnem delu sta po zakonu akcije in reakcije enako veliki in nasprotno usmerjeni, zato je vseeno, kateri del gledamo.« -/
theorem levi_desni {s : List (ℝ × ℝ)} {q : ℝ → ℝ} (hq : Continuous q) {L : ℝ} (h : Ravno s q L) (x : ℝ) :
    (s.map fun p => if p.1 < x then 0 else p.2).sum - ∫ t in x..L, q t = -T s q x ∧
    (s.map fun p => if p.1 < x then 0 else p.2 * (x - p.1)).sum - ∫ t in x..L, q t * (x - t) = -Mo s q x := by
  obtain ⟨d1, d2⟩ := desni s x
  have i1 : (∫ t in 0..x, q t) + ∫ t in x..L, q t = ∫ t in 0..L, q t :=
    intervalIntegral.integral_add_adjacent_intervals (hq.intervalIntegrable _ _) (hq.intervalIntegrable _ _)
  have i2 : (∫ t in 0..x, q t * (x - t)) + ∫ t in x..L, q t * (x - t) = x * (∫ t in 0..L, q t) - ∫ t in 0..L, q t * t := by
    rw [intervalIntegral.integral_add_adjacent_intervals (Continuous.intervalIntegrable (by fun_prop) _ _) (Continuous.intervalIntegrable (by fun_prop) _ _),
      ← intervalIntegral.integral_const_mul, ← intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
      (Continuous.intervalIntegrable (by fun_prop) _ _)]
    congr 1; funext t; ring
  rw [h.sile] at d1
  rw [h.sile, h.momenti] at d2
  rw [T, Mo]; constructor <;> linarith
example := levi_desni (s := (pros 2 6 (6 / 2) (6 / 2))) (q := q0) continuous_const ((pros_ravno (by norm_num)).2 ⟨rfl, rfl⟩) 1
/-- Ravnilo kot konzola: T je povsod F (po velikosti), M = F a (zgornja vlakna v nategu, M < 0), največji ob vpetju.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#konzola
besedilo: »Če je $a$ razdalja od prostega konca do prereza, je $T = F$ povsod in $M = F \cdot a$ (po velikosti; zgornja vlakna so v nategu, zato je po dogovoru $M < 0$). Moment je nič pod prstom in največji ob vpetju, $M_\mathrm{max} = F L = 5\,\mathrm{N} \cdot 150\,\mathrm{mm} = 750\,\mathrm{N\,mm}$.« -/
theorem konzola {F a : ℝ} (hF : 0 < F) (ha : 0 < a) : |T (konz F) q0 a| = F ∧ |Mo (konz F) q0 a| = F * a ∧ Mo (konz F) q0 a < 0 ∧ Mo (konz F) q0 0 = 0 ∧
    IsGreatest ((fun x => |Mo (konz F) q0 x|) '' Set.Icc 0 a) (F * a) ∧ (5 * 150 : ℝ) = 750 := by
  rw [(konz_TM ha).1, (konz_TM ha).2, abs_neg, abs_neg, abs_of_pos hF, abs_of_pos (mul_pos hF ha)]
  exact ⟨rfl, rfl, by linarith [mul_pos hF ha], konz_0 F, konz_max hF.le ha, by norm_num⟩
example := konzola (F := 5) (a := 150) (by norm_num) (by norm_num)
/-- Roka: komolec je na polovici poti med ramo in torbo; največji moment je v rami in dvakrat večji kot v komolcu.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#roka
besedilo: »Tam je ročica do torbe najdaljša, $M = F \cdot a$ pa raste z oddaljenostjo od bremena. Ročica do rame je dvakrat daljša kot do komolca, zato je moment v rami dvakrat večji.« -/
theorem roka {F L : ℝ} (hF : 0 < F) (hL : 0 < L) : IsGreatest ((fun x => |Mo (konz F) q0 x|) '' Set.Icc 0 L) |Mo (konz F) q0 L| ∧
    |Mo (konz F) q0 L| = 2 * |Mo (konz F) q0 (L / 2)| ∧ ∀ a b, 0 < a → a < b → |Mo (konz F) q0 a| < |Mo (konz F) q0 b| := by
  have k : ∀ a, 0 < a → |Mo (konz F) q0 a| = F * a := fun a ha => (konzola hF ha).2.1
  rw [k L hL, k _ (by linarith)]
  refine ⟨konz_max hF.le hL, by ring, fun a b ha hb => ?_⟩
  rw [k a ha, k b (ha.trans hb)]; exact mul_lt_mul_of_pos_left hb hF
example := (roka (F := 20) (L := 1) (by norm_num) (by norm_num)).2.2 1 2 (by norm_num) (by norm_num)
/-- Prostoležeči nosilec s silo na sredini: reakciji iz ravnovesja, prečna sila levo in desno.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#prostolezeci
besedilo: »**3. Prostoležeči nosilec.** Nosilec na dveh podporah z razponom $L$, s silo $F$ na sredini, ima v vsaki podpori reakcijo $F/2$. Levo od sile je na levem delu le reakcija, $T = +F/2$. Desno od sile se ji pridruži še $F$ navzdol, zato $T = F/2 - F = -F/2$.« -/
theorem prostolezeci {L F A B : ℝ} (hL : 0 < L) (h : Ravno (pros L F A B) q0 L) : (A = F / 2 ∧ B = F / 2) ∧
    (∀ x, 0 < x → x < L / 2 → T (pros L F A B) q0 x = F / 2) ∧ ∀ x, L / 2 < x → x < L → T (pros L F A B) q0 x = F / 2 - F ∧ F / 2 - F = -F / 2 := by
  obtain ⟨rfl, rfl⟩ := (pros_ravno hL).1 h
  exact ⟨⟨rfl, rfl⟩, fun x h1 h2 => ((pros_TM F hL).1 h1 h2.le).1, fun x h1 h2 => ⟨((pros_TM F hL).2.1 h1 h2.le).1, by ring⟩⟩
example := (prostolezeci (L := 2) (F := 6) (by norm_num) ((pros_ravno (by norm_num)).2 ⟨rfl, rfl⟩)).2.1 (1 / 2) (by norm_num) (by norm_num)
example := (prostolezeci (L := 2) (F := 6) (by norm_num) ((pros_ravno (by norm_num)).2 ⟨rfl, rfl⟩)).2.2 (3 / 2) (by norm_num) (by norm_num)
/-- Preglednica, tik levo od sile: M raste linearno do FL/4.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#tabela-levo
besedilo: »| tik levo od sile | $+F/2$ | raste linearno do $FL/4$ |« -/
theorem tabela_levo {L F : ℝ} (hL : 0 < L) : (∀ x, 0 < x → x ≤ L / 2 → T (pros L F (F / 2) (F / 2)) q0 x = F / 2 ∧ Mo (pros L F (F / 2) (F / 2)) q0 x = F / 2 * x) ∧
    Mo (pros L F (F / 2) (F / 2)) q0 (L / 2) = F * L / 4 :=
  ⟨fun x h1 h2 => (pros_TM F hL).1 h1 h2, by rw [((pros_TM F hL).1 (by linarith) le_rfl).2]; ring⟩
example := (tabela_levo (L := 2) (F := 6) (by norm_num)).1 1 (by norm_num) (by norm_num)
/-- Preglednica, desno od sile: prečna sila −F/2, M od FL/4 pada proti 0 pri desni podpori.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#tabela-desno
besedilo: »| tik desno od sile | $-F/2$ | $FL/4$, nato pada |« -/
theorem tabela_desno {L F : ℝ} (hL : 0 < L) (hF : 0 < F) : (∀ x, L / 2 < x → x ≤ L → T (pros L F (F / 2) (F / 2)) q0 x = -F / 2) ∧
    (∀ x y, L / 2 ≤ x → x < y → y ≤ L → Mo (pros L F (F / 2) (F / 2)) q0 y < Mo (pros L F (F / 2) (F / 2)) q0 x) ∧
    Mo (pros L F (F / 2) (F / 2)) q0 (L / 2) = F * L / 4 ∧ Mo (pros L F (F / 2) (F / 2)) q0 L = 0 := by
  have k := fun x => (pros_TM F hL (x := x)).2.1
  refine ⟨fun x h1 h2 => by rw [(k x h1 h2).1]; ring, fun x y h1 h2 h3 => ?_, (tabela_levo hL).2, by rw [(k L (by linarith) le_rfl).2]; ring⟩
  rw [(k y (by linarith) h3).2]
  rcases h1.eq_or_lt with h | h
  · rw [← h, (tabela_levo hL).2]; nlinarith
  · rw [(k x h (by linarith)).2]; nlinarith
example := (tabela_desno (L := 2) (F := 6) (by norm_num) (by norm_num)).1 2 (by norm_num) (by norm_num)
example := (tabela_desno (L := 2) (F := 6) (by norm_num) (by norm_num)).2.1 1 2 (by norm_num) (by norm_num) (by norm_num)
/-- Diferencialni zvezi v točki x brez točkovne sile, pri zvezni obremenitvi q.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#zvezi-tm
besedilo: »$$\frac{\mathrm{d}T}{\mathrm{d}x} = -q, \qquad \frac{\mathrm{d}M}{\mathrm{d}x} = T.$$« -/
theorem zvezi_tm (s : List (ℝ × ℝ)) {q : ℝ → ℝ} (hq : Continuous q) {x : ℝ} (h : ∀ p ∈ s, p.1 ≠ x) :
    HasDerivAt (T s q) (-q x) x ∧ HasDerivAt (Mo s q) (T s q x) x := zvezi s hq h
/-- pomozno -/ theorem konz_ne (F : ℝ) {x : ℝ} (hx : 0 < x) : ∀ p ∈ konz F, p.1 ≠ x := by simp [konz, hx.ne]
example := zvezi_tm (konz 5) (q := fun t => t) continuous_id (x := 1) (konz_ne 5 one_pos)
/-- Element dolžine d brez točkovnih sil: natančni ravnovesji sil in momentov, od tod odvoda.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#element
besedilo: »Ravnovesje navpičnih sil da $T - q\,\mathrm{d}x - (T + \mathrm{d}T) = 0$, torej $\mathrm{d}T = -q\,\mathrm{d}x$. Ravnovesje momentov okoli desnega roba da $M + T\,\mathrm{d}x - q\,\mathrm{d}x \cdot \mathrm{d}x/2 - (M + \mathrm{d}M) = 0$; člen drugega reda zanemarimo in dobimo $\mathrm{d}M = T\,\mathrm{d}x$« -/
theorem element (s : List (ℝ × ℝ)) {q : ℝ → ℝ} (hq : Continuous q) {x d : ℝ} (hd : 0 < d) (h : ∀ p ∈ s, p.1 < x ∨ x + d < p.1) :
    T s q x - (∫ t in x..x + d, q t) - T s q (x + d) = 0 ∧ Mo s q x + T s q x * d - (∫ t in x..x + d, q t * (x + d - t)) - Mo s q (x + d) = 0 ∧
    HasDerivAt (T s q) (-q x) x ∧ HasDerivAt (Mo s q) (T s q x) x := by
  have a : (s.map fun p => if p.1 < x + d then p.2 else 0) = s.map fun p => if p.1 < x then p.2 else 0 :=
    List.map_congr_left fun p hp => by
      rcases h p hp with k | k
      · simp [k, show p.1 < x + d by linarith]
      · simp [show ¬ p.1 < x by linarith, show ¬ p.1 < x + d by linarith]
  have b : (s.map fun p => if p.1 < x + d then p.2 * (x + d - p.1) else 0).sum =
      (s.map fun p => if p.1 < x then p.2 * (x - p.1) else 0).sum + (s.map fun p => if p.1 < x then p.2 else 0).sum * d := by
    clear a
    induction s with
    | nil => simp
    | cons p s ih =>
      have i := ih fun r hr => h r (List.mem_cons_of_mem _ hr)
      simp only [List.map_cons, List.sum_cons]
      rw [i]
      rcases h p List.mem_cons_self with k | k
      · simp only [k, show p.1 < x + d by linarith, ite_true]; ring
      · simp only [show ¬ p.1 < x by linarith, show ¬ p.1 < x + d by linarith, ite_false]; ring
  have c := fun u v => hq.intervalIntegrable (μ := MeasureTheory.volume) u v
  have c' := fun u v => (hq.mul continuous_id).intervalIntegrable (μ := MeasureTheory.volume) u v
  have i1 := intervalIntegral.integral_add_adjacent_intervals (c 0 x) (c x (x + d))
  have i2 := intervalIntegral.integral_add_adjacent_intervals (c' 0 x) (c' x (x + d))
  simp only [Pi.mul_apply, id] at i2
  refine ⟨by rw [T, T, a, ← i1]; ring, ?_, zvezi s hq fun p hp => ?_⟩
  · rw [T, Mo, Mo, b, moment_int hq, moment_int hq, moment_int hq, ← i1, ← i2]; ring
  · rcases h p hp with k | k <;> [exact k.ne; exact (by linarith : x < p.1).ne']
/-- pomozno -/ theorem konz_el : ∀ p ∈ konz 5, p.1 < 1 ∨ (1 : ℝ) + 1 < p.1 := by simp [konz]
example := element (konz 5) (q := fun t => t) continuous_id (x := 1) (d := 1) one_pos konz_el
/-- Prečna sila levo od c pozitivna, desno negativna: moment ima v c največjo vrednost na odseku; pri prehodu iz − v + najmanjšo (c je lahko tudi mesto sile).
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#ekstrem
besedilo: »Posledica: kjer prečna sila zamenja predznak, ima moment ekstrem.« -/
theorem ekstrem (s : List (ℝ × ℝ)) {q : ℝ → ℝ} (hq : Continuous q) {a c b : ℝ} (h1 : a < c) (h2 : c < b) (hs : ∀ p ∈ s, p.1 ≤ a ∨ p.1 = c ∨ b ≤ p.1)
    : ((∀ x ∈ Set.Ioo a c, 0 < T s q x) → (∀ x ∈ Set.Ioo c b, T s q x < 0) → ∀ x ∈ Set.Icc a b, x ≠ c → Mo s q x < Mo s q c) ∧
    ((∀ x ∈ Set.Ioo a c, T s q x < 0) → (∀ x ∈ Set.Ioo c b, 0 < T s q x) → ∀ x ∈ Set.Icc a b, x ≠ c → Mo s q c < Mo s q x) := by
  have cz := Mo_zv s hq
  have d1 : ∀ x ∈ Set.Ioo a c, deriv (Mo s q) x = T s q x := fun x hx =>
    (zvezi s hq fun p hp e => by rcases hs p hp with k | k | k <;> linarith [hx.1, hx.2]).2.deriv
  have d2 : ∀ x ∈ Set.Ioo c b, deriv (Mo s q) x = T s q x := fun x hx =>
    (zvezi s hq fun p hp e => by rcases hs p hp with k | k | k <;> linarith [hx.1, hx.2]).2.deriv
  constructor <;> intro hl hr x hx hne
  · have m1 : StrictMonoOn (Mo s q) (Set.Icc a c) := strictMonoOn_of_deriv_pos (convex_Icc _ _) cz.continuousOn fun x hx => by
      rw [interior_Icc] at hx; rw [d1 x hx]; exact hl x hx
    have m2 : StrictAntiOn (Mo s q) (Set.Icc c b) := strictAntiOn_of_deriv_neg (convex_Icc _ _) cz.continuousOn fun x hx => by
      rw [interior_Icc] at hx; rw [d2 x hx]; exact hr x hx
    rcases hne.lt_or_gt with h | h
    · exact m1 ⟨hx.1, h.le⟩ ⟨h1.le, le_rfl⟩ h
    · exact m2 ⟨le_rfl, h2.le⟩ ⟨h.le, hx.2⟩ h
  · have m1 : StrictAntiOn (Mo s q) (Set.Icc a c) := strictAntiOn_of_deriv_neg (convex_Icc _ _) cz.continuousOn fun x hx => by
      rw [interior_Icc] at hx; rw [d1 x hx]; exact hl x hx
    have m2 : StrictMonoOn (Mo s q) (Set.Icc c b) := strictMonoOn_of_deriv_pos (convex_Icc _ _) cz.continuousOn fun x hx => by
      rw [interior_Icc] at hx; rw [d2 x hx]; exact hr x hx
    rcases hne.lt_or_gt with h | h
    · exact m1 ⟨hx.1, h.le⟩ ⟨h1.le, le_rfl⟩ h
    · exact m2 ⟨le_rfl, h2.le⟩ ⟨h.le, hx.2⟩ h
/-- pomozno -/ theorem ex_e : (∀ p ∈ pros 2 6 (6 / 2) (6 / 2), p.1 ≤ 0 ∨ p.1 = 1 ∨ 2 ≤ p.1) ∧ (∀ x ∈ Set.Ioo (0 : ℝ) 1, 0 < T (pros 2 6 (6 / 2) (6 / 2)) q0 x) ∧
    ∀ x ∈ Set.Ioo (1 : ℝ) 2, T (pros 2 6 (6 / 2) (6 / 2)) q0 x < 0 := by
  refine ⟨by simp [pros], fun x hx => ?_, fun x hx => ?_⟩
  · rw [((pros_TM 6 (by norm_num)).1 hx.1 (by linarith [hx.2])).1]; norm_num
  · rw [((pros_TM 6 (by norm_num)).2.1 (by linarith [hx.1]) hx.2.le).1]; norm_num
/-- pomozno -/ theorem ex_e' : (∀ p ∈ pros 2 (-6) (-6 / 2) (-6 / 2), p.1 ≤ 0 ∨ p.1 = 1 ∨ 2 ≤ p.1) ∧ (∀ x ∈ Set.Ioo (0 : ℝ) 1, T (pros 2 (-6) (-6 / 2) (-6 / 2)) q0 x < 0) ∧
    ∀ x ∈ Set.Ioo (1 : ℝ) 2, 0 < T (pros 2 (-6) (-6 / 2) (-6 / 2)) q0 x := by
  refine ⟨by simp [pros], fun x hx => ?_, fun x hx => ?_⟩
  · rw [((pros_TM (-6) (by norm_num)).1 hx.1 (by linarith [hx.2])).1]; norm_num
  · rw [((pros_TM (-6) (by norm_num)).2.1 (by linarith [hx.1]) hx.2.le).1]; norm_num
example := (ekstrem (pros 2 6 (6 / 2) (6 / 2)) (q := q0) continuous_const (a := 0) (c := 1) (b := 2) (by norm_num) (by norm_num) ex_e.1).1 ex_e.2.1 ex_e.2.2
example := (ekstrem (pros 2 (-6) (-6 / 2) (-6 / 2)) (q := q0) continuous_const (a := 0) (c := 1) (b := 2) (by norm_num) (by norm_num) ex_e'.1).2 ex_e'.2.1 ex_e'.2.2
/-- Nosilec na podporah z enakomerno obremenitvijo. -/ def enak (L A B : ℝ) : List (ℝ × ℝ) := [(0, A), (L, B)]
/-- pomozno -/ theorem enak_TM {L q x : ℝ} (hx : 0 < x) (hL : x ≤ L) : T (enak L (q * L / 2) (q * L / 2)) (fun _ => q) x = q * L / 2 - q * x ∧
    Mo (enak L (q * L / 2) (q * L / 2)) (fun _ => q) x = q * L * x / 2 - q * x ^ 2 / 2 := by
  rw [T_c, Mo_c]; simp [enak, hx, not_lt.2 hL]; ring
/-- pomozno -/ theorem enak_max {L q : ℝ} (hL : 0 < L) (hq : 0 < q) : IsGreatest (Mo (enak L (q * L / 2) (q * L / 2)) (fun _ => q) '' Set.Icc 0 L) (q * L ^ 2 / 8) := by
  constructor
  · exact ⟨L / 2, ⟨by linarith, by linarith⟩, by rw [(enak_TM (by linarith) (by linarith)).2]; ring⟩
  · rintro _ ⟨x, hx, rfl⟩
    rcases hx.1.eq_or_lt with h | h
    · rw [← h, Mo_c]; simp [enak, not_lt.2 hL.le]; positivity
    · rw [(enak_TM h hx.2).2]; nlinarith [mul_nonneg hq.le (sq_nonneg (L - 2 * x))]
/-- Enakomerna obremenitev: reakciji, T, M, ničla T in največji moment.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#enakomerna
besedilo: »**Enakomerna obremenitev.** Prostoležeči nosilec razpona $L$ z obremenitvijo $q$ ima reakciji $qL/2$. Zato $T(x) = qL/2 - qx$ in $M(x) = qLx/2 - qx^2/2$. Prečna sila je nič pri $x = L/2$, kjer je $M_\mathrm{max} = qL^2/8$.« -/
theorem enakomerna {L q A B : ℝ} (hL : 0 < L) (hq : 0 < q) (h : Ravno (enak L A B) (fun _ => q) L) : (A = q * L / 2 ∧ B = q * L / 2) ∧
    (∀ x, 0 < x → x ≤ L → T (enak L A B) (fun _ => q) x = q * L / 2 - q * x ∧ Mo (enak L A B) (fun _ => q) x = q * L * x / 2 - q * x ^ 2 / 2 ∧
      (T (enak L A B) (fun _ => q) x = 0 ↔ x = L / 2)) ∧ Mo (enak L A B) (fun _ => q) (L / 2) = q * L ^ 2 / 8 ∧
    IsGreatest (Mo (enak L A B) (fun _ => q) '' Set.Icc 0 L) (q * L ^ 2 / 8) := by
  have e : A = q * L / 2 ∧ B = q * L / 2 := by
    rw [Ravno_c] at h
    simp only [enak, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] at h
    have : L * (B - q * L / 2) = 0 := by linarith [h.2]
    have := (mul_eq_zero.1 this).resolve_left hL.ne'
    constructor <;> linarith [h.1]
  obtain ⟨rfl, rfl⟩ := e
  refine ⟨⟨rfl, rfl⟩, fun x h1 h2 => ⟨(enak_TM h1 h2).1, (enak_TM h1 h2).2, ?_⟩, by rw [(enak_TM (by linarith) (by linarith)).2]; ring, enak_max hL hq⟩
  rw [(enak_TM h1 h2).1]
  constructor
  · intro e
    have : q * (L / 2 - x) = 0 := by linarith
    linarith [(mul_eq_zero.1 this).resolve_left hq.ne']
  · rintro rfl; ring
/-- pomozno -/ theorem enak_r : Ravno (enak 2 3 3) (fun _ => 3) 2 := by rw [Ravno_c]; norm_num [enak]
example := enakomerna (by norm_num) (by norm_num) enak_r
example := (enakomerna (by norm_num) (by norm_num) enak_r).2.1 1 (by norm_num) (by norm_num)
/-- Navierova enačba: iz ravnih prerezov, Hookovega zakona in ravnovesja; y = z − c je razdalja od nevtralne osi, ta gre skozi težišče.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#navierova
besedilo: »$$\sigma = \frac{M\,y}{I}, \qquad I = \int_A y^2\,\mathrm{d}A.$$« -/
theorem navierova {S : Set (ℝ × ℝ)} (h : Lik S) {E ρ m c : ℝ} {ε σ : ℝ × ℝ → ℝ} (hE : 0 < E) (hρ : ρ ≠ 0) (u : Upogib S E ρ m c ε σ) :
    c = zT S ∧ ∀ p, σ p = m * (p.2 - c) / ∫ r in S, (r.2 - c) ^ 2 := ⟨(navier h hE hρ u).2.2.1, (navier h hE hρ u).2.2.2.2.2.2⟩
example := navierova (prL one_pos one_pos) one_pos one_ne_zero (pr_ex one_pos one_pos)
/-- Dokaz Navierove enačbe po korakih.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#navierova-dokaz
besedilo: »*Dokaz.* Pri krivinskem polmeru $\rho$ se vlakno na razdalji $y$ raztegne za $\varepsilon = y/\rho$, po Hookovem zakonu je $\sigma = E y/\rho$. Osne sile ni: $\int_A \sigma\,\mathrm{d}A = (E/\rho)\int_A y\,\mathrm{d}A = 0$, torej je statični moment glede na nevtralno os nič in os gre skozi težišče. Moment notranjih sil je $M = \int_A \sigma y\,\mathrm{d}A = E I/\rho$. Iz obeh enačb sledi $\sigma = M y/I$.« -/
theorem navierova_dokaz {S : Set (ℝ × ℝ)} (h : Lik S) {E ρ m c : ℝ} {ε σ : ℝ × ℝ → ℝ} (hE : 0 < E) (hρ : ρ ≠ 0) (u : Upogib S E ρ m c ε σ) :
    (∀ p, ε p = (p.2 - c) / ρ ∧ σ p = E * (p.2 - c) / ρ) ∧ (∫ p in S, σ p = E / ρ * ∫ p in S, (p.2 - c)) ∧ ∫ p in S, (p.2 - c) = 0 ∧ c = zT S ∧
    m = ∫ p in S, σ p * (p.2 - c) ∧ m = E * Iy S c / ρ ∧ ∀ p, σ p = m * (p.2 - c) / Iy S c := by
  obtain ⟨a, b, d, -, e, -, g⟩ := navier h hE hρ u
  exact ⟨fun p => ⟨u.ravni p, by rw [u.hooke, u.ravni]; ring⟩, a, b, d, u.moment.symm, e, g⟩
example := navierova_dokaz (prL one_pos one_pos) one_pos one_ne_zero (pr_ex one_pos one_pos)
/-- Največja napetost je M/W, W = I/(h/2), za vsak presek s skrajnim vlaknom na h/2; razdalje se merijo od osi z = 0, na kateri mora biti težišče preseka (zveza z dejansko napetostjo je v `pov_napetost`).
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#najvecja
besedilo: »$$\sigma_\mathrm{max} = \frac{M}{W}, \quad W = \frac{I}{h/2}$$« -/
theorem najvecja {S : Set (ℝ × ℝ)} (h : Lik S) {v m s : ℝ} (hm : 0 ≤ m) (he : Skrajna S (v / 2)) : Najv S m s ↔ s = m / (Iy S 0 / (v / 2)) := najv h hm he
example := najvecja (prL (b := 30) (h := 2) (by norm_num) (by norm_num)) (m := 750) (s := 1) (by norm_num) (prS (by norm_num) (by norm_num))
/-- Pravokotnik in ravnilo.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#pravokotnik
besedilo: »Za pravokotnik širine $b$ in višine $h$ je $I = \dfrac{b h^3}{12}$ in $W = \dfrac{b h^2}{6}$. Za ravnilo: $W = \dfrac{30 \cdot 2^2}{6}\,\mathrm{mm^3} = 20\,\mathrm{mm^3}$ in $\sigma_\mathrm{max} = \dfrac{750}{20}\,\mathrm{MPa} = 37{,}5\,\mathrm{MPa}$.« -/
theorem pravokotnik : (∀ b h : ℝ, 0 < b → 0 < h → Iy (Pr b h) 0 = b * h ^ 3 / 12 ∧ W (Pr b h) (h / 2) = b * h ^ 2 / 6) ∧
    W (Pr 30 2) (2 / 2) = 30 * 2 ^ 2 / 6 ∧ W (Pr 30 2) (2 / 2) = 20 ∧ ∀ s, Najv (Pr 30 2) 750 s ↔ s = 37.5 := by
  refine ⟨fun b h hb hh => ⟨(pr hb hh).2.2.2.1, (pr hb hh).2.2.2.2.2⟩, (pr (by norm_num) (by norm_num)).2.2.2.2.2, ?_, fun s => ?_⟩
  · rw [(pr (by norm_num) (by norm_num)).2.2.2.2.2]; norm_num
  · rw [pr_n (by norm_num) (by norm_num) (by norm_num)]; norm_num
example := pravokotnik.1 30 2 (by norm_num) (by norm_num)
/-- Ravnilo na robu: petnajstina napetosti; višina s kvadratom, širina linearno.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#na-robu
besedilo: »Pade na petnajstino. $W = \dfrac{2 \cdot 30^2}{6} = 300\,\mathrm{mm^3}$ namesto $20\,\mathrm{mm^3}$, zato $\sigma_\mathrm{max} = 2{,}5\,\mathrm{MPa}$. Višina šteje s kvadratom, širina le linearno.« -/
theorem na_robu : W (Pr 2 30) (30 / 2) = 2 * 30 ^ 2 / 6 ∧ W (Pr 2 30) (30 / 2) = 300 ∧ W (Pr 30 2) (2 / 2) = 20 ∧
    (∀ s s', Najv (Pr 30 2) 750 s → Najv (Pr 2 30) 750 s' → s' = 2.5 ∧ s' = s / 15) ∧
    ∀ b h k : ℝ, 0 < b → 0 < h → 0 < k → W (Pr b (k * h)) (k * h / 2) = k ^ 2 * W (Pr b h) (h / 2) ∧ W (Pr (k * b) h) (h / 2) = k * W (Pr b h) (h / 2) := by
  refine ⟨(pr (by norm_num) (by norm_num)).2.2.2.2.2, by rw [(pr (by norm_num) (by norm_num)).2.2.2.2.2]; norm_num, pravokotnik.2.2.1, fun s s' h1 h2 => ?_,
    fun b h k hb hh hk => ?_⟩
  · rw [pr_n (by norm_num) (by norm_num) (by norm_num)] at h1 h2; rw [h1, h2]; norm_num
  · rw [(pr hb (mul_pos hk hh)).2.2.2.2.2, (pr hb hh).2.2.2.2.2, (pr (mul_pos hk hb) hh).2.2.2.2.2]; constructor <;> ring
example := na_robu.2.2.2.1 37.5 2.5 ((pravokotnik.2.2.2 _).2 rfl) ((pr_n (by norm_num) (by norm_num) (by norm_num)).2 (by norm_num))
example := na_robu.2.2.2.2 30 2 2 (by norm_num) (by norm_num) (by norm_num)
/-- Krog (cev z d = 0) in cev.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#krog-cev
besedilo: »Za krog s premerom $d$ je $W = \dfrac{\pi d^3}{32}$, za cev z zunanjim premerom $D$ in notranjim $d$ pa $W = \dfrac{\pi (D^4 - d^4)}{32\,D}$.« -/
theorem krog_cev {d D : ℝ} (hd : 0 ≤ d) (hD : d < D) : W (Cev 0 D) (D / 2) = π * D ^ 3 / 32 ∧ W (Cev d D) (D / 2) = π * (D ^ 4 - d ^ 4) / (32 * D) := by
  refine ⟨?_, (cev hd hD).2.2.2.2.2⟩
  have : D ≠ 0 := by linarith
  rw [(cev le_rfl (by linarith)).2.2.2.2.2]; field_simp; ring
example := krog_cev (d := 18) (D := 30) (by norm_num) (by norm_num)

/-! ## Primera 1 in 2 -/
/-- Konzola s silo na koncu.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#p1-formula
besedilo: »Konzola s silo na koncu: $T = F$, $\quad M = F \cdot a$ ($a$ je razdalja od sile do prereza)« -/
theorem p1_formula {F a : ℝ} (hF : 0 < F) (ha : 0 < a) : |T (konz F) q0 a| = F ∧ |Mo (konz F) q0 a| = F * a := ⟨(konzola hF ha).1, (konzola hF ha).2.1⟩
example := p1_formula (F := 80) (a := 0.5) (by norm_num) (by norm_num)
/-- Prečna sila ročice.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#p1-1
besedilo: »Prečna sila: med vsakim prerezom in prostim koncem je le monitor, zato je $T = 80\,\mathrm{N}$ povsod.« -/
theorem p1_1 (a : ℝ) (ha : 0 < a) : |T (konz 80) q0 a| = 80 := (p1_formula (by norm_num) ha).1
example := p1_1 0.5 (by norm_num)
/-- Moment na sredini.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#p1-2
besedilo: »Na sredini je $a = 0{,}25\,\mathrm{m}$: $M = 80\,\mathrm{N} \cdot 0{,}25\,\mathrm{m} = 20\,\mathrm{N\,m}$.« -/
theorem p1_2 : (0.5 / 2 : ℝ) = 0.25 ∧ |Mo (konz 80) q0 0.25| = 80 * 0.25 ∧ (80 * 0.25 : ℝ) = 20 := ⟨by norm_num, (p1_formula (by norm_num) (by norm_num)).2, by norm_num⟩
/-- Moment ob steni.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#p1-3
besedilo: »Ob steni je $a = 0{,}5\,\mathrm{m}$: $M = 80\,\mathrm{N} \cdot 0{,}5\,\mathrm{m} = 40\,\mathrm{N\,m}$.« -/
theorem p1_3 : |Mo (konz 80) q0 0.5| = 80 * 0.5 ∧ (80 * 0.5 : ℝ) = 40 := ⟨(p1_formula (by norm_num) (by norm_num)).2, by norm_num⟩
/-- Odgovor; M < 0 pomeni nateg zgornjih vlaken, moment je največji ob steni.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#p1-odgovor
besedilo: »Odgovor: $T = 80\,\mathrm{N}$ po vsej dolžini; moment je $20\,\mathrm{N\,m}$ na sredini in $40\,\mathrm{N\,m}$ ob steni. Zgornja vlakna so v nategu« -/
theorem p1_odgovor : (∀ a, 0 < a → |T (konz 80) q0 a| = 80 ∧ Mo (konz 80) q0 a < 0) ∧ |Mo (konz 80) q0 0.25| = 20 ∧ |Mo (konz 80) q0 0.5| = 40 ∧
    IsGreatest ((fun x => |Mo (konz 80) q0 x|) '' Set.Icc 0 0.5) 40 := by
  refine ⟨fun a ha => ⟨p1_1 a ha, (konzola (by norm_num) ha).2.2.1⟩, by rw [p1_2.2.1]; norm_num, by rw [p1_3.1]; norm_num, ?_⟩
  have := konz_max (F := 80) (L := 0.5) (by norm_num) (by norm_num)
  rwa [show (80 * 0.5 : ℝ) = 40 by norm_num] at this
example := p1_odgovor.1 0.5 (by norm_num)
/-- Formule za prostoležeči nosilec s pravokotnim presekom.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#p2-formula
besedilo: »$M_\mathrm{max} = \dfrac{F L}{4}$, $\quad W = \dfrac{b h^2}{6}$, $\quad \sigma_\mathrm{max} = \dfrac{M_\mathrm{max}}{W}$« -/
theorem p2_formula {F L b h : ℝ} (hF : 0 < F) (hL : 0 < L) (hb : 0 < b) (hh : 0 < h) :
    IsGreatest (Mo (pros L F (F / 2) (F / 2)) q0 '' Set.Icc 0 L) (F * L / 4) ∧ W (Pr b h) (h / 2) = b * h ^ 2 / 6 ∧
    ∀ m s, 0 ≤ m → (Najv (Pr b h) m s ↔ s = m / W (Pr b h) (h / 2)) :=
  ⟨pros_max hF.le hL, (pr hb hh).2.2.2.2.2, fun _ _ hm => najv (pr hb hh).1 hm (pr hb hh).2.2.2.2.1⟩
example := p2_formula (F := 300) (L := 20) (b := 4) (h := 5) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
example := (p2_formula (F := 300) (L := 20) (b := 4) (h := 5) (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.2 1500 90 (by norm_num)
/-- Reakciji mostička in prečna sila na obeh straneh.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#p2-1
besedilo: »Reakciji podpor sta po $150\,\mathrm{N}$, zato je $T = \pm 150\,\mathrm{N}$.« -/
theorem p2_1 {A B : ℝ} (h : Ravno (pros 20 300 A B) q0 20) : (A = 150 ∧ B = 150) ∧ (∀ x, 0 < x → x < 10 → T (pros 20 300 A B) q0 x = 150) ∧
    ∀ x, 10 < x → x < 20 → T (pros 20 300 A B) q0 x = -150 := by
  obtain ⟨⟨a, b⟩, c, d⟩ := prostolezeci (by norm_num) h
  refine ⟨⟨by rw [a]; norm_num, by rw [b]; norm_num⟩, fun x h1 h2 => ?_, fun x h1 h2 => ?_⟩
  · rw [c x h1 (by linarith)]; norm_num
  · rw [(d x (by linarith) h2).1]; norm_num
/-- pomozno -/ theorem p2_r : Ravno (pros 20 300 150 150) q0 20 := (pros_ravno (by norm_num)).2 (by norm_num)
example := (p2_1 p2_r).2.1 5 (by norm_num) (by norm_num)
example := (p2_1 p2_r).2.2 15 (by norm_num) (by norm_num)
/-- Največji moment mostička, pod silo (x = 10).
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#p2-2
besedilo: »Moment je največji pod silo: $M_\mathrm{max} = \dfrac{300 \cdot 20}{4}\,\mathrm{N\,mm} = 1500\,\mathrm{N\,mm}$.« -/
theorem p2_2 : IsGreatest (Mo (pros 20 300 150 150) q0 '' Set.Icc 0 20) (300 * 20 / 4) ∧ Mo (pros 20 300 150 150) q0 10 = 1500 ∧ (300 * 20 / 4 : ℝ) = 1500 := by
  have a := pros_max (L := 20) (F := 300) (by norm_num) (by norm_num)
  have b := (tabela_levo (L := 20) (F := 300) (by norm_num)).2
  rw [show (300 / 2 : ℝ) = 150 by norm_num] at a b
  rw [show (20 / 2 : ℝ) = 10 by norm_num] at b
  exact ⟨a, by rw [b]; norm_num, by norm_num⟩
/-- Odpornostni moment mostička.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#p2-3
besedilo: »Odpornostni moment: $W = \dfrac{4 \cdot 5^2}{6}\,\mathrm{mm^3} \approx 16{,}67\,\mathrm{mm^3}$.« -/
theorem p2_3 : W (Pr 4 5) (5 / 2) = 4 * 5 ^ 2 / 6 ∧ |W (Pr 4 5) (5 / 2) - 16.67| < 0.005 := by
  rw [(pr (by norm_num) (by norm_num)).2.2.2.2.2]; norm_num [abs_lt]
/-- Napetost mostička je natanko 90; račun z zaokroženim W da ≈ 90.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#p2-4
besedilo: »Napetost: $\sigma_\mathrm{max} = \dfrac{1500\,\mathrm{N\,mm}}{16{,}67\,\mathrm{mm^3}} \approx 90\,\mathrm{MPa}$« -/
theorem p2_4 : (∀ s, Najv (Pr 4 5) 1500 s ↔ s = 90) ∧ |(1500 / 16.67 : ℝ) - 90| < 0.5 :=
  ⟨fun s => by rw [pr_n (by norm_num) (by norm_num) (by norm_num)]; norm_num, by norm_num [abs_lt]⟩
/-- Odgovor: pri M > 0 je napetost na spodnjem robu natezna (tu merimo z navzgor, zato je σ = −M z / I) in enaka 90.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#p2-odgovor
besedilo: »Odgovor: največja napetost je približno $90\,\mathrm{MPa}$, natezna na spodnji strani na sredini razpona, pod silo.« -/
theorem p2_odgovor : IsGreatest (Mo (pros 20 300 150 150) q0 '' Set.Icc 0 20) (Mo (pros 20 300 150 150) q0 10) ∧
    -(Mo (pros 20 300 150 150) q0 10) * -(5 / 2) / Iy (Pr 4 5) 0 = 90 ∧ Najv (Pr 4 5) (Mo (pros 20 300 150 150) q0 10) 90 := by
  have a := p2_2
  rw [a.2.2] at a
  rw [a.2.1, (pr (by norm_num) (by norm_num)).2.2.2.1]
  exact ⟨a.1, by norm_num, (p2_4.1 _).2 rfl⟩

/-! ## Primer 3: kost -/
/-- pomozno -/ theorem kost : mom 0 0 (Cev 18 30) = 144 * π ∧ W (Cev 18 30) (30 / 2) = 734.4 * π ∧ mom 0 0 (Cev 0 24) = 144 * π ∧ W (Cev 0 24) (24 / 2) = 432 * π := by
  have a := cev (d := 18) (D := 30) (by norm_num) (by norm_num)
  have b := cev (d := 0) (D := 24) (by norm_num) (by norm_num)
  rw [a.2.1, a.2.2.2.2.2, b.2.1, b.2.2.2.2.2]; refine ⟨?_, ?_, ?_, ?_⟩ <;> ring
/-- Ploščina in W cevi.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#p3-formula
besedilo: »$A = \dfrac{\pi}{4}(D^2 - d^2)$, $\quad W_\mathrm{cev} = \dfrac{\pi (D^4 - d^4)}{32\,D}$« -/
theorem p3_formula {d D : ℝ} (hd : 0 ≤ d) (hD : d < D) : mom 0 0 (Cev d D) = π / 4 * (D ^ 2 - d ^ 2) ∧ W (Cev d D) (D / 2) = π * (D ^ 4 - d ^ 4) / (32 * D) :=
  ⟨(cev hd hD).2.1, (cev hd hD).2.2.2.2.2⟩
example := p3_formula (d := 18) (D := 30) (by norm_num) (by norm_num)
/-- W polnega valja in premer valja z danim W.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#p3-formula-valj
besedilo: »$W_\mathrm{valj} = \dfrac{\pi d_\mathrm{v}^3}{32}$, $\quad d_2 = \sqrt[3]{\dfrac{32\,W_\mathrm{cev}}{\pi}}$« -/
theorem p3_formula_valj {w d : ℝ} (hw : 0 < w) (hd : 0 < d) : W (Cev 0 d) (d / 2) = π * d ^ 3 / 32 ∧ (W (Cev 0 d) (d / 2) = w ↔ d = (32 * w / π) ^ (1 / 3 : ℝ)) := by
  have hp := pi_pos
  have e := (krog_cev le_rfl hd).1
  refine ⟨e, ?_⟩
  rw [e]
  have k : (d ^ 3) ^ (1 / 3 : ℝ) = d := by rw [← Real.rpow_natCast d 3, ← Real.rpow_mul hd.le]; norm_num
  constructor
  · intro h
    rw [← h, show 32 * (π * d ^ 3 / 32) / π = d ^ 3 by field_simp, k]
  · intro h
    have : d ^ 3 = 32 * w / π := by
      conv_lhs => rw [h]
      rw [← Real.rpow_natCast, ← Real.rpow_mul (by positivity)]; norm_num
    rw [this]; field_simp
example := p3_formula_valj (w := 1) (d := 1) one_pos one_pos
/-- Pretvorba N m v N mm.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#p3-1
besedilo: »Enote: $M = 150\,\mathrm{N\,m} = 150\,000\,\mathrm{N\,mm}$« -/
theorem p3_1 (N m mm : ℝ) (h : m = 1000 * mm) : 150 * (N * m) = 150000 * (N * mm) := by rw [h]; ring
example := p3_1 1 1000 1 (by norm_num)
/-- Površina cevi.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#p3-2
besedilo: »Površina cevi: $A = \dfrac{\pi}{4}(30^2 - 18^2)\,\mathrm{mm^2} \approx 452\,\mathrm{mm^2}$.« -/
theorem p3_2 : mom 0 0 (Cev 18 30) = π / 4 * (30 ^ 2 - 18 ^ 2) ∧ |mom 0 0 (Cev 18 30) - 452| < 0.5 := by
  refine ⟨(p3_formula (by norm_num) (by norm_num)).1, ?_⟩
  rw [kost.1, abs_lt]; constructor <;> linarith [pi_meji.1, pi_meji.2]
/-- Poln valj z enako površino.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#p3-3
besedilo: »Poln valj z enako površino: $d_\mathrm{v}^2 = 30^2 - 18^2 = 576$, torej $d_\mathrm{v} = 24\,\mathrm{mm}$.« -/
theorem p3_3 {d : ℝ} (hd : 0 < d) : (mom 0 0 (Cev 0 d) = mom 0 0 (Cev 18 30) ↔ d ^ 2 = 30 ^ 2 - 18 ^ 2) ∧ (30 ^ 2 - 18 ^ 2 : ℝ) = 576 ∧
    (d ^ 2 = 30 ^ 2 - 18 ^ 2 ↔ d = 24) := by
  have hp := pi_pos
  rw [(cev le_rfl hd).2.1, (cev (by norm_num) (by norm_num)).2.1, mul_right_inj' (by positivity)]
  refine ⟨by norm_num, by norm_num, fun h => ?_, fun h => by rw [h]; norm_num⟩
  have : (d - 24) * (d + 24) = 0 := by linarith
  rcases mul_eq_zero.1 this with h | h <;> linarith
example := p3_3 (d := 24) (by norm_num)
/-- Napetost v cevi.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#p3-4
besedilo: »Cev: $W_\mathrm{cev} = \dfrac{\pi (30^4 - 18^4)}{32 \cdot 30}\,\mathrm{mm^3} \approx 2307\,\mathrm{mm^3}$, zato $\sigma = \dfrac{150\,000}{2307}\,\mathrm{MPa} \approx 65\,\mathrm{MPa}$.« -/
theorem p3_4 : W (Cev 18 30) (30 / 2) = π * (30 ^ 4 - 18 ^ 4) / (32 * 30) ∧ |W (Cev 18 30) (30 / 2) - 2307| < 0.5 ∧
    (∀ s, Najv (Cev 18 30) 150000 s → |s - 65| < 0.5) ∧ |(150000 / 2307 : ℝ) - 65| < 0.5 := by
  have h := pi_meji
  refine ⟨(p3_formula (by norm_num) (by norm_num)).2, by rw [kost.2.1, abs_lt]; constructor <;> linarith, fun s hs => ?_, by norm_num [abs_lt]⟩
  rw [najv (cev (by norm_num) (by norm_num)).1 (by norm_num) (cev (by norm_num) (by norm_num)).2.2.2.2.1, kost.2.1] at hs
  rw [hs]; exact kolicnik (by linarith) (by linarith) (by linarith)
example := p3_4.2.2.1 _ ((cev_n (by norm_num) (by norm_num) (by norm_num)).2 rfl)
/-- Napetost v polnem valju enake mase; razmerje je natanko 1,7.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#p3-5
besedilo: »Poln valj: $W_\mathrm{valj} = \dfrac{\pi \cdot 24^3}{32}\,\mathrm{mm^3} \approx 1357\,\mathrm{mm^3}$, $\sigma = \dfrac{150\,000}{1357}\,\mathrm{MPa} \approx 110{,}5\,\mathrm{MPa}$. To je $1{,}7$-krat več kot v cevi, čeprav je masa enaka.« -/
theorem p3_5 : W (Cev 0 24) (24 / 2) = π * 24 ^ 3 / 32 ∧ |W (Cev 0 24) (24 / 2) - 1357| < 0.5 ∧
    (∀ s, Najv (Cev 0 24) 150000 s → |s - 110.5| < 0.05 ∧ ∀ s', Najv (Cev 18 30) 150000 s' → s = 1.7 * s') ∧ |(150000 / 1357 : ℝ) - 110.5| < 0.05 ∧
    mom 0 0 (Cev 0 24) = mom 0 0 (Cev 18 30) := by
  have h := pi_meji
  refine ⟨by rw [kost.2.2.2]; ring, by rw [kost.2.2.2, abs_lt]; constructor <;> linarith, fun s hs => ?_, by norm_num [abs_lt], by rw [kost.1, kost.2.2.1]⟩
  rw [najv (cev (by norm_num) (by norm_num)).1 (by norm_num) (cev (by norm_num) (by norm_num)).2.2.2.2.1, kost.2.2.2] at hs
  refine ⟨by rw [hs]; exact kolicnik (by linarith) (by linarith) (by linarith), fun s' hs' => ?_⟩
  rw [najv (cev (by norm_num) (by norm_num)).1 (by norm_num) (cev (by norm_num) (by norm_num)).2.2.2.2.1, kost.2.1] at hs'
  rw [hs, hs']; have := pi_pos; field_simp; norm_num
example := (p3_5.2.2.1 _ ((cev_n (by norm_num) (by norm_num) (by norm_num)).2 rfl)).2 _ ((cev_n (by norm_num) (by norm_num) (by norm_num)).2 rfl)
/-- pomozno -/ theorem d2 {d : ℝ} (hd : 0 < d) (h : W (Cev 0 d) (d / 2) = W (Cev 18 30) (30 / 2)) : 28.64 < d ∧ d < 28.645 := by
  have hp := pi_pos
  rw [(krog_cev le_rfl hd).1, kost.2.1] at h
  have e : d ^ 3 = 23500.8 := by
    have : π * (d ^ 3 - 23500.8) = 0 := by linarith
    linarith [(mul_eq_zero.1 this).resolve_left hp.ne']
  constructor
  · by_contra k
    have : d ^ 3 ≤ 28.64 ^ 3 := pow_le_pow_left₀ hd.le (not_lt.1 k) 3
    norm_num at this; linarith
  · by_contra k
    have : 28.645 ^ 3 ≤ d ^ 3 := pow_le_pow_left₀ (by norm_num) (not_lt.1 k) 3
    norm_num at this; linarith
/-- Premer valja z enako napetostjo kot cev.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#p3-6
besedilo: »Obratno vprašanje: enaka napetost pri istem $M$ pomeni enak $W$, torej $\pi d_2^3/32 = 2307\,\mathrm{mm^3}$ in $d_2 = \sqrt[3]{32 \cdot 2307/\pi}\,\mathrm{mm} \approx 28{,}6\,\mathrm{mm}$.« -/
theorem p3_6 {d m s s' : ℝ} (hd : 0 < d) (hm : 0 < m) (h : Najv (Cev 18 30) m s) (h' : Najv (Cev 0 d) m s') :
    (s' = s ↔ W (Cev 0 d) (d / 2) = W (Cev 18 30) (30 / 2)) ∧ (s' = s → |d - 28.6| < 0.05) := by
  have w1 : 0 < W (Cev 18 30) (30 / 2) := by rw [kost.2.1]; have := pi_pos; positivity
  have w2 : 0 < W (Cev 0 d) (d / 2) := by rw [(krog_cev le_rfl hd).1]; have := pi_pos; positivity
  rw [najv (cev (by norm_num) (by norm_num)).1 hm.le (cev (by norm_num) (by norm_num)).2.2.2.2.1] at h
  rw [najv (cev le_rfl hd).1 hm.le (cev le_rfl hd).2.2.2.2.1] at h'
  have k : s' = s ↔ W (Cev 0 d) (d / 2) = W (Cev 18 30) (30 / 2) := by
    rw [h, h', div_eq_div_iff w2.ne' w1.ne', mul_right_inj' hm.ne', eq_comm]
  refine ⟨k, fun e => ?_⟩
  have := d2 hd (k.1 e)
  rw [abs_lt]; constructor <;> linarith
/-- pomozno -/ theorem d2_ob : 0 < (23500.8 : ℝ) ^ (1 / 3 : ℝ) ∧ W (Cev 0 ((23500.8 : ℝ) ^ (1 / 3 : ℝ))) ((23500.8 : ℝ) ^ (1 / 3 : ℝ) / 2) = W (Cev 18 30) (30 / 2) := by
  have h : 0 < (23500.8 : ℝ) ^ (1 / 3 : ℝ) := by positivity
  refine ⟨h, ?_⟩
  rw [(krog_cev le_rfl h).1, kost.2.1, ← Real.rpow_natCast, ← Real.rpow_mul (by norm_num)]; norm_num; ring
example := (p3_6 d2_ob.1 one_pos ((cev_n (by norm_num) (by norm_num) (by norm_num)).2 rfl) ((najv (cev le_rfl d2_ob.1).1 zero_le_one (cev le_rfl d2_ob.1).2.2.2.2.1).2
  rfl)).2 (by rw [d2_ob.2, (cev (by norm_num) (by norm_num)).2.2.2.2.2])
/-- Ploščina valja z enako napetostjo in razmerje mas.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#p3-7
besedilo: »Ploščina takega valja: $\pi \cdot 28{,}64^2/4\,\mathrm{mm^2} \approx 644\,\mathrm{mm^2}$; razmerje mas je razmerje ploščin, $644/452 \approx 1{,}42$.« -/
theorem p3_7 {d : ℝ} (hd : 0 < d) (h : W (Cev 0 d) (d / 2) = W (Cev 18 30) (30 / 2)) : |mom 0 0 (Cev 0 d) - 644| < 0.5 ∧ |π * 28.64 ^ 2 / 4 - 644| < 0.5 ∧
    |mom 0 0 (Cev 0 d) / mom 0 0 (Cev 18 30) - 1.42| < 0.005 ∧ |(644 / 452 : ℝ) - 1.42| < 0.005 := by
  obtain ⟨h1, h2⟩ := d2 hd h
  have hp := pi_meji
  have e1 : 820.249 < d ^ 2 := by nlinarith
  have e2 : d ^ 2 < 820.5361 := by nlinarith
  have hp0 := pi_pos
  rw [(cev le_rfl hd).2.1, kost.1]
  refine ⟨?_, by rw [abs_lt]; constructor <;> linarith, ?_, by norm_num [abs_lt]⟩
  · rw [abs_lt]; constructor <;> nlinarith
  · rw [show π / 4 * (d ^ 2 - 0 ^ 2) / (144 * π) = d ^ 2 / 576 by field_simp; ring, abs_lt]; constructor <;> linarith
example := p3_7 d2_ob.1 d2_ob.2
/-- Odgovor.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#p3-odgovor
besedilo: »Odgovor: v cevi je največja napetost okoli $65\,\mathrm{MPa}$, v polnem valju enake mase okoli $110{,}5\,\mathrm{MPa}$; poln valj z enako napetostjo bi potreboval premer $28{,}6\,\mathrm{mm}$ in bil za okoli $42\,\%$ težji.« -/
theorem p3_odgovor {d s s' : ℝ} (hs : Najv (Cev 18 30) 150000 s) (hs' : Najv (Cev 0 24) 150000 s') (hd : 0 < d) (h : Najv (Cev 0 d) 150000 s) :
    |s - 65| < 0.5 ∧ |s' - 110.5| < 0.05 ∧ |d - 28.6| < 0.05 ∧ |mom 0 0 (Cev 0 d) / mom 0 0 (Cev 18 30) - 1 - 0.42| < 0.005 := by
  have k := p3_6 hd (by norm_num) hs h
  have := abs_lt.1 (p3_7 hd (k.1.1 rfl)).2.2.1
  exact ⟨p3_4.2.2.1 s hs, (p3_5.2.2.1 s' hs').1, k.2 rfl, by rw [abs_lt]; constructor <;> linarith⟩
example := p3_odgovor ((cev_n (by norm_num) (by norm_num) (by norm_num)).2 rfl) ((cev_n (by norm_num) (by norm_num) (by norm_num)).2 rfl) d2_ob.1
  ((najv (cev le_rfl d2_ob.1).1 (by norm_num) (cev le_rfl d2_ob.1).2.2.2.2.1).2 (by rw [d2_ob.2, (cev (by norm_num) (by norm_num)).2.2.2.2.2]))

/-! ## Pogoste napake in povzetek -/
/-- Napetost je na nevtralni osi 0, z razdaljo linearno raste do M/W na robu; pri ravnilu je več kot stokrat večja od F/A.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#n-fa
besedilo: »Raste od nič na nevtralni osi do $M/W$ na robu in je lahko stokrat večja od $F/A$.« -/
theorem n_fa {S : Set (ℝ × ℝ)} (h : Lik S) {e m : ℝ} (hm : 0 < m) (he : Skrajna S e) : m * 0 / Iy S 0 = 0 ∧
    (∀ z z', 0 ≤ z → z < z' → m * z / Iy S 0 < m * z' / Iy S 0) ∧ Najv S m (m / W S e) ∧ 100 * (5 / mom 0 0 (Pr 30 2)) < 37.5 := by
  refine ⟨by simp, fun z z' _ h2 => ?_, (najv h hm.le he).2 rfl, by rw [ravnilo_razmerje.1]; norm_num⟩
  have := Iy_poz h 0
  gcongr
example := (n_fa (prL (b := 30) (h := 2) (by norm_num) (by norm_num)) (m := 750) (by norm_num) (prS (by norm_num) (by norm_num))).2.1 0 1 le_rfl one_pos
/-- Pri konzoli je moment pod silo 0, največji ob vpetju.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#n-nevarni
besedilo: »Pri konzoli je $M$ pod silo enak nič, največji pa ob vpetju.« -/
theorem n_nevarni {F L : ℝ} (hF : 0 < F) (hL : 0 < L) : Mo (konz F) q0 0 = 0 ∧ IsGreatest ((fun x => |Mo (konz F) q0 x|) '' Set.Icc 0 L) |Mo (konz F) q0 L| :=
  ⟨konz_0 F, (roka hF hL).1⟩
example := n_nevarni (F := 5) (L := 150) (by norm_num) (by norm_num)
/-- W raste s kvadratom višine; preseka 2 × 30 in 30 × 2 z enako površino se v W razlikujeta 15-krat.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#n-povrsina
besedilo: »**»Enaka površina, enaka trdnost.«** Odpornostni moment je odvisen od oblike: $W = bh^2/6$ raste s kvadratom višine. Ploščat in pokončen presek z enako površino se lahko razlikujeta več kot desetkrat.« -/
theorem n_povrsina : (∀ b h : ℝ, 0 < b → 0 < h → W (Pr b h) (h / 2) = b * h ^ 2 / 6) ∧ mom 0 0 (Pr 2 30) = mom 0 0 (Pr 30 2) ∧
    10 * W (Pr 30 2) (2 / 2) < W (Pr 2 30) (30 / 2) := by
  refine ⟨fun b h hb hh => (pr hb hh).2.2.2.2.2, ?_, by rw [na_robu.2.1, na_robu.2.2.1]; norm_num⟩
  rw [(pr (by norm_num) (by norm_num)).2.1, (pr (by norm_num) (by norm_num)).2.1]; norm_num
example := n_povrsina.1 2 30 (by norm_num) (by norm_num)
/-- M v N m namesto v N mm: rezultat je tisočina pravega.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#n-enote
besedilo: »Če vstaviš $M$ v $\mathrm{N\,m}$ in $W$ v $\mathrm{mm^3}$, dobiš napetost, ki je $1000$-krat premajhna. Pretvori $M$ v $\mathrm{N\,mm}$.« -/
theorem n_enote (m w : ℝ) : m / w = 1000 * m / w / 1000 := by ring
/-- FL velja za konzolo, za prostoležeči nosilec s silo na sredini je FL/4.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#n-fl
besedilo: »**$M_\mathrm{max} = FL$ za vsak nosilec.** To velja le za konzolo s silo na koncu. Pri prostoležečem nosilcu s silo na sredini je $M_\mathrm{max} = FL/4$.« -/
theorem n_fl {F L : ℝ} (hF : 0 < F) (hL : 0 < L) : IsGreatest ((fun x => |Mo (konz F) q0 x|) '' Set.Icc 0 L) (F * L) ∧
    IsGreatest (Mo (pros L F (F / 2) (F / 2)) q0 '' Set.Icc 0 L) (F * L / 4) ∧ F * L / 4 ≠ F * L := by
  have := mul_pos hF hL
  exact ⟨konz_max hF.le hL, pros_max hF.le hL, fun e => by linarith⟩
example := n_fl (F := 5) (L := 150) (by norm_num) (by norm_num)
/-- Povzetek: konzola in prostoležeči nosilec.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#pov-nosilca
besedilo: »Konzola s silo na koncu: $T = F$, $M_\mathrm{max} = FL$ ob vpetju. Prostoležeči nosilec s silo na sredini: $T = \pm F/2$, $M_\mathrm{max} = FL/4$ pod silo.« -/
theorem pov_nosilca {F L : ℝ} (hF : 0 < F) (hL : 0 < L) : (∀ a, 0 < a → |T (konz F) q0 a| = F) ∧
    IsGreatest ((fun x => |Mo (konz F) q0 x|) '' Set.Icc 0 L) (F * L) ∧ |Mo (konz F) q0 L| = F * L ∧
    (∀ x, 0 < x → x ≤ L / 2 → T (pros L F (F / 2) (F / 2)) q0 x = F / 2) ∧ (∀ x, L / 2 < x → x ≤ L → T (pros L F (F / 2) (F / 2)) q0 x = -(F / 2)) ∧
    IsGreatest (Mo (pros L F (F / 2) (F / 2)) q0 '' Set.Icc 0 L) (F * L / 4) ∧ Mo (pros L F (F / 2) (F / 2)) q0 (L / 2) = F * L / 4 :=
  ⟨fun _ ha => (konzola hF ha).1, konz_max hF.le hL, (konzola hF hL).2.1, fun _ h1 h2 => ((pros_TM F hL).1 h1 h2).1,
    fun _ h1 h2 => by rw [((pros_TM F hL).2.1 h1 h2).1]; ring, pros_max hF.le hL, (tabela_levo hL).2⟩
example := (pov_nosilca (F := 5) (L := 2) (by norm_num) (by norm_num)).1 1 one_pos
example := (pov_nosilca (F := 5) (L := 2) (by norm_num) (by norm_num)).2.2.2.1 1 one_pos (by norm_num)
example := (pov_nosilca (F := 5) (L := 2) (by norm_num) (by norm_num)).2.2.2.2.1 2 (by norm_num) le_rfl
/-- Povzetek: dM/dx = T in vrh (največja vrednost) momenta pri prehodu T iz + v −; pri prehodu iz − v + je najmanjša vrednost (`ekstrem`).
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#pov-vrh
besedilo: »$\dfrac{\mathrm{d}M}{\mathrm{d}x} = T$: moment ima vrh, kjer $T$ zamenja predznak.« -/
theorem pov_vrh (s : List (ℝ × ℝ)) {q : ℝ → ℝ} (hq : Continuous q) {a c b : ℝ} (h1 : a < c) (h2 : c < b) (hs : ∀ p ∈ s, p.1 ≤ a ∨ p.1 = c ∨ b ≤ p.1)
    (hl : ∀ x ∈ Set.Ioo a c, 0 < T s q x) (hr : ∀ x ∈ Set.Ioo c b, T s q x < 0) :
    (∀ x, (∀ p ∈ s, p.1 ≠ x) → HasDerivAt (Mo s q) (T s q x) x) ∧ ∀ x ∈ Set.Icc a b, x ≠ c → Mo s q x < Mo s q c :=
  ⟨fun _ h => (zvezi s hq h).2, (ekstrem s hq h1 h2 hs).1 hl hr⟩
example := (pov_vrh (pros 2 6 (6 / 2) (6 / 2)) (q := q0) continuous_const (a := 0) (c := 1) (b := 2) (by norm_num) (by norm_num) ex_e.1 ex_e.2.1 ex_e.2.2).2 2
  ⟨by norm_num, by norm_num⟩ (by norm_num)
/-- Povzetek: napetost pri upogibu preseka s težiščem na z = 0; največja |σ| na preseku je M/W.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#pov-napetost
besedilo: »Upogibna napetost: $\sigma = My/I$, linearno po višini, nič na nevtralni osi; $\sigma_\mathrm{max} = M/W$.« -/
theorem pov_napetost {S : Set (ℝ × ℝ)} (h : Lik S) {E ρ m c e : ℝ} {ε σ : ℝ × ℝ → ℝ} (hE : 0 < E) (hρ : ρ ≠ 0) (hm : 0 ≤ m) (u : Upogib S E ρ m c ε σ)
    (hz : zT S = 0) (he : Skrajna S e) : (∀ p, σ p = m * (p.2 - c) / Iy S c) ∧ (∀ p, p.2 = c → σ p = 0) ∧ ∀ s, IsGreatest ((fun p => |σ p|) '' S) s ↔ s = m / W S e := by
  have n := navier h hE hρ u
  have k := n.2.2.2.2.2.2
  have c0 : c = 0 := n.2.2.1.trans hz
  refine ⟨k, fun p hp => by rw [k, hp]; simp, fun s => ?_⟩
  rw [← najv h hm he, Najv, show (fun p => |σ p|) = fun p : ℝ × ℝ => |m * p.2 / Iy S 0| from funext fun p => by rw [k, c0, sub_zero]]
example := (pov_napetost (prL one_pos one_pos) one_pos one_ne_zero (prI one_pos one_pos) (pr_ex one_pos one_pos) (prZ one_pos one_pos) (prS one_pos one_pos)).2.1 (1, 0) rfl
/-- Povzetek: W pravokotnika, kroga, cevi.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#pov-w
besedilo: »Pravokotnik: $W = bh^2/6$; krog: $W = \pi d^3/32$; cev: $W = \pi(D^4 - d^4)/(32D)$.« -/
theorem pov_w {b h d D : ℝ} (hb : 0 < b) (hh : 0 < h) (hd : 0 < d) (hD : d < D) :
    W (Pr b h) (h / 2) = b * h ^ 2 / 6 ∧ W (Cev 0 d) (d / 2) = π * d ^ 3 / 32 ∧ W (Cev d D) (D / 2) = π * (D ^ 4 - d ^ 4) / (32 * D) :=
  ⟨(pr hb hh).2.2.2.2.2, (krog_cev le_rfl hd).1, (cev hd.le hD).2.2.2.2.2⟩
example := pov_w (b := 4) (h := 5) (d := 18) (D := 30) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Za izpit -/
/-- Zvezi z dokazom iz elementa; pod točkovno silo p.2 (navzgor) ima T skok p.2: tik desno je večja za p.2 kot tik levo.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#izp-zvezi
besedilo: »diferencialni zvezi $\mathrm{d}T/\mathrm{d}x = -q$ in $\mathrm{d}M/\mathrm{d}x = T$ s pogojem (odsek brez točkovnih obremenitev) in dokaz iz ravnovesja elementa; kaj se zgodi pod točkovno silo;« -/
theorem izp_zvezi (F : ℝ) (s : List (ℝ × ℝ)) {q : ℝ → ℝ} (hq : Continuous q) {x : ℝ} (h : ∀ p ∈ s, p.1 ≠ x) :
    (HasDerivAt (T s q) (-q x) x ∧ HasDerivAt (Mo s q) (T s q x) x) ∧ (∀ y ≤ x, T ((x, F) :: s) q y = T s q y) ∧ (∀ y > x, T ((x, F) :: s) q y = T s q y + F) ∧
    Continuous (Mo ((x, F) :: s) q) := by
  refine ⟨zvezi s hq h, fun y hy => ?_, fun y hy => ?_, Mo_zv _ hq⟩
  · simp [T, not_lt.2 hy]
  · have : x < y := hy
    simp [T, this]; ring
example := (izp_zvezi (-6) (konz 5) (q := fun t => t) continuous_id (x := 1) (konz_ne 5 one_pos)).2.1 1 le_rfl
example := (izp_zvezi (-6) (konz 5) (q := fun t => t) continuous_id (x := 1) (konz_ne 5 one_pos)).2.2.1 2 (by norm_num)
/-- Navierova enačba in nevtralna os.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#izp-navier
besedilo: »Navierovo enačbo $\sigma = My/I$ z vsemi predpostavkami in dokaz, da nevtralna os poteka skozi težišče;« -/
theorem izp_navier {S : Set (ℝ × ℝ)} (h : Lik S) {E ρ m c : ℝ} {ε σ : ℝ × ℝ → ℝ} (hE : 0 < E) (hρ : ρ ≠ 0) (u : Upogib S E ρ m c ε σ) :
    c = zT S ∧ ∀ p, σ p = m * (p.2 - c) / Iy S c := ⟨(navier h hE hρ u).2.2.1, (navier h hE hρ u).2.2.2.2.2.2⟩
example := izp_navier (prL one_pos one_pos) one_pos one_ne_zero (pr_ex one_pos one_pos)
/-- I in W pravokotnika, W kroga in cevi.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#izp-w
besedilo: »izpeljavo $I = bh^3/12$ in $W = bh^2/6$ za pravokotnik ter $W$ za krog in cev;« -/
theorem izp_w {b h d D : ℝ} (hb : 0 < b) (hh : 0 < h) (hd : 0 < d) (hD : d < D) : (∫ p in Pr b h, (p.2 - 0) ^ 2 = b * h ^ 3 / 12) ∧
    W (Pr b h) (h / 2) = b * h ^ 2 / 6 ∧ W (Cev 0 d) (d / 2) = π * d ^ 3 / 32 ∧ W (Cev d D) (D / 2) = π * (D ^ 4 - d ^ 4) / (32 * D) :=
  ⟨(pr hb hh).2.2.2.1, pov_w hb hh hd hD⟩
example := izp_w (b := 4) (h := 5) (d := 18) (D := 30) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- Pogoj dimenzioniranja: v nobenem vlaknu nobenega prereza napetost ne preseže σ_dop natanko tedaj, ko je M_max/W ≤ σ_dop.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#izp-pogoj
besedilo: »pogoj $M_\mathrm{max}/W \le \sigma_\mathrm{dop}$.« -/
theorem izp_pogoj {S : Set (ℝ × ℝ)} (h : Lik S) {e L Mm sd : ℝ} {f : ℝ → ℝ} (he : Skrajna S e) (hf : IsGreatest ((fun x => |f x|) '' Set.Icc 0 L) Mm) :
    (∀ x ∈ Set.Icc 0 L, ∀ p ∈ S, |f x * p.2 / Iy S 0| ≤ sd) ↔ Mm / W S e ≤ sd := by
  have hI := Iy_poz h 0
  have r : ∀ x (p : ℝ × ℝ), |f x * p.2 / Iy S 0| = |f x| * |p.2| / Iy S 0 := fun x p => by rw [abs_div, abs_mul, abs_of_pos hI]
  have w : Mm / W S e = Mm * e / Iy S 0 := by rw [W]; field_simp
  obtain ⟨⟨x, hx, e1⟩, u1⟩ := hf
  obtain ⟨⟨p, hp, e2⟩, u2⟩ := he
  simp only [] at e1 e2
  rw [w]
  constructor
  · intro k; have := k x hx p hp; rwa [r, e1, e2] at this
  · intro k y hy t ht
    rw [r]
    refine le_trans ?_ k
    have a : |f y| ≤ Mm := u1 ⟨y, hy, rfl⟩
    have b : |t.2| ≤ e := u2 ⟨t, ht, rfl⟩
    have := (abs_nonneg (f y)).trans a
    gcongr
example := izp_pogoj (prL (b := 30) (h := 2) (by norm_num) (by norm_num)) (sd := 40) (prS (by norm_num) (by norm_num))
  (konz_max (F := 5) (L := 150) (by norm_num) (by norm_num))

/-! ## Naloga 1: lesen nosilec -/
/-- Podpori v 0 in 4, sila 6 v x = 1; zvezna obremenitev 3 (m, kN). -/ def les (A B : ℝ) : List (ℝ × ℝ) := [(0, A), (1, -6), (4, B)]
/-- pomozno -/ theorem les_r {A B : ℝ} : Ravno (les A B) (fun _ => 3) 4 ↔ A = 10.5 ∧ B = 7.5 := by
  rw [Ravno_c]
  simp only [les, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  constructor
  · rintro ⟨h1, h2⟩; constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; norm_num
/-- pomozno -/ theorem les_TM {x : ℝ} : (0 < x → x ≤ 1 → T (les 10.5 7.5) (fun _ => 3) x = 10.5 - 3 * x ∧ Mo (les 10.5 7.5) (fun _ => 3) x = 10.5 * x - 3 * x ^ 2 / 2) ∧
    (1 < x → x ≤ 4 → T (les 10.5 7.5) (fun _ => 3) x = 1.5 - 3 * (x - 1) ∧ Mo (les 10.5 7.5) (fun _ => 3) x = 10.5 * x - 3 * x ^ 2 / 2 - 6 * (x - 1)) := by
  rw [T_c, Mo_c]
  refine ⟨fun h1 h2 => ?_, fun h1 h2 => ?_⟩
  · have h3 : ¬ (4 : ℝ) < x := by linarith
    simp only [les, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, h1, not_lt.2 h2, h3, ite_true, ite_false]; constructor <;> ring
  · have h3 : 0 < x := by linarith
    simp only [les, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, h1, not_lt.2 h2, h3, ite_true, ite_false]; norm_num; constructor <;> ring
/-- pomozno -/ theorem les_M : IsGreatest ((fun x => |Mo (les 10.5 7.5) (fun _ => 3) x|) '' Set.Icc 0 4) 9.375 ∧
    ∀ x ∈ Set.Icc (0 : ℝ) 4, x ≠ 1.5 → Mo (les 10.5 7.5) (fun _ => 3) x < 9.375 := by
  have z : Mo (les 10.5 7.5) (fun _ => 3) 0 = 0 := by rw [Mo_c]; norm_num [les]
  refine ⟨⟨⟨1.5, ⟨by norm_num, by norm_num⟩, ?_⟩, ?_⟩, fun x hx hne => ?_⟩
  · simp only []; rw [(les_TM.2 (by norm_num) (by norm_num)).2]; norm_num [abs_of_pos]
  · rintro _ ⟨x, hx, rfl⟩
    simp only []
    rcases hx.1.eq_or_lt with h | h
    · rw [← h, z]; norm_num
    · rcases le_or_gt x 1 with h1 | h1
      · rw [(les_TM.1 h h1).2, abs_le]; constructor <;> nlinarith
      · rw [(les_TM.2 h1 hx.2).2, abs_le]; constructor <;> nlinarith [sq_nonneg (x - 1.5), hx.2]
  · rcases hx.1.eq_or_lt with h | h
    · rw [← h, z]; norm_num
    · rcases le_or_gt x 1 with h1 | h1
      · rw [(les_TM.1 h h1).2]; nlinarith
      · rw [(les_TM.2 h1 hx.2).2]
        have : 0 < (x - 1.5) ^ 2 := sq_pos_of_ne_zero (sub_ne_zero.2 hne)
        nlinarith
/-- Reakciji iz ravnovesja momentov okoli A in ravnovesja sil.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#d1-1
besedilo: »Ravnovesje momentov okoli $A$: $4B = 3 \cdot 4 \cdot 2 + 6 \cdot 1 = 30$, zato $B = 7{,}5\,\mathrm{kN}$. Ravnovesje sil: $A = 12 + 6 - 7{,}5 = 10{,}5\,\mathrm{kN}$.« -/
theorem d1_1 {A B : ℝ} : (Ravno (les A B) (fun _ => 3) 4 ↔ 4 * B = 3 * 4 * 2 + 6 * 1 ∧ A = 12 + 6 - B) ∧ (3 * 4 * 2 + 6 * 1 : ℝ) = 30 ∧
    (Ravno (les A B) (fun _ => 3) 4 ↔ A = 10.5 ∧ B = 7.5) := by
  refine ⟨?_, by norm_num, les_r⟩
  rw [les_r]; constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith
/-- Prečna sila levo od točkovne sile in skok pod njo.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#d1-2
besedilo: »Na $0 < x < 1\,\mathrm{m}$: $T = 10{,}5 - 3x$, tik levo od sile $T = 7{,}5\,\mathrm{kN}$. Pod silo $T$ skoči za $6\,\mathrm{kN}$ na $1{,}5\,\mathrm{kN}$.« -/
theorem d1_2 : (∀ x, 0 < x → x < 1 → T (les 10.5 7.5) (fun _ => 3) x = 10.5 - 3 * x) ∧ T (les 10.5 7.5) (fun _ => 3) 1 = 7.5 ∧ (7.5 - 6 : ℝ) = 1.5 ∧
    Filter.Tendsto (T (les 10.5 7.5) (fun _ => 3)) (nhdsWithin 1 (Set.Ioi 1)) (nhds 1.5) := by
  refine ⟨fun x h1 h2 => (les_TM.1 h1 h2.le).1, by rw [(les_TM.1 one_pos le_rfl).1]; norm_num, by norm_num, ?_⟩
  have c : Filter.Tendsto (fun x : ℝ => 1.5 - 3 * (x - 1)) (nhdsWithin 1 (Set.Ioi 1)) (nhds 1.5) := by
    have : Continuous fun x : ℝ => 1.5 - 3 * (x - 1) := by fun_prop
    simpa using (this.tendsto 1).mono_left nhdsWithin_le_nhds
  refine c.congr' ?_
  filter_upwards [Ioo_mem_nhdsGT (show (1 : ℝ) < 4 by norm_num)] with x hx
  exact ((les_TM.2 hx.1 hx.2.le).1).symm
example := d1_2.1 (1 / 2) (by norm_num) (by norm_num)
/-- Desno od sile, ničla prečne sile in maksimum momenta (strogo večji kot pod silo).
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#d1-3
besedilo: »Na $x > 1\,\mathrm{m}$: $T = 1{,}5 - 3(x - 1)$, kar je nič pri $x = 1{,}5\,\mathrm{m}$. Ker je $\mathrm{d}M/\mathrm{d}x = T$, ima moment tam maksimum: to je nevarni prerez (ne pod silo).« -/
theorem d1_3 : (∀ x, 1 < x → x < 4 → T (les 10.5 7.5) (fun _ => 3) x = 1.5 - 3 * (x - 1) ∧ (T (les 10.5 7.5) (fun _ => 3) x = 0 ↔ x = 1.5) ∧
      HasDerivAt (Mo (les 10.5 7.5) (fun _ => 3)) (T (les 10.5 7.5) (fun _ => 3) x) x) ∧
    (∀ x ∈ Set.Icc (0 : ℝ) 4, x ≠ 1.5 → Mo (les 10.5 7.5) (fun _ => 3) x < Mo (les 10.5 7.5) (fun _ => 3) 1.5) := by
  have m : Mo (les 10.5 7.5) (fun _ => 3) 1.5 = 9.375 := by rw [(les_TM.2 (by norm_num) (by norm_num)).2]; norm_num
  refine ⟨fun x h1 h2 => ⟨(les_TM.2 h1 h2.le).1, ?_, (zvezi _ continuous_const ?_).2⟩, by rw [m]; exact les_M.2⟩
  · rw [(les_TM.2 h1 h2.le).1]; constructor <;> intro h <;> linarith
  · simp only [les, List.mem_cons, List.not_mem_nil, or_false]
    rintro p (rfl | rfl | rfl)
    · exact (by linarith : (0 : ℝ) < x).ne
    · exact h1.ne
    · exact h2.ne'
example := d1_3.1 2 (by norm_num) (by norm_num)
/-- Največji moment in moment pod silo.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#d1-4
besedilo: »$M(1{,}5) = 10{,}5 \cdot 1{,}5 - 3 \cdot 1{,}5^2/2 - 6 \cdot 0{,}5 = 9{,}375\,\mathrm{kN\,m}$. Za primerjavo pod silo: $M(1) = 10{,}5 - 1{,}5 = 9\,\mathrm{kN\,m}$.« -/
theorem d1_4 : Mo (les 10.5 7.5) (fun _ => 3) 1.5 = 10.5 * 1.5 - 3 * 1.5 ^ 2 / 2 - 6 * 0.5 ∧ Mo (les 10.5 7.5) (fun _ => 3) 1.5 = 9.375 ∧
    Mo (les 10.5 7.5) (fun _ => 3) 1 = 10.5 - 1.5 ∧ (10.5 - 1.5 : ℝ) = 9 := by
  rw [(les_TM.2 (by norm_num) (by norm_num)).2, (les_TM.1 one_pos le_rfl).2]; norm_num
/-- Potrebni W pri σ_dop = 10 N/mm² (kN m → N mm: 10⁶).
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#d1-5
besedilo: »Potreben odpornostni moment: $W \ge M_\mathrm{max}/\sigma_\mathrm{dop} = 9{,}375 \cdot 10^6/10\,\mathrm{mm^3} = 937\,500\,\mathrm{mm^3}$.« -/
theorem d1_5 {S : Set (ℝ × ℝ)} {e s : ℝ} (h : Lik S) (he : Skrajna S e) (h0 : 0 < e) (hs : Najv S (9.375 * 10 ^ 6) s) :
    (s ≤ 10 ↔ 9.375 * 10 ^ 6 / 10 ≤ W S e) ∧ (9.375 * 10 ^ 6 / 10 : ℝ) = 937500 := by
  have w : 0 < W S e := div_pos (Iy_poz h 0) h0
  rw [najv h (by norm_num) he] at hs
  refine ⟨?_, by norm_num⟩
  rw [hs, div_le_iff₀ w, div_le_iff₀ (by norm_num), mul_comm (W S e)]
example := d1_5 (prL (b := 120) (h := 240) (by norm_num) (by norm_num)) (prS (by norm_num) (by norm_num)) (by norm_num)
  ((pr_n (by norm_num) (by norm_num) (by norm_num)).2 rfl)
/-- Pri h = 2b je W ≥ 937 500 natanko za b³ ≥ 1 406 250; za vse širine b' > 0 je to natanko b' ≥ b₀, torej sta b₀ in 2b₀ najmanjši širina in višina.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#d1-6
besedilo: »Pri $h = 2b$ je $W = b(2b)^2/6 = 2b^3/3$, zato $b^3 \ge 1{,}406 \cdot 10^6\,\mathrm{mm^3}$ in $b \ge 112{,}04\,\mathrm{mm}$, $h \ge 224{,}07\,\mathrm{mm}$.« -/
theorem d1_6 {b : ℝ} (hb : 0 < b) : W (Pr b (2 * b)) (2 * b / 2) = b * (2 * b) ^ 2 / 6 ∧ b * (2 * b) ^ 2 / 6 = 2 * b ^ 3 / 3 ∧
    (937500 ≤ W (Pr b (2 * b)) (2 * b / 2) ↔ 1406250 ≤ b ^ 3) ∧ |(1406250 : ℝ) - 1.406 * 10 ^ 6| < 0.0005 * 10 ^ 6 ∧
    ∃ b₀ : ℝ, |b₀ - 112.04| < 0.005 ∧ |2 * b₀ - 224.07| < 0.005 ∧ ∀ b' : ℝ, 0 < b' → (937500 ≤ W (Pr b' (2 * b')) (2 * b' / 2) ↔ b₀ ≤ b') := by
  have e : ∀ {b : ℝ}, 0 < b → W (Pr b (2 * b)) (2 * b / 2) = b * (2 * b) ^ 2 / 6 := fun hb => (pr hb (mul_pos two_pos hb)).2.2.2.2.2
  have q : ∀ {b : ℝ}, 0 < b → (937500 ≤ W (Pr b (2 * b)) (2 * b / 2) ↔ 1406250 ≤ b ^ 3) := fun hb => by
    rw [e hb]; constructor <;> intro h <;> nlinarith
  refine ⟨e hb, by ring, q hb, by norm_num [abs_lt], (1406250 : ℝ) ^ (1 / 3 : ℝ), ?_⟩
  have p : 0 < (1406250 : ℝ) ^ (1 / 3 : ℝ) := by positivity
  have c : ((1406250 : ℝ) ^ (1 / 3 : ℝ)) ^ 3 = 1406250 := by rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num)]; norm_num
  generalize (1406250 : ℝ) ^ (1 / 3 : ℝ) = r at *
  have h1 : 112.03505 < r := by
    by_contra k
    have := pow_le_pow_left₀ p.le (not_lt.1 k) 3
    norm_num at this; linarith
  have h2 : r < 112.0375 := by
    by_contra k
    have := pow_le_pow_left₀ (by norm_num) (not_lt.1 k) 3
    norm_num at this; linarith
  refine ⟨by rw [abs_lt]; constructor <;> linarith, by rw [abs_lt]; constructor <;> linarith, fun b' hb' => ?_⟩
  rw [q hb', ← c, pow_le_pow_iff_left₀ p.le hb'.le (by norm_num)]
example := d1_6 (b := 120) (by norm_num)
/-- Odgovor; presek 120 × 240 ustreza, 112 × 224 pa še ne.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#d1-7
besedilo: »Odgovor: $A = 10{,}5\,\mathrm{kN}$, $B = 7{,}5\,\mathrm{kN}$; nevarni prerez je $1{,}5\,\mathrm{m}$ od $A$, kjer je $M_\mathrm{max} = 9{,}375\,\mathrm{kN\,m}$; presek mora biti malo več kot $112 \times 224\,\mathrm{mm}$ (npr. $120 \times 240\,\mathrm{mm}$).« -/
theorem d1_7 : (∀ A B, Ravno (les A B) (fun _ => 3) 4 ↔ A = 10.5 ∧ B = 7.5) ∧ IsGreatest ((fun x => |Mo (les 10.5 7.5) (fun _ => 3) x|) '' Set.Icc 0 4) 9.375 ∧
    Mo (les 10.5 7.5) (fun _ => 3) 1.5 = 9.375 ∧ (∀ s, Najv (Pr 120 240) (9.375 * 10 ^ 6) s → s < 10) ∧ ∀ s, Najv (Pr 112 224) (9.375 * 10 ^ 6) s → 10 < s ∧ s < 10.01 := by
  refine ⟨fun A B => les_r, les_M.1, d1_4.2.1, fun s hs => ?_, fun s hs => ?_⟩ <;> rw [pr_n (by norm_num) (by norm_num) (by norm_num)] at hs <;> rw [hs] <;> norm_num
example := d1_7.2.2.2.1 _ ((pr_n (by norm_num) (by norm_num) (by norm_num)).2 rfl)
example := d1_7.2.2.2.2 _ ((pr_n (by norm_num) (by norm_num) (by norm_num)).2 rfl)

/-! ## Naloga 2: Navier in cev proti valju -/
/-- Raztezek in napetost vlakna.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#d2-2
besedilo: »Vlakno na razdalji $y$ od nevtralne plasti pri krivinskem polmeru $\rho$: $\varepsilon = y/\rho$, $\sigma = E y/\rho$.« -/
theorem d2_2 {S : Set (ℝ × ℝ)} {E ρ m c : ℝ} {ε σ : ℝ × ℝ → ℝ} (u : Upogib S E ρ m c ε σ) (p : ℝ × ℝ) : ε p = (p.2 - c) / ρ ∧ σ p = E * (p.2 - c) / ρ :=
  ⟨u.ravni p, by rw [u.hooke, u.ravni]; ring⟩
example := d2_2 (pr_ex one_pos one_pos) (0, 1)
/-- Nevtralna os gre skozi težišče.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#d2-3
besedilo: »Osne sile ni: $\int_A \sigma\,\mathrm{d}A = (E/\rho)\int_A y\,\mathrm{d}A = 0$. Statični moment preseka glede na nevtralno os je nič, torej gre os skozi težišče.« -/
theorem d2_3 {S : Set (ℝ × ℝ)} (h : Lik S) {E ρ m c : ℝ} {ε σ : ℝ × ℝ → ℝ} (hE : 0 < E) (hρ : ρ ≠ 0) (u : Upogib S E ρ m c ε σ) :
    (∫ p in S, σ p = E / ρ * ∫ p in S, (p.2 - c)) ∧ ∫ p in S, σ p = 0 ∧ ∫ p in S, (p.2 - c) = 0 ∧ c = zT S := by
  have n := navier h hE hρ u
  exact ⟨n.1, u.osna, n.2.1, n.2.2.1⟩
example := d2_3 (prL one_pos one_pos) one_pos one_ne_zero (pr_ex one_pos one_pos)
/-- Ravnovesje momentov.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#d2-4
besedilo: »Ravnovesje momentov: $M = \int_A \sigma y\,\mathrm{d}A = (E/\rho)\int_A y^2\,\mathrm{d}A = EI/\rho$, torej $E/\rho = M/I$ in $\sigma = My/I$.« -/
theorem d2_4 {S : Set (ℝ × ℝ)} (h : Lik S) {E ρ m c : ℝ} {ε σ : ℝ × ℝ → ℝ} (hE : 0 < E) (hρ : ρ ≠ 0) (u : Upogib S E ρ m c ε σ) :
    m = ∫ p in S, σ p * (p.2 - c) ∧ (∫ p in S, σ p * (p.2 - c) = E / ρ * ∫ p in S, (p.2 - c) ^ 2) ∧ m = E * Iy S c / ρ ∧ E / ρ = m / Iy S c ∧
    ∀ p, σ p = m * (p.2 - c) / Iy S c := by
  have n := navier h hE hρ u
  exact ⟨u.moment.symm, n.2.2.2.1, n.2.2.2.2.1, n.2.2.2.2.2.1, n.2.2.2.2.2.2⟩
example := d2_4 (prL one_pos one_pos) one_pos one_ne_zero (pr_ex one_pos one_pos)
/-- W cevi izražen s ploščino.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#d2-5
besedilo: »Cev: $A = \pi(D^2 - d^2)/4$ in $W_\mathrm{cev} = \pi(D^2 - d^2)(D^2 + d^2)/(32D) = A\,(D^2 + d^2)/(8D)$.« -/
theorem d2_5 {d D : ℝ} (hd : 0 ≤ d) (hD : d < D) : mom 0 0 (Cev d D) = π * (D ^ 2 - d ^ 2) / 4 ∧
    W (Cev d D) (D / 2) = π * (D ^ 2 - d ^ 2) * (D ^ 2 + d ^ 2) / (32 * D) ∧ W (Cev d D) (D / 2) = mom 0 0 (Cev d D) * (D ^ 2 + d ^ 2) / (8 * D) := by
  have : D ≠ 0 := by linarith
  rw [(cev hd hD).2.1, (cev hd hD).2.2.2.2.2]
  exact ⟨by ring, by ring, by field_simp; ring⟩
example := d2_5 (d := 18) (D := 30) (by norm_num) (by norm_num)
/-- Poln valj z enako ploščino.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#d2-6
besedilo: »Poln valj z enako ploščino ima $d_\mathrm{v}^2 = D^2 - d^2$ in $W_\mathrm{valj} = \pi d_\mathrm{v}^3/32 = A\,d_\mathrm{v}/8$.« -/
theorem d2_6 {d D v : ℝ} (hd : 0 ≤ d) (hD : d < D) (hv : 0 < v) : (mom 0 0 (Cev 0 v) = mom 0 0 (Cev d D) ↔ v ^ 2 = D ^ 2 - d ^ 2) ∧
    W (Cev 0 v) (v / 2) = π * v ^ 3 / 32 ∧ W (Cev 0 v) (v / 2) = mom 0 0 (Cev 0 v) * v / 8 := by
  have hp := pi_pos
  rw [(krog_cev le_rfl hv).1, (cev hd hD).2.1, (cev le_rfl hv).2.1, mul_right_inj' (by positivity)]
  exact ⟨by norm_num, rfl, by ring⟩
example := d2_6 (d := 18) (D := 30) (v := 24) (by norm_num) (by norm_num) (by norm_num)
/-- pomozno -/ theorem raz {d D v : ℝ} (hd : 0 < d) (hD : d < D) (hv : 0 < v) (h : mom 0 0 (Cev 0 v) = mom 0 0 (Cev d D)) :
    W (Cev d D) (D / 2) / W (Cev 0 v) (v / 2) = (D ^ 2 + d ^ 2) / (D * v) ∧ v < D ∧ D ^ 2 < D ^ 2 + d ^ 2 ∧ 1 < (D ^ 2 + d ^ 2) / (D * v) := by
  have e := (d2_6 hd.le hD hv).1.1 h
  have hA := (cev hd.le hD).1.ploscina
  have h0 : 0 < D := hd.trans hD
  have h2 : v < D := by nlinarith
  have h3 : 0 < d ^ 2 := by positivity
  refine ⟨?_, h2, by linarith, ?_⟩
  · rw [(d2_5 hd.le hD).2.2, (d2_6 hd.le hD hv).2.2, h]; field_simp
  · rw [one_lt_div (by positivity)]; nlinarith
/-- Razmerje odpornostnih momentov cevi in valja enake ploščine.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#d2-7
besedilo: »Razmerje: $W_\mathrm{cev}/W_\mathrm{valj} = (D^2 + d^2)/(D\,d_\mathrm{v})$. Ker je $d_\mathrm{v} < D$ in $D^2 + d^2 > D^2$, je razmerje večje od $1$.« -/
theorem d2_7 {d D v : ℝ} (hd : 0 < d) (hD : d < D) (hv : 0 < v) (h : mom 0 0 (Cev 0 v) = mom 0 0 (Cev d D)) :
    W (Cev d D) (D / 2) / W (Cev 0 v) (v / 2) = (D ^ 2 + d ^ 2) / (D * v) ∧ v < D ∧ D ^ 2 < D ^ 2 + d ^ 2 ∧ 1 < (D ^ 2 + d ^ 2) / (D * v) := raz hd hD hv h
/-- pomozno -/ theorem k24 : mom 0 0 (Cev 0 24) = mom 0 0 (Cev 18 30) := by rw [kost.1, kost.2.2.1]
example := d2_7 (by norm_num) (by norm_num) (by norm_num) k24
/-- Odgovor.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#d2-8
besedilo: »Odgovor: da, pri $d > 0$ ima cev vedno večji $W$ kot poln valj enake ploščine; za stegnenico ($D = 30$, $d = 18$, $d_\mathrm{v} = 24\,\mathrm{mm}$) je razmerje $1224/720 = 1{,}7$.« -/
theorem d2_8 : (∀ d D v : ℝ, 0 < d → d < D → 0 < v → mom 0 0 (Cev 0 v) = mom 0 0 (Cev d D) → W (Cev 0 v) (v / 2) < W (Cev d D) (D / 2)) ∧
    W (Cev 18 30) (30 / 2) / W (Cev 0 24) (24 / 2) = 1224 / 720 ∧ (1224 / 720 : ℝ) = 1.7 := by
  refine ⟨fun d D v hd hD hv h => ?_, by rw [(raz (by norm_num) (by norm_num) (by norm_num) k24).1]; norm_num, by norm_num⟩
  have r := raz hd hD hv h
  have w : 0 < W (Cev 0 v) (v / 2) := div_pos (Iy_poz (cev le_rfl hv).1 0) (by linarith)
  rw [← r.1, one_lt_div w] at r
  exact r.2.2.2
example := d2_8.1 18 30 24 (by norm_num) (by norm_num) (by norm_num) k24

/-! ## Drugače -/
/-- Mostiček: višina 5 namesto 4 pri isti širini; dodaten milimeter v širino (4 → 5) bi dal le faktor 5/4.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#zgodba-visina
besedilo: »Z višino $5\,\mathrm{mm}$ namesto $4\,\mathrm{mm}$ se $W$ poveča za faktor $(5/4)^2 \approx 1{,}56$, napetost pa pade za približno tretjino. En milimeter več v širino bi dal le faktor $5/4$.« -/
theorem zgodba_visina {b m s s' : ℝ} (hb : 0 < b) (hm : 0 < m) (h1 : Najv (Pr b 4) m s) (h2 : Najv (Pr b 5) m s') :
    W (Pr b 5) (5 / 2) = (5 / 4) ^ 2 * W (Pr b 4) (4 / 2) ∧ |((5 / 4) ^ 2 : ℝ) - 1.56| < 0.005 ∧ (0.3 * s < s - s' ∧ s - s' < 0.4 * s) ∧
    ∀ h : ℝ, 0 < h → W (Pr 5 h) (h / 2) = 5 / 4 * W (Pr 4 h) (h / 2) := by
  rw [pr_n hb (by norm_num) hm.le] at h1 h2
  have e : s' = 0.64 * s := by rw [h1, h2]; field_simp; norm_num
  have p : 0 < s := by rw [h1]; positivity
  refine ⟨?_, by norm_num [abs_lt], by rw [e]; constructor <;> linarith, fun h hh => ?_⟩
  · rw [(pr hb (by norm_num)).2.2.2.2.2, (pr hb (by norm_num)).2.2.2.2.2]; ring
  · rw [(pr (by norm_num) hh).2.2.2.2.2, (pr (by norm_num) hh).2.2.2.2.2]; ring
example := (zgodba_visina (b := 4) (m := 1500) (by norm_num) (by norm_num) ((pr_n (by norm_num) (by norm_num) (by norm_num)).2 rfl)
  ((pr_n (by norm_num) (by norm_num) (by norm_num)).2 rfl)).2.2.2 5 (by norm_num)
/-- Potek momenta ročice v N mm.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#k-2
besedilo: »**Potek $M$:** linearno od $0$ pod monitorjem do $M_\mathrm{max} = 80 \cdot 500\,\mathrm{N\,mm} = 40\,000\,\mathrm{N\,mm}$ ob steni.« -/
theorem k_2 : Mo (konz 80) q0 0 = 0 ∧ (∀ a, 0 < a → |Mo (konz 80) q0 a| = 80 * a) ∧ IsGreatest ((fun x => |Mo (konz 80) q0 x|) '' Set.Icc 0 500) (80 * 500) ∧
    (80 * 500 : ℝ) = 40000 := ⟨konz_0 80, fun _ ha => (konzola (by norm_num) ha).2.1, konz_max (by norm_num) (by norm_num), by norm_num⟩
example := k_2.2.1 500 (by norm_num)
/-- Pokončen presek.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#k-3
besedilo: »**Pokončen presek** ($b = 10\,\mathrm{mm}$, $h = 30\,\mathrm{mm}$): $W = \dfrac{10 \cdot 30^2}{6}\,\mathrm{mm^3} = 1500\,\mathrm{mm^3}$.« -/
theorem k_3 : W (Pr 10 30) (30 / 2) = 10 * 30 ^ 2 / 6 ∧ W (Pr 10 30) (30 / 2) = 1500 := by rw [(pr (by norm_num) (by norm_num)).2.2.2.2.2]; norm_num
/-- Napetost pokončnega preseka.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#k-4
besedilo: »**Napetost:** $\sigma_\mathrm{max} = \dfrac{40\,000}{1500}\,\mathrm{MPa} \approx 26{,}7\,\mathrm{MPa}$.« -/
theorem k_4 (s : ℝ) (h : Najv (Pr 10 30) 40000 s) : s = 40000 / 1500 ∧ |s - 26.7| < 0.05 := by
  rw [pr_n (by norm_num) (by norm_num) (by norm_num)] at h; rw [h]; norm_num [abs_lt]
example := k_4 _ ((pr_n (by norm_num) (by norm_num) (by norm_num)).2 rfl)
/-- Položen presek.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#k-5
besedilo: »**Položen presek** ($b = 30\,\mathrm{mm}$, $h = 10\,\mathrm{mm}$): $W = \dfrac{30 \cdot 10^2}{6}\,\mathrm{mm^3} = 500\,\mathrm{mm^3}$, $\sigma_\mathrm{max} = 80\,\mathrm{MPa}$.« -/
theorem k_5 : W (Pr 30 10) (10 / 2) = 30 * 10 ^ 2 / 6 ∧ W (Pr 30 10) (10 / 2) = 500 ∧ ∀ s, Najv (Pr 30 10) 40000 s ↔ s = 80 := by
  rw [(pr (by norm_num) (by norm_num)).2.2.2.2.2]
  exact ⟨rfl, by norm_num, fun s => by rw [pr_n (by norm_num) (by norm_num) (by norm_num)]; norm_num⟩
/-- Primerjava pri enaki ploščini.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#k-6
besedilo: »**Primerjava:** enaka masa, a položen presek ima trikrat večjo napetost.« -/
theorem k_6 {s s' : ℝ} (h : Najv (Pr 10 30) 40000 s) (h' : Najv (Pr 30 10) 40000 s') : mom 0 0 (Pr 10 30) = mom 0 0 (Pr 30 10) ∧ s' = 3 * s := by
  rw [(pr (by norm_num) (by norm_num)).2.1, (pr (by norm_num) (by norm_num)).2.1, (k_4 s h).1, (k_5.2.2 s').1 h']; norm_num
example := k_6 ((pr_n (by norm_num) (by norm_num) (by norm_num)).2 rfl) ((pr_n (by norm_num) (by norm_num) (by norm_num)).2 rfl)
/-- Tritočkovni preskus: prostoležeči nosilec s silo na sredini.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#preskus
besedilo: »iz sile ob porušitvi izračunamo upogibno trdnost $\sigma = M/W = 3FL/(2bh^2)$.« -/
theorem preskus {F L b h m s : ℝ} (hF : 0 < F) (hL : 0 < L) (hb : 0 < b) (hh : 0 < h) (hm : IsGreatest (Mo (pros L F (F / 2) (F / 2)) q0 '' Set.Icc 0 L) m)
    (hs : Najv (Pr b h) m s) : s = m / W (Pr b h) (h / 2) ∧ s = 3 * F * L / (2 * b * h ^ 2) := by
  have e := hm.unique (pros_max hF.le hL)
  have p : 0 ≤ m := by rw [e]; positivity
  have k := (p2_formula hF hL hb hh).2.2 m s p |>.1 hs
  exact ⟨k, by rw [k, (pr hb hh).2.2.2.2.2, e]; field_simp; ring⟩
example := preskus (F := 300) (L := 20) (b := 4) (h := 5) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (pros_max (by norm_num) (by norm_num))
  ((pr_n (by norm_num) (by norm_num) (by norm_num)).2 rfl)
/-- Steinerjev izrek.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#steiner
besedilo: »Za os, vzporedno s težiščno na razdalji $e$, je $I = I_T + A e^2$. Tako sestavimo $I$ profila I iz pasnic in stojine.« -/
theorem steiner {S U : Set (ℝ × ℝ)} (h : Lik S) (hU : Lik U) (hd : MeasureTheory.AEDisjoint MeasureTheory.volume S U) {e c : ℝ} (he : |c - zT S| = e) :
    Iy S c = Iy S (zT S) + mom 0 0 S * e ^ 2 ∧ Iy (S ∪ U) c = Iy S c + Iy U c := by
  have k : mom 0 1 S = zT S * mom 0 0 S := (div_mul_cancel₀ _ h.ploscina.ne').symm
  refine ⟨by rw [← he, sq_abs, Iy_mom h.omejen, Iy_mom h.omejen, k]; ring, ?_⟩
  rw [Iy_mom (h.omejen.union hU.omejen), Iy_mom h.omejen, Iy_mom hU.omejen, mom_unija 0 2 hd hU.merljiv h.omejen hU.omejen,
    mom_unija 0 1 hd hU.merljiv h.omejen hU.omejen, mom_unija 0 0 hd hU.merljiv h.omejen hU.omejen]; ring
/-- pomozno -/ theorem st_ex : Lik (prav 0 1 0 1) ∧ Lik (prav 0 1 1 2) ∧ MeasureTheory.AEDisjoint MeasureTheory.volume (prav 0 1 0 1) (prav 0 1 1 2) := by
  refine ⟨⟨prav_merljiv _ _ _ _, prav_omejen _ _ _ _, ?_⟩, ⟨prav_merljiv _ _ _ _, prav_omejen _ _ _ _, ?_⟩, prav_loceno (by norm_num)⟩ <;>
    rw [mom_prav 0 0 (by norm_num) (by norm_num)] <;> norm_num
example := steiner st_ex.1 st_ex.2.1 st_ex.2.2 (c := 1) rfl
/-- Pravokotnik z enojnim integralom po trakovih in krog.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#bolj-pravokotnik
besedilo: »**Pravokotnik.** $I = \displaystyle\int_{-h/2}^{h/2} y^2\,b\,\mathrm{d}y = \dfrac{b h^3}{12}$, zato $W = \dfrac{I}{h/2} = \dfrac{b h^2}{6}$. Za krog enak račun da $I = \pi d^4/64$ in $W = \pi d^3/32$.« -/
theorem bolj_pravokotnik {b h d : ℝ} (hb : 0 < b) (hh : 0 < h) (hd : 0 < d) : Iy (Pr b h) 0 = ∫ y in -(h / 2)..h / 2, y ^ 2 * b ∧
    ∫ y in -(h / 2)..h / 2, y ^ 2 * b = b * h ^ 3 / 12 ∧ W (Pr b h) (h / 2) = Iy (Pr b h) 0 / (h / 2) ∧ W (Pr b h) (h / 2) = b * h ^ 2 / 6 ∧
    Iy (Cev 0 d) 0 = π * d ^ 4 / 64 ∧ W (Cev 0 d) (d / 2) = π * d ^ 3 / 32 := by
  have e : ∫ y in -(h / 2)..h / 2, y ^ 2 * b = b * h ^ 3 / 12 := by rw [intervalIntegral.integral_mul_const, integral_pow]; norm_num; ring
  refine ⟨by rw [e]; exact (pr hb hh).2.2.2.1, e, rfl, (pr hb hh).2.2.2.2.2, by rw [(cev le_rfl hd).2.2.2.1]; ring, (krog_cev le_rfl hd).1⟩
example := bolj_pravokotnik (b := 30) (h := 2) (d := 24) (by norm_num) (by norm_num) (by norm_num)

/-! ## Preveri se -/
/-- pomozno – štirje preseki s površino 400 -/
theorem stirje {d : ℝ} (hd : 0 < d) (hA : mom 0 0 (Cev 0 d) = 400) : mom 0 0 (Pr 10 40) = 400 ∧ mom 0 0 (Pr 20 20) = 400 ∧ mom 0 0 (Pr 40 10) = 400 ∧
    W (Pr 10 40) (40 / 2) = 8000 / 3 ∧ W (Pr 20 20) (20 / 2) = 4000 / 3 ∧ W (Pr 40 10) (10 / 2) = 2000 / 3 ∧ W (Cev 0 d) (d / 2) = 50 * d ∧
    |W (Cev 0 d) (d / 2) - 1128| < 0.5 := by
  have hp := pi_meji
  have e : W (Cev 0 d) (d / 2) = 50 * d := by rw [(d2_6 (d := 0) (D := 1) le_rfl one_pos hd).2.2, hA]; ring
  have k := hA
  rw [(cev le_rfl hd).2.1] at k
  have h1 : 22.56 < d := by
    by_contra h
    have : d ^ 2 ≤ 22.56 ^ 2 := pow_le_pow_left₀ hd.le (not_lt.1 h) 2
    nlinarith
  have h2 : d < 22.569 := by
    by_contra h
    have : 22.569 ^ 2 ≤ d ^ 2 := pow_le_pow_left₀ (by norm_num) (not_lt.1 h) 2
    nlinarith
  rw [e, (pr (by norm_num) (by norm_num)).2.1, (pr (by norm_num) (by norm_num)).2.1, (pr (by norm_num) (by norm_num)).2.1,
    (pr (by norm_num) (by norm_num)).2.2.2.2.2, (pr (by norm_num) (by norm_num)).2.2.2.2.2, (pr (by norm_num) (by norm_num)).2.2.2.2.2]
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, rfl, by rw [abs_lt]; constructor <;> linarith⟩
/-- pomozno – premer kroga s ploščino 400 -/
theorem krog400 : 0 < √(1600 / π) ∧ mom 0 0 (Cev 0 √(1600 / π)) = 400 := by
  have hp := pi_pos
  have h : 0 < √(1600 / π) := by positivity
  refine ⟨h, ?_⟩
  rw [(cev le_rfl h).2.1, Real.sq_sqrt (by positivity)]; field_simp; norm_num
/-- Enaka površina, različen W.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#kviz-povrsina
besedilo: »To bi veljalo za $\sigma = F/A$. Pri upogibu odloča $W$, ki je odvisen od oblike.« -/
theorem kviz_povrsina : mom 0 0 (Pr 10 40) = mom 0 0 (Pr 40 10) ∧ W (Pr 10 40) (40 / 2) ≠ W (Pr 40 10) (10 / 2) := by
  have h := stirje krog400.1 krog400.2
  rw [h.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2.2.1]; norm_num
/-- Krog ima manjši W od kvadrata in pokončnega preseka.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#kviz-krog
besedilo: »Krog ni najboljši« -/
theorem kviz_krog {d : ℝ} (hd : 0 < d) (hA : mom 0 0 (Cev 0 d) = 400) : W (Cev 0 d) (d / 2) < W (Pr 20 20) (20 / 2) ∧ W (Pr 20 20) (20 / 2) < W (Pr 10 40) (40 / 2) := by
  have h := stirje hd hA
  have k := abs_lt.1 h.2.2.2.2.2.2.2
  rw [h.2.2.2.1, h.2.2.2.2.1]; constructor <;> linarith
example := kviz_krog krog400.1 krog400.2
/-- Položen presek je najšibkejši od štirih.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#kviz-polozen
besedilo: »Širina šteje le linearno, višina s kvadratom. Položen presek je najšibkejši.« -/
theorem kviz_polozen {d : ℝ} (hd : 0 < d) (hA : mom 0 0 (Cev 0 d) = 400) : (∀ b h k : ℝ, 0 < b → 0 < h → 0 < k →
      W (Pr (k * b) h) (h / 2) = k * W (Pr b h) (h / 2) ∧ W (Pr b (k * h)) (k * h / 2) = k ^ 2 * W (Pr b h) (h / 2)) ∧
    W (Pr 40 10) (10 / 2) < W (Cev 0 d) (d / 2) ∧ W (Pr 40 10) (10 / 2) < W (Pr 20 20) (20 / 2) ∧ W (Pr 40 10) (10 / 2) < W (Pr 10 40) (40 / 2) := by
  have h := stirje hd hA
  have k := abs_lt.1 h.2.2.2.2.2.2.2
  refine ⟨fun b h k hb hh hk => ⟨(na_robu.2.2.2.2 b h k hb hh hk).2, (na_robu.2.2.2.2 b h k hb hh hk).1⟩, ?_⟩
  rw [h.2.2.2.1, h.2.2.2.2.1, h.2.2.2.2.2.1]; refine ⟨?_, ?_, ?_⟩ <;> linarith
example := (kviz_polozen krog400.1 krog400.2).1 1 1 2 one_pos one_pos two_pos
/-- Štirje odpornostni momenti in vrstni red; večji W da manjšo napetost.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#kviz-stirje
besedilo: »$W$: pokončen $2667\,\mathrm{mm^3}$, kvadrat $1333\,\mathrm{mm^3}$, krog $1128\,\mathrm{mm^3}$, položen $667\,\mathrm{mm^3}$. Večji $W$ pomeni manjšo napetost.« -/
theorem kviz_stirje {d : ℝ} (hd : 0 < d) (hA : mom 0 0 (Cev 0 d) = 400) : |W (Pr 10 40) (40 / 2) - 2667| < 0.5 ∧ |W (Pr 20 20) (20 / 2) - 1333| < 0.5 ∧
    |W (Cev 0 d) (d / 2) - 1128| < 0.5 ∧ |W (Pr 40 10) (10 / 2) - 667| < 0.5 ∧ ∀ m w w' : ℝ, 0 < m → 0 < w → w < w' → m / w' < m / w := by
  have h := stirje hd hA
  refine ⟨by rw [h.2.2.2.1]; norm_num [abs_lt], by rw [h.2.2.2.2.1]; norm_num [abs_lt], h.2.2.2.2.2.2.2, by rw [h.2.2.2.2.2.1]; norm_num [abs_lt],
    fun m w w' hm hw hl => div_lt_div_of_pos_left hm hw hl⟩
example := (kviz_stirje krog400.1 krog400.2).2.2.2.2 1 1 2 one_pos one_pos one_lt_two
/-- F/A bi dalo polovico, upogib da četrtino: W je sorazmeren s h².
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#kviz-pol
besedilo: »To je sklepanje po $F/A$. Pri upogibu je $W \propto h^2$.« -/
theorem kviz_pol {F b h : ℝ} (hb : 0 < b) (hh : 0 < h) : F / mom 0 0 (Pr b (2 * h)) = F / mom 0 0 (Pr b h) / 2 ∧ W (Pr b h) (h / 2) = b / 6 * h ^ 2 ∧
    W (Pr b (2 * h)) (2 * h / 2) = 4 * W (Pr b h) (h / 2) := by
  rw [(na_robu.2.2.2.2 b h 2 hb hh two_pos).1, (pr hb (mul_pos two_pos hh)).2.1, (pr hb hh).2.1, (pr hb hh).2.2.2.2.2]
  exact ⟨by field_simp, by ring, by ring⟩
example := kviz_pol (F := 5) (b := 30) (h := 2) (by norm_num) (by norm_num)
/-- Osemkrat zraste I, W pa le štirikrat.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#kviz-kub
besedilo: »$h^3$ nastopa v vztrajnostnem momentu $I$, napetost pa je $M/W$ z $W = bh^2/6$.« -/
theorem kviz_kub {b h m s : ℝ} (hb : 0 < b) (hh : 0 < h) (hm : 0 ≤ m) (hs : Najv (Pr b h) m s) : Iy (Pr b h) 0 = b * h ^ 3 / 12 ∧
    Iy (Pr b (2 * h)) 0 = 2 ^ 3 * Iy (Pr b h) 0 ∧ s = m / W (Pr b h) (h / 2) ∧ W (Pr b h) (h / 2) = b * h ^ 2 / 6 := by
  rw [(pr hb (mul_pos two_pos hh)).2.2.2.1, (pr hb hh).2.2.2.1]
  exact ⟨rfl, by ring, (najv (pr hb hh).1 hm (pr hb hh).2.2.2.2.1).1 hs, (pr hb hh).2.2.2.2.2⟩
example := kviz_kub (b := 30) (h := 2) (by norm_num) (by norm_num) zero_le_one ((pr_n (by norm_num) (by norm_num) zero_le_one).2 rfl)
/-- Moment enak, W večji, napetost manjša.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#kviz-enak
besedilo: »Moment je enak, a $W$ se poveča, zato napetost pade.« -/
theorem kviz_enak {b h m s s' : ℝ} (hb : 0 < b) (hh : 0 < h) (hm : 0 < m) (hs : Najv (Pr b h) m s) (hs' : Najv (Pr b (2 * h)) m s') :
    W (Pr b h) (h / 2) < W (Pr b (2 * h)) (2 * h / 2) ∧ s' < s := by
  rw [pr_n hb hh hm.le] at hs
  rw [pr_n hb (mul_pos two_pos hh) hm.le] at hs'
  have p : 0 < b * h ^ 2 / 6 := by positivity
  rw [hs, hs', (na_robu.2.2.2.2 b h 2 hb hh two_pos).1, (pr hb hh).2.2.2.2.2]
  exact ⟨by linarith, div_lt_div_of_pos_left hm p (by nlinarith)⟩
example := kviz_enak (b := 30) (h := 2) (by norm_num) (by norm_num) one_pos ((pr_n (by norm_num) (by norm_num) zero_le_one).2 rfl)
  ((pr_n (by norm_num) (by norm_num) zero_le_one).2 rfl)
/-- Dvakratna višina: četrtina napetosti.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#kviz-cetrtina
besedilo: »$W = bh^2/6$ se pri dvakratni višini poveča štirikrat, zato je $\sigma_\mathrm{max} = M/W$ štirikrat manjša.« -/
theorem kviz_cetrtina {b h m s s' : ℝ} (hb : 0 < b) (hh : 0 < h) (hm : 0 ≤ m) (hs : Najv (Pr b h) m s) (hs' : Najv (Pr b (2 * h)) m s') :
    W (Pr b (2 * h)) (2 * h / 2) = 4 * W (Pr b h) (h / 2) ∧ s' = s / 4 := by
  rw [pr_n hb hh hm] at hs
  rw [pr_n hb (mul_pos two_pos hh) hm] at hs'
  exact ⟨(kviz_pol (F := 1) hb hh).2.2, by rw [hs, hs']; field_simp; norm_num⟩
example := kviz_cetrtina (b := 30) (h := 2) (by norm_num) (by norm_num) zero_le_one ((pr_n (by norm_num) (by norm_num) zero_le_one).2 rfl)
  ((pr_n (by norm_num) (by norm_num) zero_le_one).2 rfl)
/-- pomozno – ročaj: napetost pri M = 20 000 -/
theorem rocaj (s : ℝ) : Najv (Pr 20 10) 20000 s ↔ s = 60 := by rw [pr_n (by norm_num) (by norm_num) (by norm_num)]; norm_num
/-- F/A da 0,5; napetost ni enakomerna (na nevtralni osi 0, na robu 60).
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#kviz-fa
besedilo: »To je $F/A = 100/200$. Pri upogibu napetost ni enakomerna.« -/
theorem kviz_fa : mom 0 0 (Pr 20 10) = 200 ∧ (100 / 200 : ℝ) = 0.5 ∧ ¬ Najv (Pr 20 10) 20000 0.5 ∧
    ∀ c : ℝ, ¬ ∀ p ∈ Pr 20 10, |20000 * p.2 / Iy (Pr 20 10) 0| = c := by
  refine ⟨by rw [(pr (by norm_num) (by norm_num)).2.1]; norm_num, by norm_num, by rw [rocaj]; norm_num, fun c h => ?_⟩
  have a := h (0, 0) ⟨⟨by norm_num, by norm_num⟩, ⟨by norm_num, by norm_num⟩⟩
  have b := h (0, 5) ⟨⟨by norm_num, by norm_num⟩, ⟨by norm_num, by norm_num⟩⟩
  rw [(pr (by norm_num) (by norm_num)).2.2.2.1] at a b
  norm_num [abs_of_pos] at a b; linarith
/-- Zamenjani stranici data 30.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#kviz-zamenjava
besedilo: »Zamenjal si $b$ in $h$. Višina je v smeri sile, $h = 10\,\mathrm{mm}$.« -/
theorem kviz_zamenjava : (∀ s, Najv (Pr 10 20) 20000 s ↔ s = 30) ∧ ∀ s, Najv (Pr 20 10) 20000 s → s ≠ 30 :=
  ⟨fun s => by rw [pr_n (by norm_num) (by norm_num) (by norm_num)]; norm_num, fun s h => by rw [(rocaj s).1 h]; norm_num⟩
example := kviz_zamenjava.2 60 ((rocaj 60).2 rfl)
/-- Moment v N m (20) da 0,06, tisočino pravega.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#kviz-enote
besedilo: »Moment si vstavil v $\mathrm{N\,m}$ ($20$), $W$ pa v $\mathrm{mm^3}$. Pretvori $M$ v $\mathrm{N\,mm}$.« -/
theorem kviz_enote : (100 * 200 / 1000 : ℝ) = 20 ∧ 20 / W (Pr 20 10) (10 / 2) = 0.06 ∧ (0.06 : ℝ) ≠ 60 := by
  rw [(pr (by norm_num) (by norm_num)).2.2.2.2.2]; norm_num
/-- Pravi izid za ročaj.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#kviz-rocaj
besedilo: »$M = 100 \cdot 200 = 20\,000\,\mathrm{N\,mm}$, $W = \dfrac{20 \cdot 10^2}{6} \approx 333\,\mathrm{mm^3}$, $\sigma_\mathrm{max} = \dfrac{20\,000}{333{,}3} = 60\,\mathrm{MPa}$.« -/
theorem kviz_rocaj : IsGreatest ((fun x => |Mo (konz 100) q0 x|) '' Set.Icc 0 200) (100 * 200) ∧ (100 * 200 : ℝ) = 20000 ∧ |W (Pr 20 10) (10 / 2) - 333| < 0.5 ∧
    (∀ s, Najv (Pr 20 10) 20000 s ↔ s = 60) ∧ |(20000 / 333.3 : ℝ) - 60| < 0.05 := by
  rw [(pr (by norm_num) (by norm_num)).2.2.2.2.2]
  exact ⟨konz_max (by norm_num) (by norm_num), by norm_num, by norm_num [abs_lt], rocaj, by norm_num [abs_lt]⟩
/-- pomozno – prečka dvigala -/
theorem precka : IsGreatest (Mo (pros 2 1000 (1000 / 2) (1000 / 2)) q0 '' Set.Icc 0 2) 500 := by
  have := pros_max (F := 1000) (L := 2) (by norm_num) (by norm_num)
  rwa [show (1000 * 2 / 4 : ℝ) = 500 by norm_num] at this
/-- FL velja za konzolo, za prečko ne.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#kviz-fl
besedilo: »$F \cdot L$ velja za konzolo s silo na koncu, ne za nosilec na dveh podporah.« -/
theorem kviz_fl : IsGreatest ((fun x => |Mo (konz 1000) q0 x|) '' Set.Icc 0 2) (1000 * 2) ∧
    ¬ IsGreatest (Mo (pros 2 1000 (1000 / 2) (1000 / 2)) q0 '' Set.Icc 0 2) (1000 * 2) :=
  ⟨konz_max (by norm_num) (by norm_num), fun h => by have := h.unique precka; norm_num at this⟩
/-- FL/2 je dvakrat preveč: reakcija F/2 ima ročico L/2.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#kviz-pol-fl
besedilo: »To je $FL/2$. Reakcija je le $F/2$, njena ročica do sredine pa $L/2$.« -/
theorem kviz_pol_fl : (1000 * 2 / 2 : ℝ) = 1000 ∧ (∀ F L : ℝ, F / 2 * (L / 2) = F * L / 2 / 2) ∧
    ¬ IsGreatest (Mo (pros 2 1000 (1000 / 2) (1000 / 2)) q0 '' Set.Icc 0 2) 1000 :=
  ⟨by norm_num, fun F L => by ring, fun h => by have := h.unique precka; norm_num at this⟩
/-- Pravi izid.
trditev: UNI-ULFKKT-STROJGRAD/upogib-nosilcev#kviz-precka
besedilo: »Reakcija $500\,\mathrm{N}$ z ročico $1\,\mathrm{m}$: $M_\mathrm{max} = \dfrac{FL}{4} = \dfrac{1000 \cdot 2}{4}\,\mathrm{N\,m} = 500\,\mathrm{N\,m}$.« -/
theorem kviz_precka : (∀ A B, Ravno (pros 2 1000 A B) q0 2 ↔ A = 500 ∧ B = 500) ∧ (500 * 1 : ℝ) = 1000 * 2 / 4 ∧ (1000 * 2 / 4 : ℝ) = 500 ∧
    IsGreatest (Mo (pros 2 1000 (1000 / 2) (1000 / 2)) q0 '' Set.Icc 0 2) 500 := by
  refine ⟨fun A B => ?_, by norm_num, by norm_num, precka⟩
  rw [pros_ravno (by norm_num)]; norm_num

end Evklid.Lekcije.UNI_ULFKKT_STROJGRAD.UpogibNosilcev
