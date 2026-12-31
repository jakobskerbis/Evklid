/-
vir: content/lessons/UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda.md
sha256: d349ccf4873d7af409216bab7c2aba58d672b3753470cbe04122bd61c395bad4
Model: rešitev enačbe reda n na I je `Enacba I a f y` (odvodi do reda n obstajajo, y⁽ⁿ⁾ + Σ aᵢ(t)y⁽ⁱ⁾ = f v vsaki točki I); I je odprta povezana množica,
n > 0. Za red 3 in 4 sta zapisa `Red3`, `Red4`. Determinanta Wronskega je `W`, karakteristični polinom `karP a`, P(D) pa `Op P` na gladkih funkcijah.
Kompleksne ničle so v ℂ, realne rešitve so realni ali imaginarni del kompleksnih. Enote (V, ms, rad) so izpuščene, zaokrožena števila so dokazana kot meje.
Ni v Leanu: zgodbe, risbe, skica zanka-koreni in uporaba v stroki (razen Butterworthovega polinoma); prehod z vezja na enačbe; zaprti ali polodprti intervali I;
neodvisnost realnih funkcij iz tabele kot ločena trditev (dokazano je v kompleksnem zapisu Σ q_λ(t)e^(λt), skupaj z obliko vsake realne rešitve);
Laplaceova transformacija, prenosna funkcija in konvolucijska formula (dokazan je impulzni odziv treh členov RC); lastnost Butterworthovega filtra o najbolj ravnem pasu;
napaki »konstante, določene prezgodaj« in »samo kosinus v nastavku« ter druge opombe o postopku; račun nedoločenih koeficientov za polinom višje stopnje (dokazan je obstoj Q iste stopnje).
-/
module

public import Mathlib

@[expose] public section

namespace Evklid.Lekcije.UNI_ULFE_MAT3.LinearneDiferencialneEnacbeVisjegaReda

open Real Set Filter Topology
open scoped ContDiff Polynomial

/-- y je na I rešitev enačbe y⁽ⁿ⁾ + a_{n−1}(t) y⁽ⁿ⁻¹⁾ + ⋯ + a₀(t) y = f(t): odvodi do reda n obstajajo in enakost velja v vsaki točki. -/
def Enacba {n : ℕ} (I : Set ℝ) (a : Fin n → ℝ → ℝ) (f y : ℝ → ℝ) : Prop :=
  (∀ k < n, ∀ t ∈ I, DifferentiableAt ℝ (iteratedDeriv k y) t) ∧
    ∀ t ∈ I, iteratedDeriv n y t + ∑ i : Fin n, a i t * iteratedDeriv i y t = f t

/-- Sistem prvega reda, ki pripada enačbi: Y₀' = Y₁, …, Y_{n−1}' = f − Σ aⱼYⱼ. -/
def Sis {n : ℕ} (I : Set ℝ) (a : Fin n → ℝ → ℝ) (f : ℝ → ℝ) (Y : ℝ → Fin n → ℝ) : Prop :=
  ∀ t ∈ I, HasDerivAt Y (fun i => if h : i.1 + 1 < n then Y t ⟨i.1 + 1, h⟩ else f t - ∑ j, a j t * Y t j) t

/-- Determinanta Wronskega funkcij y₁, …, yₙ: v i-ti vrstici so i-ti odvodi. -/
noncomputable def W {n : ℕ} (y : Fin n → ℝ → ℝ) (t : ℝ) : ℝ := (Matrix.of fun i j : Fin n => iteratedDeriv i (y j) t).det

/-! ## Orodja: linearni sistemi -/

/-- |a − b| < c iz mej.
pomozno -/
theorem meja {a b c : ℝ} (h₁ : b - c < a) (h₂ : a < b + c) : |a - b| < c := abs_lt.2 ⟨by linarith, by linarith⟩

/-- Točki odprtega intervala ležita v notranjosti kompaktnega podintervala.
pomozno -/
theorem kompakt {I : Set ℝ} (hI : IsOpen I) (hc : IsPreconnected I) {s t : ℝ} (hs : s ∈ I) (ht : t ∈ I) :
    ∃ c d, s ∈ Ioo c d ∧ t ∈ Ioo c d ∧ Icc c d ⊆ I := by
  have hm : min s t ∈ I := by rcases min_choice s t with h | h <;> rw [h] <;> assumption
  have hM : max s t ∈ I := by rcases max_choice s t with h | h <;> rw [h] <;> assumption
  obtain ⟨c, hc1, hc2⟩ := exists_Ioc_subset_of_mem_nhds (hI.mem_nhds hm) ⟨min s t - 1, by linarith⟩
  obtain ⟨d, hd1, hd2⟩ := exists_Ico_subset_of_mem_nhds (hI.mem_nhds hM) ⟨max s t + 1, by linarith⟩
  have a1 := min_le_left s t
  have a2 := min_le_right s t
  have a3 := le_max_left s t
  have a4 := le_max_right s t
  exact ⟨(c + min s t) / 2, (max s t + d) / 2, ⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩,
    hc.ordConnected.out (hc2 ⟨by linarith, by linarith⟩) (hd2 ⟨by linarith, by linarith⟩)⟩

section
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Primitivna funkcija zvezne funkcije na odprtem intervalu.
pomozno -/
theorem primitivna [CompleteSpace E] {I : Set ℝ} (hI : IsOpen I) (hc : IsPreconnected I) {p : ℝ → E} (hp : ContinuousOn p I) {x₀ : ℝ} (h0 : x₀ ∈ I) :
    ∀ x ∈ I, HasDerivAt (fun x => ∫ t in x₀..x, p t) (p x) x := fun x hx => by
  have hs : uIcc x₀ x ⊆ I := hc.ordConnected.uIcc_subset h0 hx
  exact intervalIntegral.integral_hasDerivAt_right (hp.mono hs).intervalIntegrable
    (hp.stronglyMeasurableAtFilter hI x hx) (hp.continuousAt (hI.mem_nhds hx))

/-- Enoličnost za x' = A(t)x + b(t) z zvezno A na odprtem intervalu.
pomozno -/
theorem enol_lin {I : Set ℝ} (hI : IsOpen I) (hc : IsPreconnected I) {A : ℝ → E →L[ℝ] E} {b : ℝ → E} (hA : ContinuousOn A I)
    {x y : ℝ → E} (hx : ∀ t ∈ I, HasDerivAt x (A t (x t) + b t) t) (hy : ∀ t ∈ I, HasDerivAt y (A t (y t) + b t) t)
    {t₀ : ℝ} (h0 : t₀ ∈ I) (h : x t₀ = y t₀) : ∀ t ∈ I, x t = y t := by
  intro t ht
  obtain ⟨c, d, h1, h2, hs⟩ := kompakt hI hc h0 ht
  obtain ⟨K, hK⟩ := isCompact_Icc.exists_bound_of_continuousOn (hA.mono hs)
  refine ODE_solution_unique_of_mem_Ioo (v := fun t u => A t u + b t) (s := fun _ => univ) (K := K.toNNReal) (fun t ht => ?_) h1
    (fun t ht => ⟨hx t (hs (Ioo_subset_Icc_self ht)), mem_univ _⟩) (fun t ht => ⟨hy t (hs (Ioo_subset_Icc_self ht)), mem_univ _⟩) h h2
  refine LipschitzOnWith.of_dist_le_mul fun u _ w _ => ?_
  rw [dist_eq_norm, dist_eq_norm, add_sub_add_right_eq_sub, ← map_sub]
  exact (A t).le_of_opNorm_le ((hK t (Ioo_subset_Icc_self ht)).trans (Real.le_coe_toNNReal K)) _

/-- Picardovi približki za x' = A(t)x + b(t). -/
noncomputable def pic (A : ℝ → E →L[ℝ] E) (b : ℝ → E) (t₀ : ℝ) (x₀ : E) : ℕ → ℝ → E
  | 0 => fun t => x₀ + ∫ s in t₀..t, b s
  | k + 1 => fun t => ∫ s in t₀..t, A s (pic A b t₀ x₀ k s)

/-- Obstoj rešitve x' = A(t)x + b(t) na celem odprtem intervalu (vsota Picardovih približkov).
pomozno -/
theorem obstoj_lin [CompleteSpace E] {I : Set ℝ} (hI : IsOpen I) (hc : IsPreconnected I) {A : ℝ → E →L[ℝ] E} {b : ℝ → E} (hA : ContinuousOn A I)
    (hb : ContinuousOn b I) {t₀ : ℝ} (h0 : t₀ ∈ I) (x₀ : E) :
    ∃ x : ℝ → E, (∀ t ∈ I, HasDerivAt x (A t (x t) + b t) t) ∧ x t₀ = x₀ := by
  set u := pic A b t₀ x₀ with hu
  let u' : ℕ → ℝ → E := fun k t => Nat.casesOn k (b t) fun k => A t (u k t)
  have hd : ∀ k, ∀ t ∈ I, HasDerivAt (u k) (u' k t) t := by
    intro k
    induction k with
    | zero => exact fun t ht => (primitivna hI hc hb h0 t ht).const_add x₀
    | succ k ih =>
      have : ContinuousOn (u k) I := fun t ht => (ih t ht).continuousAt.continuousWithinAt
      exact fun t ht => primitivna hI hc (hA.clm_apply this) h0 t ht
  have hu0 : ∀ k, u (k + 1) t₀ = 0 := fun k => intervalIntegral.integral_same
  refine ⟨fun t => ∑' k, u k t, fun t ht => ?_, ?_⟩
  · obtain ⟨c, d, h1, h2, hs⟩ := kompakt hI hc h0 ht
    obtain ⟨K, hK⟩ := isCompact_Icc.exists_bound_of_continuousOn (hA.mono hs)
    obtain ⟨B, hB⟩ := isCompact_Icc.exists_bound_of_continuousOn (hb.mono hs)
    obtain ⟨C, hC⟩ := isCompact_Icc.exists_bound_of_continuousOn (f := u 0) (s := Icc c d)
      (fun s h => (hd 0 s (hs h)).continuousAt.continuousWithinAt)
    have hK0 : 0 ≤ K := (norm_nonneg _).trans (hK t₀ (Ioo_subset_Icc_self h1))
    have hC0 : 0 ≤ C := (norm_nonneg _).trans (hC t₀ (Ioo_subset_Icc_self h1))
    have bd : ∀ k, ∀ s ∈ Icc c d, ‖u k s‖ ≤ C * (K * |s - t₀|) ^ k / k.factorial := by
      intro k
      induction k with
      | zero => intro s h; simpa using hC s h
      | succ k ih =>
        intro s h
        have hsub : uIoc t₀ s ⊆ Icc c d := uIoc_subset_uIcc.trans (ordConnected_Icc.uIcc_subset (Ioo_subset_Icc_self h1) h)
        have hle : ‖∫ r in t₀..s, A r (u k r)‖ ≤ |∫ r in t₀..s, K * (C * K ^ k / k.factorial) * |r - t₀| ^ k| := by
          refine intervalIntegral.norm_integral_le_abs_of_norm_le (MeasureTheory.ae_restrict_of_forall_mem measurableSet_uIoc fun r hr => ?_) ?_
          · refine ((A r).le_of_opNorm_le_of_le (hK r (hsub hr)) (ih r (hsub hr))).trans (le_of_eq ?_)
            rw [mul_pow]; ring
          · exact (by fun_prop : Continuous fun r => K * (C * K ^ k / k.factorial) * |r - t₀| ^ k).intervalIntegrable _ _
        refine hle.trans (le_of_eq ?_)
        rw [intervalIntegral.abs_intervalIntegral_eq, MeasureTheory.integral_const_mul, integral_pow_abs_sub_uIoc, abs_of_nonneg (by positivity),
          Nat.factorial_succ]
        push_cast
        field_simp
        ring
    have hds : ∀ s ∈ Icc c d, |s - t₀| ≤ d - c := fun s h => abs_le.2 ⟨by linarith [h.1, h1.2], by linarith [h.2, h1.1]⟩
    have bd2 : ∀ k, ∀ s ∈ Icc c d, ‖u k s‖ ≤ C * ((K * (d - c)) ^ k / k.factorial) := fun k s h => by
      refine (bd k s h).trans ?_
      rw [← mul_div_assoc]
      have := hds s h
      gcongr
    have hsum : Summable fun k => u k t := Summable.of_norm_bounded ((Real.summable_pow_div_factorial (K * (d - c))).mul_left C)
      fun k => bd2 k t (Ioo_subset_Icc_self h2)
    let v : ℕ → ℝ := fun k => Nat.casesOn k B fun k => K * (C * ((K * (d - c)) ^ k / k.factorial))
    have hv : Summable v := (summable_nat_add_iff 1).1 (((Real.summable_pow_div_factorial (K * (d - c))).mul_left C).mul_left K)
    have hv' : ∀ k, ∀ s ∈ Ioo c d, ‖u' k s‖ ≤ v k := by
      intro k s h
      cases k with
      | zero => exact hB s (Ioo_subset_Icc_self h)
      | succ k => exact (A s).le_of_opNorm_le_of_le (hK s (Ioo_subset_Icc_self h)) (bd2 k s (Ioo_subset_Icc_self h))
    have h00 : Summable fun k => u k t₀ := (summable_nat_add_iff 1).1 (by simp only [hu0]; exact summable_zero)
    have hS : Summable fun k => u' k t := Summable.of_norm_bounded hv fun k => hv' k t h2
    refine (hasDerivAt_tsum_of_isPreconnected hv isOpen_Ioo isPreconnected_Ioo
      (fun k s h => hd k s (hs (Ioo_subset_Icc_self h))) hv' h1 h00 h2).congr_deriv ?_
    rw [hS.tsum_eq_zero_add, (A t).map_tsum hsum, add_comm]; rfl
  · show ∑' k, u k t₀ = x₀
    rw [tsum_eq_single 0]
    · simp [hu, pic]
    · intro k hk; obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hk; exact hu0 m
end

/-- Matrika n × n kot zvezna linearna preslikava; prehod je zvezen.
pomozno -/
theorem mat_zvezna {n : ℕ} {I : Set ℝ} {M : ℝ → Matrix (Fin n) (Fin n) ℝ} (h : ∀ i j, ContinuousOn (fun t => M t i j) I) :
    ContinuousOn (fun t => LinearMap.toContinuousLinearMap (Matrix.toLin' (M t))) I :=
  (LinearMap.continuous_of_finiteDimensional
    ((Matrix.toLin' (R := ℝ) (m := Fin n) (n := Fin n)).trans LinearMap.toContinuousLinearMap).toLinearMap).comp_continuousOn
    (continuousOn_pi.2 fun i => continuousOn_pi.2 fun j => h i j)

/-- Matrika sistema, ki pripada enačbi reda n. -/
def matE {n : ℕ} (a : Fin n → ℝ) : Matrix (Fin n) (Fin n) ℝ :=
  Matrix.of fun i j => if i.1 + 1 < n then (if j.1 = i.1 + 1 then 1 else 0) else -a j

/-- Desna stran v matrični obliki.
pomozno -/
theorem matE_mulVec {n : ℕ} (a : Fin n → ℝ) (r : ℝ) (v : Fin n → ℝ) :
    (matE a).mulVec v + (fun i => if i.1 + 1 < n then 0 else r) =
      fun i => if h : i.1 + 1 < n then v ⟨i.1 + 1, h⟩ else r - ∑ j, a j * v j := by
  ext i
  simp only [matE, Matrix.mulVec, dotProduct, Matrix.of_apply, Pi.add_apply]
  split_ifs with h
  · rw [Finset.sum_eq_single ⟨i.1 + 1, h⟩]
    · simp
    · intro j _ hj; rw [ite_eq_right (fun e => hj (Fin.ext e)), zero_mul]
    · simp
  · simp only [neg_mul, Finset.sum_neg_distrib]; ring

/-- Sis kot linearni sistem Y' = A(t)Y + b(t).
pomozno -/
theorem sis_lin {n : ℕ} {I : Set ℝ} {a : Fin n → ℝ → ℝ} {f : ℝ → ℝ} {Y : ℝ → Fin n → ℝ} :
    Sis I a f Y ↔ ∀ t ∈ I, HasDerivAt Y (LinearMap.toContinuousLinearMap (Matrix.toLin' (matE fun j => a j t)) (Y t) +
      fun i : Fin n => if i.1 + 1 < n then 0 else f t) t := by
  refine forall₂_congr fun t _ => ?_
  rw [LinearMap.coe_toContinuousLinearMap', Matrix.toLin'_apply, matE_mulVec]

/-- Zveznost matrike sistema.
pomozno -/
theorem matE_zv {n : ℕ} {I : Set ℝ} {a : Fin n → ℝ → ℝ} (ha : ∀ i, ContinuousOn (a i) I) :
    ContinuousOn (fun t => LinearMap.toContinuousLinearMap (Matrix.toLin' (matE fun j => a j t))) I := by
  refine mat_zvezna fun i j => ?_
  simp only [matE, Matrix.of_apply]
  split_ifs
  exacts [continuousOn_const, continuousOn_const, (ha j).neg]

/-! ## Orodja: enačba in njen sistem -/

/-- Rešitev enačbe z odvodi reši sistem.
pomozno -/
theorem sis_of {n : ℕ} {I : Set ℝ} {a : Fin n → ℝ → ℝ} {f y : ℝ → ℝ} (h : Enacba I a f y) :
    Sis I a f (fun t i => iteratedDeriv i y t) := by
  intro t ht
  rw [hasDerivAt_pi]
  intro i
  refine (h.1 i i.2 t ht).hasDerivAt.congr_deriv ?_
  rw [← iteratedDeriv_succ]
  split_ifs with c
  · rfl
  · have e : i.1 + 1 = n := by have := i.2; omega
    rw [e]; linarith [h.2 t ht]

/-- Komponente rešitve sistema so odvodi prve komponente, ta pa reši enačbo.
pomozno -/
theorem of_sis {n : ℕ} (hn : 0 < n) {I : Set ℝ} (hI : IsOpen I) {a : Fin n → ℝ → ℝ} {f : ℝ → ℝ} {Y : ℝ → Fin n → ℝ} (h : Sis I a f Y) :
    (∀ i : Fin n, ∀ t ∈ I, iteratedDeriv i (fun t => Y t ⟨0, hn⟩) t = Y t i) ∧ Enacba I a f (fun t => Y t ⟨0, hn⟩) := by
  have key : ∀ k (hk : k < n), ∀ t ∈ I, iteratedDeriv k (fun t => Y t ⟨0, hn⟩) t = Y t ⟨k, hk⟩ := by
    intro k
    induction k with
    | zero => intro hk t _; rw [iteratedDeriv_zero]
    | succ k ih =>
      intro hk t ht
      have e : iteratedDeriv k (fun t => Y t ⟨0, hn⟩) =ᶠ[𝓝 t] fun t => Y t ⟨k, by omega⟩ := by
        filter_upwards [hI.mem_nhds ht] with s hs using ih _ s hs
      rw [iteratedDeriv_succ, e.deriv_eq, (hasDerivAt_pi.1 (h t ht) ⟨k, by omega⟩).deriv, dite_eq_left hk]
  have hd : ∀ k (hk : k < n), ∀ t ∈ I, HasDerivAt (iteratedDeriv k fun t => Y t ⟨0, hn⟩)
      (if h : k + 1 < n then Y t ⟨k + 1, h⟩ else f t - ∑ j, a j t * Y t j) t := fun k hk t ht => by
    refine (hasDerivAt_pi.1 (h t ht) ⟨k, hk⟩).congr_of_eventuallyEq ?_
    filter_upwards [hI.mem_nhds ht] with s hs using key k hk s hs
  refine ⟨fun i t ht => key i i.2 t ht, fun k hk t ht => (hd k hk t ht).differentiableAt, fun t ht => ?_⟩
  obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn.ne'
  rw [iteratedDeriv_succ, (hd m (by omega) t ht).deriv, dite_eq_right (by omega)]
  simp only [fun i : Fin (m + 1) => key i i.2 t ht]
  ring

/-- Linearna kombinacija rešitev z desnimi stranmi gⱼ in njeni odvodi.
pomozno -/
theorem komb {n : ℕ} (hn : 0 < n) {ι : Type*} [Fintype ι] {I : Set ℝ} (hI : IsOpen I) {a : Fin n → ℝ → ℝ} {g y : ι → ℝ → ℝ}
    (h : ∀ j, Enacba I a (g j) (y j)) (C : ι → ℝ) :
    Enacba I a (fun t => ∑ j, C j * g j t) (fun t => ∑ j, C j * y j t) ∧
      ∀ i : Fin n, ∀ t ∈ I, iteratedDeriv i (fun t => ∑ j, C j * y j t) t = ∑ j, C j * iteratedDeriv i (y j) t := by
  have hs : Sis I a (fun t => ∑ j, C j * g j t) (fun t => ∑ j, C j • fun i : Fin n => iteratedDeriv i (y j) t) := by
    intro t ht
    refine (HasDerivAt.fun_sum fun j _ => (sis_of (h j) t ht).const_smul (C j)).congr_deriv ?_
    ext i
    simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul]
    split_ifs
    · rfl
    · simp only [mul_sub, Finset.sum_sub_distrib, Finset.mul_sum]
      rw [Finset.sum_comm]
      exact congrArg _ (Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by ring)
  have := of_sis hn hI hs
  simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, iteratedDeriv_zero] at this
  exact ⟨this.2, this.1⟩

/-- Enoličnost: enaki začetni vrednosti dasta enaki rešitvi na I.
pomozno -/
theorem enol {n : ℕ} (hn : 0 < n) {I : Set ℝ} (hI : IsOpen I) (hc : IsPreconnected I) {a : Fin n → ℝ → ℝ} {f : ℝ → ℝ} (ha : ∀ i, ContinuousOn (a i) I)
    {y z : ℝ → ℝ} (hy : Enacba I a f y) (hz : Enacba I a f z) {t₀ : ℝ} (h0 : t₀ ∈ I)
    (h : ∀ i : Fin n, iteratedDeriv i y t₀ = iteratedDeriv i z t₀) : ∀ t ∈ I, y t = z t := fun t ht => by
  have := enol_lin hI hc (matE_zv ha) (sis_lin.1 (sis_of hy)) (sis_lin.1 (sis_of hz)) h0 (funext h) t ht
  simpa using congrFun this ⟨0, hn⟩

/-- Ničelna funkcija reši homogeno enačbo.
pomozno -/
theorem enacba_nic {n : ℕ} (I : Set ℝ) (a : Fin n → ℝ → ℝ) : Enacba I a (fun _ => 0) (fun _ => 0) := by
  have e : ∀ k, iteratedDeriv k (fun _ : ℝ => (0 : ℝ)) = fun _ => 0 := fun k => by ext t; simp
  exact ⟨fun k _ t _ => by rw [e]; exact differentiableAt_const _, fun t _ => by simp⟩

/-- Odvod determinante po vrsticah.
pomozno -/
theorem det_odvod {n : ℕ} {M : ℝ → Matrix (Fin n) (Fin n) ℝ} {M' : Matrix (Fin n) (Fin n) ℝ} {t : ℝ}
    (h : ∀ i j, HasDerivAt (fun t => M t i j) (M' i j) t) :
    HasDerivAt (fun t => (M t).det) (∑ i, ((M t).updateRow i (M' i)).det) t := by
  have e : ∀ N : Matrix (Fin n) (Fin n) ℝ, N.det = ∑ s : Equiv.Perm (Fin n), Equiv.Perm.sign s • ∏ i, N i (s i) := fun N => by
    rw [← Matrix.det_transpose, Matrix.det_apply]; rfl
  simp only [e]
  refine (HasDerivAt.fun_sum fun s _ => (HasDerivAt.fun_finsetProd fun i _ => h i (s i)).const_smul (Equiv.Perm.sign s)).congr_deriv ?_
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun s _ => ?_
  rw [Finset.smul_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [← Finset.mul_prod_erase _ _ (Finset.mem_univ i), Matrix.updateRow_self, smul_eq_mul, mul_comm]
  congr 2
  exact Finset.prod_congr rfl fun j hj => by rw [Matrix.updateRow_ne (Finset.ne_of_mem_erase hj)]

/-! ## Orodja: tretji in četrti red -/

/-- y''' + a y'' + b y' + c y = f na I. -/
def Red3 (I : Set ℝ) (a b c : ℝ) (f y : ℝ → ℝ) : Prop :=
  (∀ t ∈ I, DifferentiableAt ℝ y t ∧ DifferentiableAt ℝ (deriv y) t ∧ DifferentiableAt ℝ (iteratedDeriv 2 y) t) ∧
    ∀ t ∈ I, iteratedDeriv 3 y t + a * iteratedDeriv 2 y t + b * deriv y t + c * y t = f t

/-- y⁗ + a y''' + b y'' + c y' + d y = 0 na vsej osi. -/
def Red4 (a b c d : ℝ) (y : ℝ → ℝ) : Prop :=
  (∀ t, DifferentiableAt ℝ y t ∧ DifferentiableAt ℝ (deriv y) t ∧ DifferentiableAt ℝ (iteratedDeriv 2 y) t ∧ DifferentiableAt ℝ (iteratedDeriv 3 y) t) ∧
    ∀ t, iteratedDeriv 4 y t + a * iteratedDeriv 3 y t + b * iteratedDeriv 2 y t + c * deriv y t + d * y t = 0

/-- Red3 je splošna enačba pri n = 3.
pomozno -/
theorem red3 {I : Set ℝ} {a b c : ℝ} {f y : ℝ → ℝ} : Red3 I a b c f y ↔ Enacba I ![fun _ => c, fun _ => b, fun _ => a] f y := by
  constructor
  · rintro ⟨h1, h2⟩
    refine ⟨fun k hk t ht => ?_, fun t ht => ?_⟩
    · interval_cases k
      · simpa using (h1 t ht).1
      · simpa using (h1 t ht).2.1
      · exact (h1 t ht).2.2
    · rw [← h2 t ht]; simp [Fin.sum_univ_three]; ring
  · rintro ⟨h1, h2⟩
    refine ⟨fun t ht => ⟨by simpa using h1 0 (by norm_num) t ht, by simpa using h1 1 (by norm_num) t ht, h1 2 (by norm_num) t ht⟩, fun t ht => ?_⟩
    rw [← h2 t ht]; simp [Fin.sum_univ_three]; ring

/-- Red4 je splošna enačba pri n = 4.
pomozno -/
theorem red4 {a b c d : ℝ} {y : ℝ → ℝ} : Red4 a b c d y ↔ Enacba univ ![fun _ => d, fun _ => c, fun _ => b, fun _ => a] (fun _ => 0) y := by
  constructor
  · rintro ⟨h1, h2⟩
    refine ⟨fun k hk t _ => ?_, fun t _ => ?_⟩
    · interval_cases k
      · simpa using (h1 t).1
      · simpa using (h1 t).2.1
      · exact (h1 t).2.2.1
      · exact (h1 t).2.2.2
    · rw [← h2 t]; simp [Fin.sum_univ_four]; ring
  · rintro ⟨h1, h2⟩
    refine ⟨fun t => ⟨by simpa using h1 0 (by norm_num) t (mem_univ t), by simpa using h1 1 (by norm_num) t (mem_univ t), h1 2 (by norm_num) t (mem_univ t),
      h1 3 (by norm_num) t (mem_univ t)⟩, fun t => ?_⟩
    have := h2 t (mem_univ t); simp [Fin.sum_univ_four] at this; linarith

/-- Veriga odvodov g, g₁, g₂ da rešitev enačbe tretjega reda.
pomozno -/
theorem ver3 {I : Set ℝ} (hI : IsOpen I) {a b c : ℝ} {f g g₁ g₂ : ℝ → ℝ} (h : ∀ t ∈ I, HasDerivAt g (g₁ t) t ∧ HasDerivAt g₁ (g₂ t) t ∧
    HasDerivAt g₂ (f t - a * g₂ t - b * g₁ t - c * g t) t) : Red3 I a b c f g ∧ ∀ t ∈ I, deriv g t = g₁ t ∧ iteratedDeriv 2 g t = g₂ t := by
  have hs : Sis I ![fun _ => c, fun _ => b, fun _ => a] f (fun t => ![g t, g₁ t, g₂ t]) := fun t ht => by
    obtain ⟨h1, h2, h3⟩ := h t ht
    rw [hasDerivAt_pi]; intro i; fin_cases i
    · exact h1
    · exact h2
    · refine h3.congr_deriv ?_
      simp [Fin.sum_univ_three]; ring
  have := of_sis (by norm_num) hI hs
  exact ⟨red3.2 this.2, fun t ht => ⟨by simpa using this.1 1 t ht, by simpa using this.1 2 t ht⟩⟩

/-- Veriga odvodov za homogeno enačbo četrtega reda.
pomozno -/
theorem ver4 {a b c d : ℝ} {g g₁ g₂ g₃ : ℝ → ℝ} (h : ∀ t, HasDerivAt g (g₁ t) t ∧ HasDerivAt g₁ (g₂ t) t ∧ HasDerivAt g₂ (g₃ t) t ∧
    HasDerivAt g₃ (-(a * g₃ t) - b * g₂ t - c * g₁ t - d * g t) t) :
    Red4 a b c d g ∧ ∀ t, deriv g t = g₁ t ∧ iteratedDeriv 2 g t = g₂ t ∧ iteratedDeriv 3 g t = g₃ t := by
  have hs : Sis univ ![fun _ => d, fun _ => c, fun _ => b, fun _ => a] (fun _ => 0) (fun t => ![g t, g₁ t, g₂ t, g₃ t]) := fun t _ => by
    obtain ⟨h1, h2, h3, h4⟩ := h t
    rw [hasDerivAt_pi]; intro i; fin_cases i
    · exact h1
    · exact h2
    · exact h3
    · refine h4.congr_deriv ?_
      simp [Fin.sum_univ_four]; ring
  have := of_sis (by norm_num) isOpen_univ hs
  exact ⟨red4.2 this.2, fun t => ⟨by simpa using this.1 1 t (mem_univ t), by simpa using this.1 2 t (mem_univ t), by simpa using this.1 3 t (mem_univ t)⟩⟩

/-- Začetni problem tretjega reda z znano rešitvijo g.
pomozno -/
theorem zac3 {a b c p q r : ℝ} {f g g₁ g₂ : ℝ → ℝ} (h : ∀ t, HasDerivAt g (g₁ t) t ∧ HasDerivAt g₁ (g₂ t) t ∧
    HasDerivAt g₂ (f t - a * g₂ t - b * g₁ t - c * g t) t) (h0 : g 0 = p) (h1 : g₁ 0 = q) (h2 : g₂ 0 = r) (y : ℝ → ℝ) :
    (Red3 univ a b c f y ∧ y 0 = p ∧ deriv y 0 = q ∧ iteratedDeriv 2 y 0 = r) ↔ y = g := by
  obtain ⟨v1, v2⟩ := ver3 isOpen_univ fun t _ => h t
  have e := v2 0 (mem_univ 0)
  constructor
  · rintro ⟨hy, y0, y1, y2⟩
    funext t
    refine enol (by norm_num) isOpen_univ isPreconnected_univ (fun i => by fin_cases i <;> exact continuousOn_const) (red3.1 hy) (red3.1 v1) (mem_univ 0) (fun i => ?_) t (mem_univ t)
    fin_cases i
    · simp [y0, h0]
    · simp [y1, e.1, h1]
    · simp [y2, e.2, h2]
  · rintro rfl; exact ⟨v1, h0, e.1.trans h1, e.2.trans h2⟩

/-- Linearna kombinacija dveh rešitev.
pomozno -/
theorem lk2 {n : ℕ} (hn : 0 < n) {I : Set ℝ} (hI : IsOpen I) {a : Fin n → ℝ → ℝ} {f g y z : ℝ → ℝ} (hy : Enacba I a f y) (hz : Enacba I a g z) (α β : ℝ) :
    Enacba I a (fun t => α * f t + β * g t) (fun t => α * y t + β * z t) := by
  have := (komb hn hI (g := ![f, g]) (y := ![y, z]) (fun j => by fin_cases j; exacts [hy, hz]) ![α, β]).1
  simpa [Fin.sum_univ_two] using this

/-- W(t) = 0 natanko tedaj, ko so rešitve na I linearno odvisne.
pomozno -/
theorem W_nic {n : ℕ} (hn : 0 < n) {I : Set ℝ} (hI : IsOpen I) (hc : IsPreconnected I) {a : Fin n → ℝ → ℝ} (ha : ∀ i, ContinuousOn (a i) I)
    {y : Fin n → ℝ → ℝ} (hy : ∀ j, Enacba I a (fun _ => 0) (y j)) {t : ℝ} (ht : t ∈ I) :
    W y t = 0 ↔ ∃ C : Fin n → ℝ, C ≠ 0 ∧ ∀ s ∈ I, ∑ j, C j * y j s = 0 := by
  rw [W, ← Matrix.exists_mulVec_eq_zero_iff]
  refine exists_congr fun C => and_congr_right fun _ => ?_
  obtain ⟨k1, k2⟩ := komb hn hI hy C
  have e : ∀ i, (Matrix.of fun i j : Fin n => iteratedDeriv i (y j) t).mulVec C i = iteratedDeriv i (fun s => ∑ j, C j * y j s) t := fun i => by
    rw [k2 i t ht]; simp only [Matrix.mulVec, dotProduct, Matrix.of_apply]; exact Finset.sum_congr rfl fun _ _ => mul_comm _ _
  constructor
  · intro h
    refine enol hn hI hc ha (f := fun _ => 0) (by simpa using k1) (enacba_nic I a) ht fun i => ?_
    rw [← e, h]; simp
  · intro h
    ext i
    have : (fun s => ∑ j, C j * y j s) =ᶠ[𝓝 t] fun _ => 0 := by filter_upwards [hI.mem_nhds ht] with s hs using h s hs
    rw [e, this.iteratedDeriv_eq]; simp

/-- Vse rešitve so Σ Cⱼyⱼ + y_p, če je W(t₀) ≠ 0.
pomozno -/
theorem zgr {n : ℕ} (hn : 0 < n) {I : Set ℝ} (hI : IsOpen I) (hc : IsPreconnected I) {a : Fin n → ℝ → ℝ} (ha : ∀ i, ContinuousOn (a i) I)
    {f p : ℝ → ℝ} {y : Fin n → ℝ → ℝ} (hy : ∀ j, Enacba I a (fun _ => 0) (y j)) (hp : Enacba I a f p) {t₀ : ℝ} (h0 : t₀ ∈ I) (hW : W y t₀ ≠ 0)
    {z : ℝ → ℝ} (hz : Enacba I a f z) : ∃ C : Fin n → ℝ, ∀ t ∈ I, z t = ∑ j, C j * y j t + p t := by
  have hd := lk2 hn hI hz hp 1 (-1)
  simp only [one_mul, neg_mul, add_neg_cancel] at hd
  set M := Matrix.of fun i j : Fin n => iteratedDeriv i (y j) t₀ with hM
  have hu : IsUnit M.det := isUnit_iff_ne_zero.2 hW
  let b : Fin n → ℝ := fun i => iteratedDeriv i (fun t => z t + -p t) t₀
  obtain ⟨k1, k2⟩ := komb hn hI hy (M⁻¹.mulVec b)
  refine ⟨M⁻¹.mulVec b, fun t ht => ?_⟩
  have := enol hn hI hc ha hd (by simpa using k1) h0 (fun i => ?_) t ht
  · linarith
  · rw [k2 i t₀ h0]
    have e : M.mulVec (M⁻¹.mulVec b) = b := by rw [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv _ hu, Matrix.one_mulVec]
    change b i = _
    rw [← congrFun e i]
    simp only [Matrix.mulVec, dotProduct, hM, Matrix.of_apply]
    exact Finset.sum_congr rfl fun _ _ => mul_comm _ _

/-- Splošna rešitev na vsej osi za konstantne koeficiente.
pomozno -/
theorem spl {n : ℕ} (hn : 0 < n) {a : Fin n → ℝ} {f p : ℝ → ℝ} {y : Fin n → ℝ → ℝ} (hy : ∀ j, Enacba univ (fun i _ => a i) (fun _ => 0) (y j))
    (hp : Enacba univ (fun i _ => a i) f p) (hW : W y 0 ≠ 0) (z : ℝ → ℝ) :
    Enacba univ (fun i _ => a i) f z ↔ ∃ C : Fin n → ℝ, ∀ t, z t = ∑ j, C j * y j t + p t := by
  constructor
  · intro hz
    obtain ⟨C, hC⟩ := zgr hn isOpen_univ isPreconnected_univ (fun _ => continuousOn_const) hy hp (mem_univ 0) hW hz
    exact ⟨C, fun t => hC t (mem_univ t)⟩
  · rintro ⟨C, hC⟩
    rw [show z = _ from funext hC]
    simpa using lk2 hn isOpen_univ (komb hn isOpen_univ hy C).1 hp 1 1

/-- Splošna rešitev enačbe tretjega reda iz treh verig in partikularne rešitve.
pomozno -/
theorem spl3 {a b c : ℝ} {f p p₁ p₂ u u₁ u₂ v v₁ v₂ w w₁ w₂ : ℝ → ℝ}
    (hu : ∀ t, HasDerivAt u (u₁ t) t ∧ HasDerivAt u₁ (u₂ t) t ∧ HasDerivAt u₂ (0 - a * u₂ t - b * u₁ t - c * u t) t)
    (hv : ∀ t, HasDerivAt v (v₁ t) t ∧ HasDerivAt v₁ (v₂ t) t ∧ HasDerivAt v₂ (0 - a * v₂ t - b * v₁ t - c * v t) t)
    (hw : ∀ t, HasDerivAt w (w₁ t) t ∧ HasDerivAt w₁ (w₂ t) t ∧ HasDerivAt w₂ (0 - a * w₂ t - b * w₁ t - c * w t) t)
    (hp : ∀ t, HasDerivAt p (p₁ t) t ∧ HasDerivAt p₁ (p₂ t) t ∧ HasDerivAt p₂ (f t - a * p₂ t - b * p₁ t - c * p t) t)
    (hW : !![u 0, v 0, w 0; u₁ 0, v₁ 0, w₁ 0; u₂ 0, v₂ 0, w₂ 0].det ≠ 0) (y : ℝ → ℝ) :
    Red3 univ a b c f y ↔ ∃ C₁ C₂ C₃ : ℝ, ∀ t, y t = C₁ * u t + C₂ * v t + C₃ * w t + p t := by
  obtain ⟨a1, a2⟩ := ver3 (f := fun _ => 0) isOpen_univ fun t _ => hu t
  obtain ⟨b1, b2⟩ := ver3 (f := fun _ => 0) isOpen_univ fun t _ => hv t
  obtain ⟨c1, c2⟩ := ver3 (f := fun _ => 0) isOpen_univ fun t _ => hw t
  have ec : (![fun _ => c, fun _ => b, fun _ => a] : Fin 3 → ℝ → ℝ) = fun i _ => (![c, b, a] : Fin 3 → ℝ) i := by ext i t; fin_cases i <;> rfl
  have a2 := a2 0 (mem_univ 0)
  have b2 := b2 0 (mem_univ 0)
  have c2 := c2 0 (mem_univ 0)
  have q1 : ∀ j, Enacba univ (fun i _ => (![c, b, a] : Fin 3 → ℝ) i) (fun _ => 0) ((![u, v, w] : Fin 3 → ℝ → ℝ) j) := by
    intro j; rw [← ec]; fin_cases j; exacts [red3.1 a1, red3.1 b1, red3.1 c1]
  have q2 : Enacba univ (fun i _ => (![c, b, a] : Fin 3 → ℝ) i) f p := by rw [← ec]; exact red3.1 (ver3 isOpen_univ fun t _ => hp t).1
  have q3 : W ![u, v, w] 0 ≠ 0 := by
    convert hW using 1
    unfold W; congr 1; ext i j
    fin_cases i <;> fin_cases j <;> simp [a2, b2, c2]
  rw [red3, ec, spl (by norm_num) q1 q2 q3]
  constructor
  · rintro ⟨C, h⟩; exact ⟨C 0, C 1, C 2, fun t => by rw [h t, Fin.sum_univ_three]; rfl⟩
  · rintro ⟨A, B, C, h⟩; exact ⟨![A, B, C], fun t => by rw [h t, Fin.sum_univ_three]; rfl⟩

/-- Splošna rešitev homogene enačbe četrtega reda iz štirih verig.
pomozno -/
theorem spl4 {a b c d : ℝ} {g : Fin 4 → Fin 4 → ℝ → ℝ}
    (h : ∀ j t, HasDerivAt (g j 0) (g j 1 t) t ∧ HasDerivAt (g j 1) (g j 2 t) t ∧ HasDerivAt (g j 2) (g j 3 t) t ∧
      HasDerivAt (g j 3) (-(a * g j 3 t) - b * g j 2 t - c * g j 1 t - d * g j 0 t) t)
    (hW : (Matrix.of fun i j => g j i 0).det ≠ 0) (y : ℝ → ℝ) :
    Red4 a b c d y ↔ ∃ C₁ C₂ C₃ C₄ : ℝ, ∀ t, y t = C₁ * g 0 0 t + C₂ * g 1 0 t + C₃ * g 2 0 t + C₄ * g 3 0 t := by
  have hv := fun j => ver4 (h j)
  have ec : (![fun _ => d, fun _ => c, fun _ => b, fun _ => a] : Fin 4 → ℝ → ℝ) = fun i _ => (![d, c, b, a] : Fin 4 → ℝ) i := by ext i t; fin_cases i <;> rfl
  have q1 : ∀ j, Enacba univ (fun i _ => (![d, c, b, a] : Fin 4 → ℝ) i) (fun _ => 0) (g j 0) := fun j => by rw [← ec]; exact red4.1 (hv j).1
  have q3 : W (fun j => g j 0) 0 ≠ 0 := by
    convert hW using 1
    unfold W; congr 1; ext i j
    have := (hv j).2 0
    fin_cases i <;> simp [this]
  rw [red4, ec, spl (by norm_num) q1 (enacba_nic _ _) q3]
  constructor
  · rintro ⟨C, h⟩; exact ⟨C 0, C 1, C 2, C 3, fun t => by rw [h t, Fin.sum_univ_four, add_zero]⟩
  · rintro ⟨A, B, C, D, h⟩; exact ⟨![A, B, C, D], fun t => by rw [h t, Fin.sum_univ_four, add_zero]; rfl⟩

/-! ## Razlaga: od verige do enačbe -/

/-- Zanka treh členov RC: u₂ = (D+1)u₃, u₁ = (D+1)²u₃ in enačba tretjega reda za y = u₃.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#zanka
besedilo: »Vstavimo v prvo enačbo in pišimo $y = u_3$: dobimo $(D+1)^3y = -Ky$, razpisano $$y''' + 3y'' + 3y' + (1+K)\,y = 0.$$« -/
theorem zanka {K : ℝ} {u₁ u₂ u₃ u₁' u₂' u₃' : ℝ → ℝ} (h1 : ∀ t, HasDerivAt u₁ (u₁' t) t ∧ u₁' t + u₁ t = -K * u₃ t)
    (h2 : ∀ t, HasDerivAt u₂ (u₂' t) t ∧ u₂' t + u₂ t = u₁ t) (h3 : ∀ t, HasDerivAt u₃ (u₃' t) t ∧ u₃' t + u₃ t = u₂ t) :
    (∀ t, u₂ t = deriv u₃ t + u₃ t ∧ u₁ t = iteratedDeriv 2 u₃ t + 2 * deriv u₃ t + u₃ t) ∧ Red3 univ 3 3 (1 + K) (fun _ => 0) u₃ := by
  have h := ver3 (I := univ) (a := 3) (b := 3) (c := 1 + K) (f := fun _ => 0) (g := u₃) (g₁ := fun t => u₂ t - u₃ t)
    (g₂ := fun t => u₁ t - 2 * u₂ t + u₃ t) isOpen_univ fun t _ => by
      obtain ⟨a1, a2⟩ := h1 t
      obtain ⟨b1, b2⟩ := h2 t
      obtain ⟨c1, c2⟩ := h3 t
      exact ⟨c1.congr_deriv (by linarith), (b1.sub c1).congr_deriv (by linarith),
        ((a1.sub (b1.const_mul 2)).add c1).congr_deriv (by linarith)⟩
  exact ⟨fun t => ⟨by rw [(h.2 t (mem_univ t)).1]; ring, by rw [(h.2 t (mem_univ t)).1, (h.2 t (mem_univ t)).2]; ring⟩, h.1⟩

example := zanka (K := 8) (u₁ := fun _ => 0) (u₂ := fun _ => 0) (u₃ := fun _ => 0) (u₁' := fun _ => 0) (u₂' := fun _ => 0) (u₃' := fun _ => 0)
  (fun t => ⟨hasDerivAt_const t _, by norm_num⟩) (fun t => ⟨hasDerivAt_const t _, by norm_num⟩) (fun t => ⟨hasDerivAt_const t _, by norm_num⟩)

/-- Obstoj in enoličnost rešitve začetnega problema na celem intervalu I.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#obstoj-enolicnost
besedilo: »Za poljubna števila $b_0, \ldots, b_{n-1}$ obstaja natanko ena rešitev na celem $I$, ki izpolnjuje $y(t_0) = b_0$, $y'(t_0) = b_1$, …, $y^{(n-1)}(t_0) = b_{n-1}$.« -/
theorem obstoj_enolicnost {n : ℕ} (hn : 0 < n) {I : Set ℝ} (hI : IsOpen I) (hc : IsPreconnected I) {a : Fin n → ℝ → ℝ} {f : ℝ → ℝ}
    (ha : ∀ i, ContinuousOn (a i) I) (hf : ContinuousOn f I) {t₀ : ℝ} (h0 : t₀ ∈ I) (b : Fin n → ℝ) :
    ∃ y, (Enacba I a f y ∧ ∀ i : Fin n, iteratedDeriv i y t₀ = b i) ∧
      ∀ z, (Enacba I a f z ∧ ∀ i : Fin n, iteratedDeriv i z t₀ = b i) → ∀ t ∈ I, z t = y t := by
  obtain ⟨Y, h1, h2⟩ := obstoj_lin hI hc (matE_zv ha) (b := fun t => fun i : Fin n => if i.1 + 1 < n then 0 else f t)
    (continuousOn_pi.2 fun i => by split_ifs; exacts [continuousOn_const, hf]) h0 b
  obtain ⟨k1, k2⟩ := of_sis hn hI (sis_lin.2 h1)
  refine ⟨_, ⟨k2, fun i => by rw [k1 i t₀ h0, h2]⟩, fun z hz => enol hn hI hc ha hz.1 k2 h0 fun i => ?_⟩
  rw [hz.2 i, k1 i t₀ h0, h2]

example := obstoj_enolicnost (n := 1) one_pos isOpen_univ isPreconnected_univ (a := fun _ _ => 0) (f := fun _ => 0) (fun _ => continuousOn_const) continuousOn_const
  (mem_univ 0) (fun _ => 0)

/-- Homogena enačba z ničelnimi začetnimi vrednostmi ima samo ničelno rešitev.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#samo-nic
besedilo: »homogena enačba z vsemi začetnimi vrednostmi enakimi nič ima samo rešitev $y = 0$.« -/
theorem samo_nic {n : ℕ} (hn : 0 < n) {I : Set ℝ} (hI : IsOpen I) (hc : IsPreconnected I) {a : Fin n → ℝ → ℝ}
    (ha : ∀ i, ContinuousOn (a i) I) {t₀ : ℝ} (h0 : t₀ ∈ I) {y : ℝ → ℝ} (hy : Enacba I a (fun _ => 0) y) (h : ∀ i : Fin n, iteratedDeriv i y t₀ = 0) :
    ∀ t ∈ I, y t = 0 := enol hn hI hc ha hy (enacba_nic I a) h0 fun i => by rw [h i]; simp

example := samo_nic (n := 1) one_pos isOpen_univ isPreconnected_univ (a := fun _ _ => 0) (fun _ => continuousOn_const) (mem_univ 0) (enacba_nic _ _) (by simp)

/-- y(0) = y'(0) = 0 pri tretjem redu ne zadošča: y''' = 0 ima rešitev t².
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#manjka-podatek
besedilo: »Ni nujno, manjka podatek o $y''(0)$.« -/
theorem manjka_podatek : ∃ y : ℝ → ℝ, Red3 univ 0 0 0 (fun _ => 0) y ∧ y 0 = 0 ∧ deriv y 0 = 0 ∧ iteratedDeriv 2 y 0 = 2 ∧ y ≠ fun _ => 0 := by
  have h := ver3 (I := univ) (a := 0) (b := 0) (c := 0) (f := fun _ => 0) (g := fun t => t ^ 2) (g₁ := fun t => 2 * t) (g₂ := fun _ => 2) isOpen_univ
    fun t _ => ⟨(hasDerivAt_pow 2 t).congr_deriv (by norm_num), ((hasDerivAt_id' t).const_mul 2).congr_deriv (by ring), (hasDerivAt_const t _).congr_deriv (by ring)⟩
  have e := h.2 0 (mem_univ 0)
  exact ⟨_, h.1, by norm_num, by rw [e.1]; norm_num, e.2, fun h => by have := congrFun h 1; norm_num at this⟩

/-- Linearnost leve strani: L[C₁y₁ + C₂y₂] = C₁L[y₁] + C₂L[y₂].
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#linearnost
besedilo: »Zato je $L[C_1y_1 + C_2y_2] = C_1L[y_1] + C_2L[y_2]$.« -/
theorem linearnost {n : ℕ} (hn : 0 < n) {I : Set ℝ} (hI : IsOpen I) {a : Fin n → ℝ → ℝ} {f₁ f₂ y₁ y₂ : ℝ → ℝ} (h1 : Enacba I a f₁ y₁)
    (h2 : Enacba I a f₂ y₂) (C₁ C₂ : ℝ) : Enacba I a (fun t => C₁ * f₁ t + C₂ * f₂ t) (fun t => C₁ * y₁ t + C₂ * y₂ t) := lk2 hn hI h1 h2 C₁ C₂

example := linearnost one_pos isOpen_univ (enacba_nic (n := 1) univ fun _ _ => 0) (enacba_nic (n := 1) univ fun _ _ => 0) 1 1

/-- Superpozicija za homogeno enačbo in poljubno število rešitev.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#superpozicija
besedilo: »Če sta $y_1$ in $y_2$ rešitvi homogene enačbe, je rešitev tudi vsaka njuna **linearna kombinacija**.« -/
theorem superpozicija {n m : ℕ} (hn : 0 < n) {I : Set ℝ} (hI : IsOpen I) {a : Fin n → ℝ → ℝ} {y : Fin m → ℝ → ℝ}
    (h : ∀ j, Enacba I a (fun _ => 0) (y j)) (C : Fin m → ℝ) : Enacba I a (fun _ => 0) (fun t => ∑ j, C j * y j t) := by
  simpa using (komb hn hI h C).1

example := superpozicija (m := 2) one_pos isOpen_univ (fun _ => enacba_nic (n := 1) univ fun _ _ => 0) (fun _ => 1)

/-- Prostor rešitev homogene enačbe kot podprostor funkcij na I. -/
def prostor {n : ℕ} (hn : 0 < n) {I : Set ℝ} (hI : IsOpen I) (a : Fin n → ℝ → ℝ) : Submodule ℝ (I → ℝ) where
  carrier := {u | ∃ y, Enacba I a (fun _ => 0) y ∧ ∀ t : I, u t = y t}
  add_mem' := by
    rintro u v ⟨y, hy, hu⟩ ⟨z, hz, hv⟩
    exact ⟨_, by simpa using lk2 hn hI hy hz 1 1, fun t => by simp [hu, hv]⟩
  zero_mem' := ⟨_, enacba_nic I a, fun _ => rfl⟩
  smul_mem' := by
    rintro c u ⟨y, hy, hu⟩
    exact ⟨_, by simpa using lk2 hn hI hy hy c 0, fun t => by simp [hu]⟩

/-- Izrek: rešitve homogene enačbe reda n tvorijo prostor razsežnosti n.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#razseznost
besedilo: »Rešitve homogene enačbe reda $n$ z zveznimi koeficienti tvorijo vektorski prostor razsežnosti $n$.« -/
theorem razseznost {n : ℕ} (hn : 0 < n) {I : Set ℝ} (hI : IsOpen I) (hc : IsPreconnected I) (hne : I.Nonempty) {a : Fin n → ℝ → ℝ}
    (ha : ∀ i, ContinuousOn (a i) I) : Module.finrank ℝ (prostor hn hI a) = n := by
  obtain ⟨t₀, h0⟩ := hne
  choose S hS _ using fun b => obstoj_enolicnost hn hI hc ha (f := fun _ => 0) continuousOn_const h0 b
  let T : (Fin n → ℝ) →ₗ[ℝ] (I → ℝ) :=
    { toFun := fun b t => S b t
      map_add' := fun b c => by
        obtain ⟨k1, k2⟩ := komb hn hI (g := ![fun _ => 0, fun _ => 0]) (y := ![S b, S c]) (fun j => by fin_cases j; exacts [(hS b).1, (hS c).1]) ![1, 1]
        simp only [Fin.sum_univ_two, Matrix.cons_val_zero, Matrix.cons_val_one, one_mul, add_zero] at k1 k2
        ext t
        exact enol hn hI hc ha (hS _).1 k1 h0 (fun i => by rw [k2 i t₀ h0, (hS _).2, (hS _).2, (hS _).2]; rfl) t t.2
      map_smul' := fun c b => by
        obtain ⟨k1, k2⟩ := komb hn hI (ι := Fin 1) (g := fun _ _ => 0) (y := fun _ => S b) (fun _ => (hS b).1) (fun _ => c)
        simp only [Fin.sum_univ_one, mul_zero] at k1 k2
        ext t
        exact enol hn hI hc ha (hS _).1 k1 h0 (fun i => by rw [k2 i t₀ h0, (hS _).2, (hS _).2]; rfl) t t.2 }
  have hT : Function.Injective T := fun b c h => by
    ext i
    have : S b =ᶠ[𝓝 t₀] S c := by filter_upwards [hI.mem_nhds h0] with s hs using congrFun h ⟨s, hs⟩
    rw [← (hS b).2 i, ← (hS c).2 i, this.iteratedDeriv_eq]
  have hr : LinearMap.range T = prostor hn hI a := by
    ext u
    constructor
    · rintro ⟨b, rfl⟩; exact ⟨S b, (hS b).1, fun _ => rfl⟩
    · rintro ⟨y, hy, hu⟩
      refine ⟨fun i => iteratedDeriv i y t₀, funext fun t => ?_⟩
      rw [hu t]
      exact enol hn hI hc ha (hS _).1 hy h0 (fun i => (hS _).2 i) t t.2
  rw [← hr, LinearMap.finrank_range_of_inj hT]; simp

example := razseznost (n := 1) one_pos isOpen_univ isPreconnected_univ ⟨0, mem_univ 0⟩ (a := fun _ _ => 0) (fun _ => continuousOn_const)

/-- Izrek o determinanti Wronskega: neodvisnost ↔ W(t) ≠ 0 povsod; W je povsod nič ali nikjer.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#wronski
besedilo: »Rešitve $y_1, \ldots, y_n$ iste homogene enačbe reda $n$ z zveznimi koeficienti so linearno neodvisne natanko tedaj, ko je $W(t) \neq 0$ za vsak $t \in I$. Determinanta je bodisi povsod nič bodisi nikjer.« -/
theorem wronski {n : ℕ} (hn : 0 < n) {I : Set ℝ} (hI : IsOpen I) (hc : IsPreconnected I) (hne : I.Nonempty) {a : Fin n → ℝ → ℝ} (ha : ∀ i, ContinuousOn (a i) I)
    {y : Fin n → ℝ → ℝ} (hy : ∀ j, Enacba I a (fun _ => 0) (y j)) :
    ((∀ C : Fin n → ℝ, (∀ t ∈ I, ∑ j, C j * y j t = 0) → C = 0) ↔ ∀ t ∈ I, W y t ≠ 0) ∧ ((∀ t ∈ I, W y t = 0) ∨ ∀ t ∈ I, W y t ≠ 0) := by
  have h := fun t (ht : t ∈ I) => W_nic hn hI hc ha hy ht
  constructor
  · constructor
    · intro k t ht h'
      obtain ⟨C, h1, h2⟩ := (h t ht).1 h'
      exact h1 (k C h2)
    · intro k C hC
      by_contra h'
      obtain ⟨t, ht⟩ := hne
      exact k t ht ((h t ht).2 ⟨C, h', hC⟩)
  · by_cases k : ∃ C : Fin n → ℝ, C ≠ 0 ∧ ∀ s ∈ I, ∑ j, C j * y j s = 0
    · exact Or.inl fun t ht => (h t ht).2 k
    · exact Or.inr fun t ht h' => k ((h t ht).1 h')

example := wronski (n := 1) one_pos isOpen_univ isPreconnected_univ ⟨0, mem_univ 0⟩ (a := fun _ _ => 0) (fun _ => continuousOn_const) (fun _ => enacba_nic _ _)

/-- Splošna rešitev homogene enačbe iz n linearno neodvisnih rešitev.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#splosna-homogena
besedilo: »Če so $y_1, \ldots, y_n$ linearno neodvisne rešitve, je splošna rešitev $$y_h = C_1y_1 + C_2y_2 + \cdots + C_ny_n.$$« -/
theorem splosna_homogena {n : ℕ} (hn : 0 < n) {I : Set ℝ} (hI : IsOpen I) (hc : IsPreconnected I) (hne : I.Nonempty) {a : Fin n → ℝ → ℝ}
    (ha : ∀ i, ContinuousOn (a i) I) {y : Fin n → ℝ → ℝ} (hy : ∀ j, Enacba I a (fun _ => 0) (y j))
    (hL : ∀ C : Fin n → ℝ, (∀ t ∈ I, ∑ j, C j * y j t = 0) → C = 0) :
    (∀ C : Fin n → ℝ, Enacba I a (fun _ => 0) (fun t => ∑ j, C j * y j t)) ∧
      ∀ z, Enacba I a (fun _ => 0) z → ∃ C : Fin n → ℝ, ∀ t ∈ I, z t = ∑ j, C j * y j t := by
  refine ⟨superpozicija hn hI hy, fun z hz => ?_⟩
  obtain ⟨t₀, h0⟩ := hne
  simpa using zgr hn hI hc ha hy (enacba_nic I a) h0 ((wronski hn hI hc ⟨t₀, h0⟩ ha hy).1.1 hL t₀ h0) hz

/-- Konstanta 1 reši y' = 0 in je neodvisna.
pomozno -/
theorem prim1 : (∀ _ : Fin 1, Enacba univ (fun (_ : Fin 1) _ => 0) (fun _ => 0) (fun _ => 1)) ∧ ∀ C : Fin 1 → ℝ, (∀ t ∈ (univ : Set ℝ), ∑ j, C j * (fun _ : ℝ => (1 : ℝ)) t = 0) → C = 0 := by
  refine ⟨fun _ => ⟨fun k hk t _ => ?_, fun t _ => by simp⟩, fun C h => ?_⟩
  · interval_cases k; simp
  · ext i; fin_cases i; simpa using h 0 (mem_univ 0)

example := splosna_homogena one_pos isOpen_univ isPreconnected_univ ⟨0, mem_univ 0⟩ (fun _ => continuousOn_const) (y := fun _ _ => 1) prim1.1 prim1.2

/-- Splošna rešitev nehomogene enačbe je y_h + y_p.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#splosna-nehomogena
besedilo: »Splošna rešitev nehomogene enačbe je $y = y_h + y_p$, kjer je $y_p$ katerakoli **partikularna** (ena sama) rešitev.« -/
theorem splosna_nehomogena {n : ℕ} (hn : 0 < n) {I : Set ℝ} (hI : IsOpen I) {a : Fin n → ℝ → ℝ} {f p : ℝ → ℝ} (hp : Enacba I a f p) (y : ℝ → ℝ) :
    Enacba I a f y ↔ ∃ h, Enacba I a (fun _ => 0) h ∧ y = fun t => h t + p t := by
  constructor
  · intro hy
    exact ⟨fun t => y t - p t, by simpa [sub_eq_add_neg] using lk2 hn hI hy hp 1 (-1), by simp⟩
  · rintro ⟨h, hh, rfl⟩
    simpa using lk2 hn hI hh hp 1 1

example := splosna_nehomogena one_pos isOpen_univ (enacba_nic (n := 1) univ fun _ _ => 0) (fun _ => 0)

/-- W funkcij 1, cos t, sin t je v točki 0 enaka 1.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#w-preizkus
besedilo: »za $1$, $\cos t$, $\sin t$ v točki $t = 0$ dobimo $W = 1$. So neodvisne.« -/
theorem w_preizkus : W ![fun _ => 1, cos, sin] 0 = 1 ∧ ∀ C : Fin 3 → ℝ, (∀ t, ∑ j, C j * (![fun _ => 1, cos, sin] : Fin 3 → ℝ → ℝ) j t = 0) → C = 0 := by
  constructor
  · simp [W, Matrix.det_fin_three, iteratedDeriv_succ, iteratedDeriv_zero]
  · intro C h
    have h1 := h 0
    have h2 := h (π / 2)
    have h3 := h π
    simp [Fin.sum_univ_three] at h1 h2 h3
    ext i; fin_cases i <;> simp <;> linarith

example := w_preizkus.2 0 (by simp)

/-- W(t, sin t) = t cos t − sin t; nič v 0, −π v π, funkciji pa sta neodvisni.
pomozno -/
theorem w_tsin : (∀ t, W ![fun t => t, sin] t = t * cos t - sin t) ∧ W ![fun t => t, sin] 0 = 0 ∧ W ![fun t => t, sin] π = -π := by
  have h : ∀ t, W ![fun t => t, sin] t = t * cos t - sin t := fun t => by
    simp [W, Matrix.det_fin_two, iteratedDeriv_succ, iteratedDeriv_zero]
  exact ⟨h, by rw [h]; simp, by rw [h]; simp⟩

/-- t in sin t sta neodvisni, a na intervalu z 0 nista rešitvi iste enačbe drugega reda.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#t-in-sin
besedilo: »Funkciji $t$ in $\sin t$ torej na intervalu, ki vsebuje $0$, ne moreta biti rešitvi iste take enačbe drugega reda.« -/
theorem t_in_sin {I : Set ℝ} (hI : IsOpen I) (hc : IsPreconnected I) (h0 : (0 : ℝ) ∈ I) :
    (∀ C₁ C₂ : ℝ, (∀ t ∈ I, C₁ * t + C₂ * sin t = 0) → C₁ = 0 ∧ C₂ = 0) ∧
      ¬∃ a : Fin 2 → ℝ → ℝ, (∀ i, ContinuousOn (a i) I) ∧ Enacba I a (fun _ => 0) (fun t => t) ∧ Enacba I a (fun _ => 0) sin := by
  have hL : ∀ C₁ C₂ : ℝ, (∀ t ∈ I, C₁ * t + C₂ * sin t = 0) → C₁ = 0 ∧ C₂ = 0 := by
    intro A B h
    have e : (fun t => A * t + B * sin t) =ᶠ[𝓝 0] fun _ => 0 := by filter_upwards [hI.mem_nhds h0] with s hs using h s hs
    have d1 := e.deriv
    have d2 := d1.deriv.deriv.eq_of_nhds
    have f1 : deriv (fun t => A * t + B * sin t) = fun t => A + B * cos t := by
      ext t; exact ((((hasDerivAt_id' t).const_mul A).add ((hasDerivAt_sin t).const_mul B)).congr_deriv (by ring)).deriv
    have f2 : deriv (fun t => A + B * cos t) = fun t => -B * sin t := by
      ext t; exact ((((hasDerivAt_cos t).const_mul B).const_add A).congr_deriv (by ring)).deriv
    have f3 : deriv (fun t => -B * sin t) = fun t => -B * cos t := by
      ext t; exact ((hasDerivAt_sin t).const_mul (-B)).deriv
    have d0 := d1.eq_of_nhds
    rw [f1] at d0 d2
    rw [f2, f3] at d2
    simp at d0 d2
    exact ⟨by rw [d2] at d0; simpa using d0, d2⟩
  refine ⟨hL, ?_⟩
  rintro ⟨a, ha, h1, h2⟩
  have hw := (wronski two_pos hI hc ⟨0, h0⟩ ha (y := ![fun t => t, sin]) fun j => by fin_cases j; exacts [h1, h2]).1.1 fun C hC => by
    have := hL (C 0) (C 1) fun t ht => by simpa [Fin.sum_univ_two] using hC t ht
    ext i; fin_cases i; exacts [this.1, this.2]
  exact hw 0 h0 w_tsin.2.1

example := t_in_sin isOpen_univ isPreconnected_univ (mem_univ 0)

/-- Naloga 3 (b): W = t cos t − sin t je 0 pri t = 0 in −π pri t = π, zato odgovor ne.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#n3-b
besedilo: »(b) $W = t\cos t - \sin t$ je pri $t = 0$ enaka $0$, pri $t = \pi$ pa $-\pi$. Za rešitvi iste enačbe drugega reda bi morala biti povsod nič ali nikjer. Odgovor je zato: ne.« -/
theorem n3_b : (∀ t, W ![fun t => t, sin] t = t * cos t - sin t) ∧ W ![fun t => t, sin] 0 = 0 ∧ W ![fun t => t, sin] π = -π ∧
    ¬∃ a : Fin 2 → ℝ → ℝ, (∀ i, Continuous (a i)) ∧ Enacba univ a (fun _ => 0) (fun t => t) ∧ Enacba univ a (fun _ => 0) sin :=
  ⟨w_tsin.1, w_tsin.2.1, w_tsin.2.2, fun ⟨a, ha, h⟩ => (t_in_sin isOpen_univ isPreconnected_univ (mem_univ 0)).2 ⟨a, fun i => (ha i).continuousOn, h⟩⟩

/-- Dokaz izreka: W(t₀) = 0 da netrivialno kombinacijo, ki je nič na I, odvisnost pa W = 0 povsod.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#wronski-dokaz
besedilo: »Po izreku o enoličnosti je $y = 0$ na $I$, torej so rešitve odvisne.« -/
theorem wronski_dokaz {n : ℕ} (hn : 0 < n) {I : Set ℝ} (hI : IsOpen I) (hc : IsPreconnected I) {a : Fin n → ℝ → ℝ} (ha : ∀ i, ContinuousOn (a i) I)
    {y : Fin n → ℝ → ℝ} (hy : ∀ j, Enacba I a (fun _ => 0) (y j)) {t₀ : ℝ} (h0 : t₀ ∈ I) :
    (W y t₀ = 0 → ∃ C : Fin n → ℝ, C ≠ 0 ∧ ∀ s ∈ I, ∑ j, C j * y j s = 0) ∧
      ((∃ C : Fin n → ℝ, C ≠ 0 ∧ ∀ s ∈ I, ∑ j, C j * y j s = 0) → ∀ t ∈ I, W y t = 0) :=
  ⟨(W_nic hn hI hc ha hy h0).1, fun h _ ht => (W_nic hn hI hc ha hy ht).2 h⟩

example := wronski_dokaz one_pos isOpen_univ isPreconnected_univ (fun _ => continuousOn_const) (y := fun _ _ => 1) prim1.1 (mem_univ 0)

/-- Liouvillova formula: W' = −a_{n−1}W in W(t) = W(t₀)·exp(−∫a_{n−1}).
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#liouville
besedilo: »Za $n$ rešitev homogene enačbe velja $W' = -a_{n-1}(t)W$, torej $$W(t) = W(t_0)\,e^{-\int_{t_0}^{t}a_{n-1}(\tau)\,d\tau}.$$« -/
theorem liouville {n : ℕ} {I : Set ℝ} (hI : IsOpen I) (hc : IsPreconnected I) {a : Fin (n + 1) → ℝ → ℝ} (ha : ContinuousOn (a (Fin.last n)) I)
    {y : Fin (n + 1) → ℝ → ℝ} (hy : ∀ j, Enacba I a (fun _ => 0) (y j)) {t₀ : ℝ} (h0 : t₀ ∈ I) :
    (∀ t ∈ I, HasDerivAt (W y) (-a (Fin.last n) t * W y t) t) ∧ ∀ t ∈ I, W y t = W y t₀ * exp (-∫ s in t₀..t, a (Fin.last n) s) := by
  have hW : ∀ t ∈ I, HasDerivAt (W y) (-a (Fin.last n) t * W y t) t := by
    intro t ht
    have h := det_odvod (M := fun t => Matrix.of fun i j : Fin (n + 1) => iteratedDeriv i (y j) t)
      (M' := fun i j => iteratedDeriv (i.1 + 1) (y j) t) (t := t) fun i j => by
        simp only [Matrix.of_apply]
        exact ((hy j).1 i i.2 t ht).hasDerivAt.congr_deriv (by rw [← iteratedDeriv_succ])
    refine h.congr_deriv ?_
    rw [Finset.sum_eq_single (Fin.last n)]
    · have e : (fun j => iteratedDeriv ((Fin.last n).1 + 1) (y j) t) =
          ∑ k, (-a k t) • (Matrix.of fun i j : Fin (n + 1) => iteratedDeriv i (y j) t) k := by
        ext j
        have := (hy j).2 t ht
        simp only [Finset.sum_apply, Pi.smul_apply, Matrix.of_apply, smul_eq_mul, neg_mul, Finset.sum_neg_distrib, Fin.val_last]
        linarith
      rw [e, Matrix.det_updateRow_sum]; rfl
    · intro i _ hi
      have hi' : i.1 + 1 < n + 1 := by have := Fin.val_lt_last hi; omega
      refine Matrix.det_zero_of_row_eq (i := i) (j := ⟨i.1 + 1, hi'⟩) (fun e => by have := congrArg Fin.val e; simp at this) ?_
      rw [Matrix.updateRow_self, Matrix.updateRow_ne (fun e => by have := congrArg Fin.val e; simp at this)]
      rfl
    · simp
  refine ⟨hW, fun t ht => ?_⟩
  have hP := primitivna hI hc ha h0
  have hz : ∀ t ∈ I, HasDerivAt (fun t => W y t * exp (∫ s in t₀..t, a (Fin.last n) s)) 0 t := fun t ht =>
    ((hW t ht).mul (hP t ht).exp).congr_deriv (by ring)
  have := hI.is_const_of_deriv_eq_zero hc (fun x hx => (hz x hx).differentiableAt.differentiableWithinAt) (fun x hx => (hz x hx).deriv) ht h0
  simp only [intervalIntegral.integral_same, exp_zero, mul_one] at this
  rw [← this, mul_assoc, ← exp_add]; simp

example := liouville (n := 1) isOpen_univ isPreconnected_univ (a := fun _ _ => 0) continuousOn_const (fun _ => enacba_nic _ _) (mem_univ 0)

/-- Variacija konstant: pogoji Σ C'ⱼ yⱼ⁽ⁱ⁾ = 0 (i < n−1) in Σ C'ⱼ yⱼ⁽ⁿ⁻¹⁾ = f dajo rešitev Σ Cⱼ(t)yⱼ.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#variacija
besedilo: »Prva pogoja poskrbita, da se $y'$ in $y''$ odvajata, kot da so $C_i$ konstante. V $y'''$ tako ostane le en dodaten člen, ki ga tretji pogoj izenači z $f$.« -/
theorem variacija {n : ℕ} (hn : 0 < n) {I : Set ℝ} (hI : IsOpen I) {a : Fin n → ℝ → ℝ} {f : ℝ → ℝ} {y C C' : Fin n → ℝ → ℝ}
    (hy : ∀ j, Enacba I a (fun _ => 0) (y j)) (hC : ∀ j, ∀ t ∈ I, HasDerivAt (C j) (C' j t) t)
    (h : ∀ t ∈ I, ∀ i : Fin n, ∑ j, C' j t * iteratedDeriv i (y j) t = if i.1 + 1 < n then 0 else f t) :
    Enacba I a f (fun t => ∑ j, C j t * y j t) ∧
      ∀ i : Fin n, ∀ t ∈ I, iteratedDeriv i (fun t => ∑ j, C j t * y j t) t = ∑ j, C j t * iteratedDeriv i (y j) t := by
  have hs : Sis I a f (fun t => ∑ j, C j t • fun i : Fin n => iteratedDeriv i (y j) t) := by
    intro t ht
    refine (HasDerivAt.fun_sum fun j _ => (hC j t ht).smul (sis_of (hy j) t ht)).congr_deriv ?_
    ext i
    simp only [Finset.sum_apply, Pi.smul_apply, Pi.add_apply, smul_eq_mul, Finset.sum_add_distrib, h t ht i]
    split_ifs
    · simp
    · simp only [mul_sub, Finset.sum_sub_distrib, Finset.mul_sum, mul_zero, Finset.sum_const_zero]
      rw [Finset.sum_comm]
      have : ∀ u v : ℝ, u = v → 0 - u + f t = f t - v := fun u v e => by rw [e]; ring
      exact this _ _ (Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by ring)
  have := of_sis hn hI hs
  simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, iteratedDeriv_zero] at this
  exact ⟨this.2, this.1⟩

example := variacija one_pos isOpen_univ (I := univ) (a := fun _ _ => 0) (f := fun _ => 0) (y := fun _ _ => 0) (C := fun _ _ => 0) (C' := fun _ _ => 0)
  (fun _ => enacba_nic _ _) (fun _ t _ => hasDerivAt_const t _) (by simp)

/-- Pri W ≠ 0 so C'₁, …, C'ₙ enolično določeni.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#variacija-enolicno
besedilo: »Determinanta sistema je $W \neq 0$, zato so $C_i'$ enolično določeni.« -/
theorem variacija_enolicno {n : ℕ} {y : Fin n → ℝ → ℝ} {t : ℝ} (hW : W y t ≠ 0) (r : Fin n → ℝ) :
    ∃! c : Fin n → ℝ, ∀ i : Fin n, ∑ j, c j * iteratedDeriv i (y j) t = r i := by
  have hu : IsUnit (Matrix.of fun i j : Fin n => iteratedDeriv i (y j) t).det := isUnit_iff_ne_zero.2 hW
  have e : ∀ c : Fin n → ℝ, (∀ i : Fin n, ∑ j, c j * iteratedDeriv i (y j) t = r i) ↔ (Matrix.of fun i j : Fin n => iteratedDeriv i (y j) t).mulVec c = r := fun c => by
    rw [funext_iff]
    refine forall_congr' fun i => ?_
    simp only [Matrix.mulVec, dotProduct, Matrix.of_apply, mul_comm]
  refine ⟨(Matrix.of fun i j : Fin n => iteratedDeriv i (y j) t)⁻¹.mulVec r, (e _).2 ?_, fun c hc => ?_⟩
  · rw [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv _ hu, Matrix.one_mulVec]
  · rw [← (e c).1 hc, Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul _ hu, Matrix.one_mulVec]

example := variacija_enolicno (y := ![fun _ => 1, cos, sin]) (t := 0) (by rw [w_preizkus.1]; norm_num) (fun _ => 0)

/-! ## Orodja: operator P(D) na gladkih funkcijah -/

section gladke
variable (𝕜 : Type*) [RCLike 𝕜]

/-- Gladke funkcije ℝ → 𝕜 (𝕜 = ℝ ali ℂ). -/
def Gl : Submodule 𝕜 (ℝ → 𝕜) where
  carrier := {u | ContDiff ℝ ∞ u}
  add_mem' {u v} hu hv := by
    show ContDiff ℝ ∞ fun t => u t + v t
    exact ContDiff.add hu hv
  zero_mem' := by
    show ContDiff ℝ ∞ fun _ => (0 : 𝕜)
    exact contDiff_const
  smul_mem' c u hu := by
    show ContDiff ℝ ∞ fun t => c * u t
    exact contDiff_const.mul hu

variable {𝕜}

/-- Gladka funkcija je odvedljiva.
pomozno -/
theorem god (u : Gl 𝕜) (t : ℝ) : HasDerivAt u.1 (deriv u.1 t) t := ((contDiff_infty_iff_deriv.1 u.2).1 t).hasDerivAt

variable (𝕜) in
/-- Operator odvajanja D. -/
noncomputable def D : Module.End 𝕜 (Gl 𝕜) where
  toFun u := ⟨deriv u.1, (contDiff_infty_iff_deriv.1 u.2).2⟩
  map_add' u v := Subtype.ext (funext fun t => ((god u t).add (god v t)).deriv)
  map_smul' c u := Subtype.ext (funext fun t => ((god u t).const_mul c).deriv)

/-- Potence operatorja D so višji odvodi.
pomozno -/
theorem D_pow (k : ℕ) (u : Gl 𝕜) : ((D 𝕜 ^ k) u).1 = iteratedDeriv k u.1 := by
  induction k with
  | zero => simp
  | succ k ih => rw [pow_succ', mul_apply_eq_comp, iteratedDeriv_succ, ← ih]; rfl

/-- Leva stran L[u] = u⁽ⁿ⁾ + a_{n−1}u⁽ⁿ⁻¹⁾ + ⋯ + a₀u s konstantnimi koeficienti. -/
noncomputable def L {n : ℕ} (a : Fin n → 𝕜) (u : ℝ → 𝕜) (t : ℝ) : 𝕜 := iteratedDeriv n u t + ∑ i : Fin n, a i * iteratedDeriv i u t

/-- Karakteristični polinom P(λ) = λⁿ + a_{n−1}λⁿ⁻¹ + ⋯ + a₀. -/
noncomputable def karP {n : ℕ} (a : Fin n → 𝕜) : 𝕜[X] := Polynomial.X ^ n + ∑ i : Fin n, Polynomial.C (a i) * Polynomial.X ^ (i : ℕ)

/-- L[u] = P(D)[u].
pomozno -/
theorem L_eq {n : ℕ} (a : Fin n → 𝕜) (u : Gl 𝕜) (t : ℝ) : (Polynomial.aeval (D 𝕜) (karP a) u).1 t = L a u.1 t := by
  have h : Polynomial.aeval (D 𝕜) (karP a) u = (D 𝕜 ^ n) u + ∑ i : Fin n, a i • (D 𝕜 ^ (i : ℕ)) u := by
    simp [karP, map_sum, Module.algebraMap_end_eq_smul_id]
  rw [h, L]
  simp [D_pow]

/-- Vodilni koeficient karakterističnega polinoma je 1, stopnja n.
pomozno -/
theorem karP_monic {n : ℕ} (a : Fin n → 𝕜) : (karP a).Monic ∧ (karP a).natDegree = n := by
  have h : (∑ i : Fin n, Polynomial.C (a i) * Polynomial.X ^ (i : ℕ)).degree < (n : WithBot ℕ) :=
    Polynomial.degree_sum_fin_lt a
  exact ⟨Polynomial.monic_X_pow_add h, by rw [karP, Polynomial.natDegree_add_eq_left_of_degree_lt (by simpa using h)]; simp⟩

/-- Množenje z gladko funkcijo e. -/
def mn {e : ℝ → 𝕜} (he : ContDiff ℝ ∞ e) : Module.End 𝕜 (Gl 𝕜) where
  toFun u := ⟨fun t => e t * u.1 t, he.mul u.2⟩
  map_add' _ _ := Subtype.ext (funext fun _ => mul_add _ _ _)
  map_smul' c u := Subtype.ext (funext fun t => by simp [mul_left_comm])

/-- Prehod čez operator, ki izmenja D₁ in D₂.
pomozno -/
theorem aeval_prehod {M N : Type*} [AddCommGroup M] [Module 𝕜 M] [AddCommGroup N] [Module 𝕜 N] {D₁ : Module.End 𝕜 M} {D₂ : Module.End 𝕜 N} {T : M →ₗ[𝕜] N}
    (h : ∀ u, D₂ (T u) = T (D₁ u)) (P : 𝕜[X]) (u : M) : Polynomial.aeval D₂ P (T u) = T (Polynomial.aeval D₁ P u) := by
  have hp : ∀ k u, (D₂ ^ k) (T u) = T ((D₁ ^ k) u) := fun k => by
    induction k with
    | zero => simp
    | succ k ih => intro u; rw [pow_succ, pow_succ, mul_apply_eq_comp, mul_apply_eq_comp, h, ih]
  induction P using Polynomial.induction_on' with
  | add p q hp hq => simp [hp, hq]
  | monomial k c => simp [Polynomial.aeval_monomial, hp, Module.algebraMap_end_eq_smul_id]

/-- Pravilo premika za poljuben e z e' = λe.
pomozno -/
theorem premik {e : ℝ → 𝕜} (he : ContDiff ℝ ∞ e) {l : 𝕜} (hd : ∀ t, HasDerivAt e (l * e t) t) (P : 𝕜[X]) (u : Gl 𝕜) :
    Polynomial.aeval (D 𝕜) P (mn he u) = mn he (Polynomial.aeval (D 𝕜) (P.comp (Polynomial.X + Polynomial.C l)) u) := by
  rw [Polynomial.aeval_comp]
  refine aeval_prehod (fun v => ?_) P u
  refine Subtype.ext (funext fun t => ?_)
  refine ((hd t).mul (god v t)).deriv.trans ?_
  simp [mn, D, Module.algebraMap_end_eq_smul_id]; ring

/-- Polinom kot gladka funkcija. -/
noncomputable def pol : 𝕜[X] →ₗ[𝕜] Gl 𝕜 where
  toFun q := ⟨fun t => q.eval (t : 𝕜), by
    have h : ContDiff ℝ ∞ fun t : ℝ => (t : 𝕜) := (RCLike.ofRealCLM (K := 𝕜)).contDiff
    simp only [Polynomial.eval_eq_sum_range]
    exact ContDiff.sum fun i _ => contDiff_const.mul (h.pow i)⟩
  map_add' _ _ := Subtype.ext (funext fun _ => by simp)
  map_smul' _ _ := Subtype.ext (funext fun _ => by simp)

/-- D polinoma je njegov odvod.
pomozno -/
theorem D_pol (q : 𝕜[X]) : D 𝕜 (pol q) = pol (Polynomial.derivative q) := by
  refine Subtype.ext (funext fun t => ?_)
  have h : HasDerivAt (fun t : ℝ => (t : 𝕜)) 1 t := by simpa using (RCLike.ofRealCLM (K := 𝕜)).hasDerivAt (x := t)
  exact ((q.hasDerivAt (t : 𝕜)).scomp t h).deriv.trans (by simp [pol])

/-- Polinom, ki je na vsej osi nič, je ničelni polinom.
pomozno -/
theorem pol_inj {q : 𝕜[X]} (h : ∀ t : ℝ, q.eval (t : 𝕜) = 0) : q = 0 := by
  refine Polynomial.eq_zero_of_infinite_isRoot q ((Set.infinite_range_of_injective (f := fun t : ℝ => (t : 𝕜)) RCLike.ofReal_injective).mono ?_)
  rintro _ ⟨t, rfl⟩; exact h t

/-- R(D) na konstanti.
pomozno -/
theorem aeval_konst (R : 𝕜[X]) (c : 𝕜) : Polynomial.aeval (D 𝕜) R (pol (Polynomial.C c)) = pol (Polynomial.C (R.coeff 0 * c)) := by
  conv_lhs => rw [← Polynomial.divX_mul_X_add R]
  rw [map_add, map_mul, LinearMap.add_apply, mul_apply_eq_comp, Polynomial.aeval_X, D_pol, Polynomial.derivative_C, map_zero, map_zero, zero_add,
    Polynomial.aeval_C, Module.algebraMap_end_apply, ← map_smul, Polynomial.smul_C, smul_eq_mul]

/-- Premik μ v 0: iz (X − μ)ˢ ∣ P sledi P(X + μ) = Xˢ·R, P⁽ˢ⁾(μ) = s!·R(0).
pomozno -/
theorem premik_faktor {P : 𝕜[X]} {μ : 𝕜} {s : ℕ} (h : (Polynomial.X - Polynomial.C μ) ^ s ∣ P) :
    ∃ R, P.comp (Polynomial.X + Polynomial.C μ) = R * Polynomial.X ^ s ∧ (Polynomial.derivative^[s] P).eval μ = s.factorial * R.coeff 0 := by
  obtain ⟨Q, rfl⟩ := h
  have e : ((Polynomial.X - Polynomial.C μ) ^ s * Q).comp (Polynomial.X + Polynomial.C μ) = Q.comp (Polynomial.X + Polynomial.C μ) * Polynomial.X ^ s := by
    simp [Polynomial.mul_comp, Polynomial.pow_comp, mul_comm]
  refine ⟨_, e, ?_⟩
  have h1 := Polynomial.taylor_coeff μ ((Polynomial.X - Polynomial.C μ) ^ s * Q) s
  rw [Polynomial.taylor_apply, e, Polynomial.coeff_mul_X_pow', ite_eq_left le_rfl, Nat.sub_self] at h1
  rw [h1, ← Polynomial.factorial_smul_hasseDeriv]
  simp

/-- P(D)[tˢe] = P⁽ˢ⁾(μ)·e, če je μ vsaj s-kratna ničla.
pomozno -/
theorem resonanca_op {e : ℝ → 𝕜} (he : ContDiff ℝ ∞ e) {μ : 𝕜} (hd : ∀ t, HasDerivAt e (μ * e t) t) {P : 𝕜[X]} {s : ℕ}
    (h : (Polynomial.X - Polynomial.C μ) ^ s ∣ P) :
    Polynomial.aeval (D 𝕜) P (mn he (pol (Polynomial.X ^ s))) = mn he (pol (Polynomial.C ((Polynomial.derivative^[s] P).eval μ))) := by
  obtain ⟨R, h1, h2⟩ := premik_faktor h
  have h3 : ∀ q : 𝕜[X], ∀ k, (D 𝕜 ^ k) (pol q) = pol (Polynomial.derivative^[k] q) := fun q k => by
    induction k with
    | zero => simp
    | succ k ih => rw [pow_succ', mul_apply_eq_comp, ih, D_pol, Function.iterate_succ_apply']
  rw [premik he hd, h1, map_mul, mul_apply_eq_comp, map_pow, Polynomial.aeval_X, h3, Polynomial.iterate_derivative_X_pow_eq_C_mul, Nat.sub_self, pow_zero,
    mul_one, aeval_konst, h2, Nat.descFactorial_self, mul_comm]

/-- Ničla polinoma P(D) v obliki tʲe pri j < m.
pomozno -/
theorem veckratna_op {e : ℝ → 𝕜} (he : ContDiff ℝ ∞ e) {μ : 𝕜} (hd : ∀ t, HasDerivAt e (μ * e t) t) {P : 𝕜[X]} {m : ℕ}
    (h : (Polynomial.X - Polynomial.C μ) ^ m ∣ P) {q : 𝕜[X]} (hq : q.degree < m) : Polynomial.aeval (D 𝕜) P (mn he (pol q)) = 0 := by
  obtain ⟨R, h1, -⟩ := premik_faktor h
  have h3 : ∀ k, (D 𝕜 ^ k) (pol q) = pol (Polynomial.derivative^[k] q) := fun k => by
    induction k with
    | zero => simp
    | succ k ih => rw [pow_succ', mul_apply_eq_comp, ih, D_pol, Function.iterate_succ_apply']
  have h4 : Polynomial.derivative^[m] q = 0 := by
    by_cases h0 : q = 0
    · simp [h0]
    · exact Polynomial.iterate_derivative_eq_zero ((Polynomial.natDegree_lt_iff_degree_lt h0).2 hq)
  rw [premik he hd, h1, map_mul, mul_apply_eq_comp, map_pow, Polynomial.aeval_X, h3, h4]; simp

/-- Dᵐu = 0 natanko pri polinomih stopnje manj kot m (smer v desno).
pomozno -/
theorem ker_pow (m : ℕ) : ∀ u : Gl 𝕜, (D 𝕜 ^ m) u = 0 → ∃ q : 𝕜[X], q.degree < m ∧ u = pol q := by
  induction m with
  | zero => intro u h; exact ⟨0, by simp, by simpa using h⟩
  | succ m ih =>
    intro u h
    obtain ⟨q, hq, e⟩ := ih (D 𝕜 u) (by rw [← mul_apply_eq_comp, ← pow_succ]; exact h)
    let Q : 𝕜[X] := ∑ k ∈ Finset.range m, Polynomial.monomial (k + 1) (q.coeff k / (k + 1))
    have hQ : Polynomial.derivative Q = q := by
      have hs : q = ∑ k ∈ Finset.range m, Polynomial.monomial k (q.coeff k) := by
        ext k
        simp only [Polynomial.finsetSum_coeff, Polynomial.coeff_monomial, Finsupp.single_apply, Finset.sum_ite_eq', Finset.mem_range]
        split_ifs with h
        · rfl
        · exact Polynomial.coeff_eq_zero_of_degree_lt (hq.trans_le (by exact_mod_cast not_lt.1 h))
      conv_rhs => rw [hs]
      simp only [Q, map_sum, Polynomial.derivative_monomial]
      refine Finset.sum_congr rfl fun k _ => ?_
      have : (k : 𝕜) + 1 ≠ 0 := by exact_mod_cast Nat.succ_ne_zero k
      simp [this]
    have hz : ∀ t, HasDerivAt (fun t => u.1 t - (pol Q).1 t) 0 t := fun t => by
      refine ((god u t).sub (god (pol Q) t)).congr_deriv ?_
      have e1 : deriv u.1 t = (pol q).1 t := congrFun (congrArg Subtype.val e) t
      have e2 : deriv (pol Q).1 t = (pol (Polynomial.derivative Q)).1 t := congrFun (congrArg Subtype.val (D_pol Q)) t
      rw [e1, e2, hQ, sub_self]
    have hk := is_const_of_deriv_eq_zero (fun t => (hz t).differentiableAt) (fun t => (hz t).deriv)
    refine ⟨Q + Polynomial.C (u.1 0 - (pol Q).1 0), ?_, Subtype.ext (funext fun t => ?_)⟩
    · refine (Polynomial.degree_add_le _ _).trans_lt (max_lt ?_ (Polynomial.degree_C_le.trans_lt (by exact_mod_cast Nat.succ_pos m)))
      refine (Polynomial.degree_sum_le _ _).trans_lt ((Finset.sup_lt_iff (WithBot.bot_lt_coe _)).2 fun k hk => ?_)
      exact (Polynomial.degree_monomial_le _ _).trans_lt (by exact_mod_cast Nat.succ_lt_succ (Finset.mem_range.1 hk))
    · have := hk t 0
      rw [map_add, Submodule.coe_add, Pi.add_apply, show (pol (Polynomial.C (u.1 0 - (pol Q).1 0))).1 t = u.1 0 - (pol Q).1 0 by simp [pol], ← this]
      ring
end gladke

/-! ## Orodja: kompleksna eksponentna funkcija in vse rešitve -/

/-- Funkcija e^(λt) za kompleksen λ. -/
noncomputable def ek (l : ℂ) (t : ℝ) : ℂ := Complex.exp (l * t)

/-- e^(λt) je gladka z odvodom λe^(λt) in nikoli nič.
pomozno -/
theorem ek_gl (l : ℂ) : ContDiff ℝ ∞ (ek l) := (contDiff_const.mul Complex.ofRealCLM.contDiff).cexp

/-- Odvod e^(λt).
pomozno -/
theorem ek_od (l : ℂ) (t : ℝ) : HasDerivAt (ek l) (l * ek l t) t := by
  have h : HasDerivAt (fun t : ℝ => (t : ℂ)) 1 t := by simpa using (hasDerivAt_id' t).ofReal_comp
  exact ((h.const_mul l).cexp).congr_deriv (by rw [ek]; ring)

/-- Jedro (D − λ)ᵐ so polinomi stopnje < m, pomnoženi z e^(λt).
pomozno -/
theorem ker_ena (l : ℂ) (m : ℕ) (u : Gl ℂ) (h : Polynomial.aeval (D ℂ) ((Polynomial.X - Polynomial.C l) ^ m) u = 0) :
    ∃ q : ℂ[X], q.degree < m ∧ u = mn (ek_gl l) (pol q) := by
  have e : u = mn (ek_gl l) (mn (ek_gl (-l)) u) := Subtype.ext (funext fun t => by
    change u.1 t = ek l t * (ek (-l) t * u.1 t)
    rw [← mul_assoc, ek, ek, ← Complex.exp_add]; simp)
  rw [e, premik (ek_gl l) (ek_od l)] at h
  have h2 : (D ℂ ^ m) (mn (ek_gl (-l)) u) = 0 := by
    have := congrArg Subtype.val h
    refine Subtype.ext (funext fun t => ?_)
    have h3 := congrFun this t
    simp only [Polynomial.pow_comp, Polynomial.sub_comp, Polynomial.X_comp, Polynomial.C_comp, add_sub_cancel_right, map_pow, Polynomial.aeval_X] at h3
    exact (mul_eq_zero.1 h3).resolve_left (Complex.exp_ne_zero _)
  obtain ⟨q, hq, h3⟩ := ker_pow m _ h2
  exact ⟨q, hq, by rw [← h3]; exact e⟩

/-- Polinomi (X − a)ᴹ in ∏(X − λ)ᴺ brez skupne ničle so tuji.
pomozno -/
theorem tuja {S : Finset ℂ} {a : ℂ} (ha : a ∉ S) (m : ℂ → ℕ) (k : ℕ) :
    IsCoprime ((Polynomial.X - Polynomial.C a) ^ k) (∏ l ∈ S, (Polynomial.X - Polynomial.C l) ^ m l) :=
  IsCoprime.prod_right fun _ hl => IsCoprime.pow (Polynomial.isCoprime_X_sub_C_of_isUnit_sub (isUnit_iff_ne_zero.2 (sub_ne_zero.2 fun h => ha (h ▸ hl))))

/-- Vse kompleksne rešitve za produkt potenc.
pomozno -/
theorem ker_prod (m : ℂ → ℕ) (S : Finset ℂ) : ∀ u : Gl ℂ, Polynomial.aeval (D ℂ) (∏ l ∈ S, (Polynomial.X - Polynomial.C l) ^ m l) u = 0 →
    ∃ q : ℂ → ℂ[X], (∀ l, (q l).degree < m l ∨ q l = 0) ∧ u = ∑ l ∈ S, mn (ek_gl l) (pol (q l)) := by
  induction S using Finset.induction_on with
  | empty => intro u h; exact ⟨fun _ => 0, fun _ => Or.inr rfl, by simpa using h⟩
  | insert a S ha ih =>
    intro u h
    rw [Finset.prod_insert ha] at h
    have h' : u ∈ LinearMap.ker (Polynomial.aeval (D ℂ) ((Polynomial.X - Polynomial.C a) ^ m a * ∏ l ∈ S, (Polynomial.X - Polynomial.C l) ^ m l)) := h
    rw [← Polynomial.sup_ker_aeval_eq_ker_aeval_mul_of_coprime (D ℂ) (tuja ha m (m a)), Submodule.mem_sup] at h'
    obtain ⟨v, hv, w, hw, rfl⟩ := h'
    obtain ⟨p, hp, rfl⟩ := ker_ena a (m a) v hv
    obtain ⟨q, hq, rfl⟩ := ih w hw
    refine ⟨Function.update q a p, fun l => ?_, ?_⟩
    · by_cases hl : l = a
      · subst hl; rw [Function.update_self]; exact Or.inl hp
      · rw [Function.update_of_ne hl]; exact hq l
    · rw [Finset.sum_insert ha, Function.update_self]
      congr 1
      exact Finset.sum_congr rfl fun l hl => by rw [Function.update_of_ne (by rintro rfl; exact ha hl)]

/-- Funkcije q_λ(t)e^(λt) pri različnih λ so neodvisne.
pomozno -/
theorem neodv (S : Finset ℂ) : ∀ q : ℂ → ℂ[X], ∑ l ∈ S, mn (ek_gl l) (pol (q l)) = 0 → ∀ l ∈ S, q l = 0 := by
  induction S using Finset.induction_on with
  | empty => simp
  | insert a S ha ih =>
    intro q h
    rw [Finset.sum_insert ha] at h
    let N : ℂ → ℕ := fun l => (q l).natDegree + 1
    have hN : ∀ l, (q l).degree < N l := fun l => Polynomial.degree_le_natDegree.trans_lt (by exact_mod_cast Nat.lt_succ_self _)
    have h1 : mn (ek_gl a) (pol (q a)) ∈ LinearMap.ker (Polynomial.aeval (D ℂ) ((Polynomial.X - Polynomial.C a) ^ N a)) :=
      veckratna_op (ek_gl a) (ek_od a) dvd_rfl (hN a)
    have h2 : ∑ l ∈ S, mn (ek_gl l) (pol (q l)) ∈ LinearMap.ker (Polynomial.aeval (D ℂ) (∏ l ∈ S, (Polynomial.X - Polynomial.C l) ^ N l)) :=
      Submodule.sum_mem _ fun l hl => veckratna_op (ek_gl l) (ek_od l) (Finset.dvd_prod_of_mem (fun l => (Polynomial.X - Polynomial.C l) ^ N l) hl) (hN l)
    have h0 : mn (ek_gl a) (pol (q a)) = 0 := by
      refine Submodule.disjoint_def.1 (Polynomial.disjoint_ker_aeval_of_isCoprime (D ℂ) (tuja ha N (N a))) _ h1 ?_
      rw [eq_neg_of_add_eq_zero_left h]; exact Submodule.neg_mem _ h2
    have ha0 : q a = 0 := pol_inj fun t => (mul_eq_zero.1 (congrFun (congrArg Subtype.val h0) t)).resolve_left (Complex.exp_ne_zero _)
    rw [h0, zero_add] at h
    intro l hl
    rcases Finset.mem_insert.1 hl with rfl | hl
    exacts [ha0, ih q h l hl]

/-- Vse kompleksne rešitve P(D)u = 0.
pomozno -/
theorem ker_vse {P : ℂ[X]} (hP : P ≠ 0) (u : Gl ℂ) : Polynomial.aeval (D ℂ) P u = 0 ↔
    ∃ q : ℂ → ℂ[X], (∀ l, (q l).degree < P.rootMultiplicity l) ∧ u = ∑ l ∈ P.roots.toFinset, mn (ek_gl l) (pol (q l)) := by
  constructor
  · intro h
    have e : P = Polynomial.C P.leadingCoeff * ∏ l ∈ P.roots.toFinset, (Polynomial.X - Polynomial.C l) ^ P.rootMultiplicity l := by
      conv_lhs => rw [← Polynomial.C_leadingCoeff_mul_prod_multiset_X_sub_C (p := P) (IsAlgClosed.card_roots_eq_natDegree)]
      rw [Finset.prod_multiset_map_count]
      simp [Polynomial.count_roots]
    rw [e, map_mul, Polynomial.aeval_C, mul_apply_eq_comp, Module.algebraMap_end_apply] at h
    obtain ⟨q, hq, hu⟩ := ker_prod _ _ u ((smul_eq_zero.1 h).resolve_left (by simpa using hP))
    refine ⟨fun l => if l ∈ P.roots.toFinset then q l else 0, fun l => ?_, ?_⟩
    · dsimp only
      split_ifs with hl
      · rcases hq l with h | h
        · exact h
        · rw [h, Polynomial.degree_zero]; exact WithBot.bot_lt_coe _
      · rw [Polynomial.degree_zero]; exact WithBot.bot_lt_coe _
    · rw [hu]; exact Finset.sum_congr rfl fun l hl => by simp only [hl, ite_true]
  · rintro ⟨q, hq, rfl⟩
    rw [map_sum]
    exact Finset.sum_eq_zero fun l _ => veckratna_op (ek_gl l) (ek_od l) (Polynomial.pow_rootMultiplicity_dvd P l) (hq l)

/-! ## Orodja: realne rešitve in kompleksni zapis -/

/-- Rešitev homogene enačbe s konstantnimi koeficienti je gladka.
pomozno -/
theorem gladka {n : ℕ} (hn : 0 < n) {a : Fin n → ℝ} {y : ℝ → ℝ} (h : Enacba univ (fun i _ => a i) (fun _ => 0) y) : ContDiff ℝ ∞ y := by
  have hs := sis_lin.1 (sis_of h)
  set A := LinearMap.toContinuousLinearMap (Matrix.toLin' (matE a))
  set Y : ℝ → Fin n → ℝ := fun t i => iteratedDeriv i y t
  have hd : ∀ t, HasDerivAt Y (A (Y t)) t := fun t => (hs t (mem_univ t)).congr_deriv (by
    ext i; simp [A, Y])
  have hk : ∀ k : ℕ, ContDiff ℝ k Y := fun k => by
    induction k with
    | zero => exact contDiff_zero.2 (continuous_iff_continuousAt.2 fun t => (hd t).continuousAt)
    | succ k ih =>
      rw [Nat.cast_succ, contDiff_succ_iff_deriv]
      refine ⟨fun t => (hd t).differentiableAt, fun h => absurd h (by simp), ?_⟩
      rw [show deriv Y = fun t => A (Y t) from funext fun t => (hd t).deriv]
      exact A.contDiff.comp ih
  have := contDiff_pi.1 (contDiff_infty.2 hk) ⟨0, hn⟩
  simpa [Y] using this

/-- Gladka y je rešitev natanko tedaj, ko je L[y] = f.
pomozno -/
theorem enacba_L {n : ℕ} {a : Fin n → ℝ} {f y : ℝ → ℝ} (hy : ContDiff ℝ ∞ y) :
    Enacba univ (fun i _ => a i) f y ↔ ∀ t, L a y t = f t := by
  refine ⟨fun h t => h.2 t (mem_univ t), fun h => ⟨fun k _ t _ => ?_, fun t _ => h t⟩⟩
  have := god ((D ℝ ^ k) ⟨y, hy⟩) t
  rw [D_pow] at this
  exact this.differentiableAt

/-- Odvodi in realna linearna preslikava zamenjajo vrstni red.
pomozno -/
theorem iter_lin {𝕜 𝕜' : Type*} [RCLike 𝕜] [RCLike 𝕜'] (T : 𝕜 →L[ℝ] 𝕜') {u : ℝ → 𝕜} (hu : ContDiff ℝ ∞ u) (k : ℕ) :
    iteratedDeriv k (fun t => T (u t)) = fun t => T (iteratedDeriv k u t) := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [iteratedDeriv_succ, ih]
    ext t
    have := god ((D 𝕜 ^ k) ⟨u, hu⟩) t
    rw [D_pow] at this
    rw [iteratedDeriv_succ]
    exact (T.hasFDerivAt.comp_hasDerivAt t this).deriv

/-- Realni in imaginarni del kompleksne rešitve pri realnih koeficientih.
pomozno -/
theorem L_re_im {n : ℕ} (a : Fin n → ℝ) {u : ℝ → ℂ} (hu : ContDiff ℝ ∞ u) (t : ℝ) :
    L a (fun t => (u t).re) t = (L (fun i => (a i : ℂ)) u t).re ∧ L a (fun t => (u t).im) t = (L (fun i => (a i : ℂ)) u t).im := by
  have h1 := iter_lin Complex.reCLM hu
  have h2 := iter_lin Complex.imCLM hu
  simp only [Complex.reCLM_apply, Complex.imCLM_apply] at h1 h2
  constructor <;> simp [L, h1, h2]

/-- Realna rešitev kot kompleksna.
pomozno -/
theorem L_ofReal {n : ℕ} (a : Fin n → ℝ) {u : ℝ → ℝ} (hu : ContDiff ℝ ∞ u) (t : ℝ) :
    L (fun i => (a i : ℂ)) (fun t => (u t : ℂ)) t = ((L a u t : ℝ) : ℂ) := by
  have h1 := iter_lin Complex.ofRealCLM hu
  simp only [Complex.ofRealCLM_apply] at h1
  simp [L, h1]

/-- Karakteristični polinom realnih koeficientov v ℂ[X].
pomozno -/
theorem karP_map {n : ℕ} (a : Fin n → ℝ) : (karP a).map (algebraMap ℝ ℂ) = karP fun i => (a i : ℂ) := by
  simp [karP, Polynomial.map_sum]

/-- Splošna oblika realnih rešitev.
pomozno -/
theorem realne {n : ℕ} (hn : 0 < n) (a : Fin n → ℝ) (y : ℝ → ℝ) : Enacba univ (fun i _ => a i) (fun _ => 0) y ↔
    ∃ q : ℂ → ℂ[X], (∀ l, (q l).degree < (karP fun i => (a i : ℂ)).rootMultiplicity l) ∧
      ∀ t : ℝ, (y t : ℂ) = ∑ l ∈ (karP fun i => (a i : ℂ)).roots.toFinset, (q l).eval (t : ℂ) * Complex.exp (l * t) := by
  have hP := (karP_monic fun i => (a i : ℂ)).1.ne_zero
  have hs : ∀ (q : ℂ → ℂ[X]) (t : ℝ), (∑ l ∈ (karP fun i => (a i : ℂ)).roots.toFinset, mn (ek_gl l) (pol (q l)) : Gl ℂ).1 t =
      ∑ l ∈ (karP fun i => (a i : ℂ)).roots.toFinset, (q l).eval (t : ℂ) * Complex.exp (l * t) := fun q t => by
    rw [Submodule.coe_sum, Finset.sum_apply]
    exact Finset.sum_congr rfl fun l _ => mul_comm _ _
  constructor
  · intro h
    have hy := gladka hn h
    let u : Gl ℂ := ⟨fun t => (y t : ℂ), Complex.ofRealCLM.contDiff.comp hy⟩
    have hu : Polynomial.aeval (D ℂ) (karP fun i => (a i : ℂ)) u = 0 := Subtype.ext (funext fun t => by
      rw [L_eq, L_ofReal a hy, (enacba_L hy).1 h t]; simp)
    obtain ⟨q, hq, e⟩ := (ker_vse hP u).1 hu
    exact ⟨q, hq, fun t => by rw [← hs, ← e]⟩
  · rintro ⟨q, hq, e⟩
    have hu := (ker_vse hP _).2 ⟨q, hq, rfl⟩
    set u := ∑ l ∈ (karP fun i => (a i : ℂ)).roots.toFinset, mn (ek_gl l) (pol (q l))
    have ey : y = fun t => (u.1 t).re := funext fun t => by rw [hs, ← e t, Complex.ofReal_re]
    have hy : ContDiff ℝ ∞ y := by rw [ey]; exact Complex.reCLM.contDiff.comp u.2
    refine (enacba_L hy).2 fun t => ?_
    rw [ey, (L_re_im a u.2 t).1, ← L_eq, hu]; rfl

/-! ## Razlaga 5 in 6: karakteristični polinom, tabela in pravilo premika -/

/-- P(D)[u] = Σ cₖ u⁽ᵏ⁾ za P = Σ cₖ Xᵏ. -/
noncomputable def Op {𝕜 : Type*} [RCLike 𝕜] (P : 𝕜[X]) (u : ℝ → 𝕜) (t : ℝ) : 𝕜 := ∑ k ∈ Finset.range (P.natDegree + 1), P.coeff k * iteratedDeriv k u t

/-- Op je P(D) na gladkih funkcijah.
pomozno -/
theorem Op_eq {𝕜 : Type*} [RCLike 𝕜] (P : 𝕜[X]) (u : Gl 𝕜) (t : ℝ) : Op P u.1 t = (Polynomial.aeval (D 𝕜) P u).1 t := by
  rw [Polynomial.aeval_eq_sum_range, Op]
  simp [D_pow]

/-- Realna eksponentna funkcija.
pomozno -/
theorem er_gl (l : ℝ) : ContDiff ℝ ∞ (fun t => exp (l * t)) := by fun_prop

/-- Odvod e^(kt).
pomozno -/
theorem hexp (k t : ℝ) : HasDerivAt (fun t => exp (k * t)) (k * exp (k * t)) t :=
  (((hasDerivAt_id' t).const_mul k).exp).congr_deriv (by ring)

/-- L[e^(λt)] = P(λ)e^(λt), P(λ) = λⁿ + a_{n−1}λⁿ⁻¹ + ⋯ + a₀.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#karakteristicni-polinom
besedilo: »$$L[e^{\lambda t}] = P(\lambda)\,e^{\lambda t},$$ kjer je $P(\lambda) = \lambda^n + a_{n-1}\lambda^{n-1} + \cdots + a_0$ **karakteristični polinom**.« -/
theorem karakteristicni_polinom {n : ℕ} (a : Fin n → ℂ) (l : ℂ) : (karP a).eval l = l ^ n + ∑ i : Fin n, a i * l ^ (i : ℕ) ∧
    ∀ t : ℝ, L a (fun t : ℝ => Complex.exp (l * t)) t = (karP a).eval l * Complex.exp (l * t) := by
  refine ⟨by simp [karP, Polynomial.eval_finsetSum], fun t => ?_⟩
  have h := resonanca_op (ek_gl l) (ek_od l) (P := karP a) (s := 0) (by simp)
  have e : mn (ek_gl l) (pol (Polynomial.X ^ 0)) = ⟨ek l, ek_gl l⟩ := Subtype.ext (funext fun t => by simp [mn, pol])
  rw [e] at h
  have := congrFun (congrArg Subtype.val h) t
  rw [L_eq] at this
  refine this.trans ?_
  simp [mn, pol, ek, mul_comm]

/-- e^(λt) reši homogeno enačbo natanko tedaj, ko je P(λ) = 0 (za kompleksne in za realne λ).
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#karakteristicna-enacba
besedilo: »Ker eksponentna funkcija ni nikoli nič, je $e^{\lambda t}$ rešitev homogene enačbe natanko tedaj, ko velja **karakteristična enačba** $P(\lambda) = 0$.« -/
theorem karakteristicna_enacba {n : ℕ} : (∀ (a : Fin n → ℂ) (l : ℂ), (∀ t : ℝ, L a (fun t : ℝ => Complex.exp (l * t)) t = 0) ↔ (karP a).eval l = 0) ∧
    ∀ (a : Fin n → ℝ) (l : ℝ), Enacba univ (fun i _ => a i) (fun _ => 0) (fun t => exp (l * t)) ↔ (karP a).eval l = 0 := by
  constructor
  · intro a l
    simp only [(karakteristicni_polinom a l).2, mul_eq_zero, Complex.exp_ne_zero, or_false, forall_const]
  · intro a l
    rw [enacba_L (er_gl l)]
    have h := resonanca_op (er_gl l) (hexp l) (P := karP a) (s := 0) (by simp)
    have e : mn (er_gl l) (pol (Polynomial.X ^ 0)) = ⟨_, er_gl l⟩ := Subtype.ext (funext fun t => by simp [mn, pol])
    rw [e] at h
    have h2 : ∀ t, L a (fun t => exp (l * t)) t = (karP a).eval l * exp (l * t) := fun t => by
      have := congrFun (congrArg Subtype.val h) t
      rw [L_eq] at this
      refine this.trans ?_
      simp [mn, pol, mul_comm]
    simp only [h2, mul_eq_zero, (exp_pos _).ne', or_false, forall_const]

/-- Kompleksna ničla λ večkratnosti m in j < m: rešitev tʲe^(λt).
pomozno -/
theorem tab_op {n : ℕ} {a : Fin n → ℂ} {l : ℂ} {m j : ℕ} (h : (Polynomial.X - Polynomial.C l) ^ m ∣ karP a) (hj : j < m) (t : ℝ) :
    L a (mn (ek_gl l) (pol (Polynomial.X ^ j))).1 t = 0 := by
  rw [← L_eq, veckratna_op (ek_gl l) (ek_od l) h (by rw [Polynomial.degree_X_pow]; exact_mod_cast hj)]; rfl

/-- Realni in imaginarni del tʲe^(λt).
pomozno -/
theorem tab_re_im (α β : ℝ) (j : ℕ) : (fun t => ((mn (ek_gl ((α : ℂ) + β * Complex.I)) (pol (Polynomial.X ^ j))).1 t).re) = (fun t => t ^ j * (exp (α * t) * cos (β * t))) ∧
    (fun t => ((mn (ek_gl ((α : ℂ) + β * Complex.I)) (pol (Polynomial.X ^ j))).1 t).im) = fun t => t ^ j * (exp (α * t) * sin (β * t)) := by
  have h : ∀ t : ℝ, (mn (ek_gl ((α : ℂ) + β * Complex.I)) (pol (Polynomial.X ^ j))).1 t = Complex.exp (((α : ℂ) + β * Complex.I) * t) * ((t ^ j : ℝ) : ℂ) := fun t => by
    simp [mn, pol, ek]
  constructor <;> ext t <;> rw [h]
  · rw [Complex.re_mul_ofReal, Complex.exp_re]; simp; ring
  · rw [Complex.im_mul_ofReal, Complex.exp_im]; simp; ring

/-- Vrstica tabele: m-kraten par α ± iβ da tʲe^(αt)cos βt in tʲe^(αt)sin βt, j < m.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#tabela-par
besedilo: »| par $\alpha \pm i\beta$ | $e^{\alpha t}\cos\beta t$, $e^{\alpha t}\sin\beta t$ |« -/
theorem tabela_par {n : ℕ} {a : Fin n → ℝ} {α β : ℝ} {m j : ℕ} (h : (Polynomial.X - Polynomial.C ((α : ℂ) + β * Complex.I)) ^ m ∣ karP fun i => (a i : ℂ))
    (hj : j < m) : Enacba univ (fun i _ => a i) (fun _ => 0) (fun t => t ^ j * (exp (α * t) * cos (β * t))) ∧
      Enacba univ (fun i _ => a i) (fun _ => 0) (fun t => t ^ j * (exp (α * t) * sin (β * t))) := by
  have k := tab_op h hj
  obtain ⟨e1, e2⟩ := tab_re_im α β j
  have hu := (mn (ek_gl ((α : ℂ) + β * Complex.I)) (pol (Polynomial.X ^ j))).2
  constructor
  · rw [← e1]
    exact (enacba_L (Complex.reCLM.contDiff.comp hu)).2 fun t => (L_re_im a hu t).1.trans (by rw [k]; rfl)
  · rw [← e2]
    exact (enacba_L (Complex.imCLM.contDiff.comp hu)).2 fun t => (L_re_im a hu t).2.trans (by rw [k]; rfl)

example := tabela_par (n := 2) (a := ![1, 0]) (α := 0) (β := 1) (m := 1) (j := 0) (by
  rw [pow_one, Polynomial.dvd_iff_isRoot]; simp [karP, Fin.sum_univ_two]) one_pos

/-- Vrstica tabele: m-kratna realna ničla λ da tʲe^(λt), j < m.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#tabela-realna
besedilo: »| realna, $m$-kratna | $t^je^{\lambda t}$ |« -/
theorem tabela_realna {n : ℕ} {a : Fin n → ℝ} {l : ℝ} {m j : ℕ} (h : (Polynomial.X - Polynomial.C l) ^ m ∣ karP a) (hj : j < m) :
    Enacba univ (fun i _ => a i) (fun _ => 0) (fun t => t ^ j * exp (l * t)) := by
  have h' : (Polynomial.X - Polynomial.C ((l : ℂ) + (0 : ℝ) * Complex.I)) ^ m ∣ karP fun i => (a i : ℂ) := by
    rw [← karP_map]
    simpa [Polynomial.map_pow] using Polynomial.map_dvd (algebraMap ℝ ℂ) h
  simpa using (tabela_par h' hj).1

example := tabela_realna (n := 1) (a := ![0]) (l := 0) (m := 1) (j := 0) (by simp [karP]) one_pos

/-- Vseh funkcij iz tabele je n in sestavljajo bazo. V kompleksnem zapisu: vsota večkratnosti je n; Σ q_λ(t)e^(λt) = 0 le pri q_λ = 0;
vsaka realna rešitev je Σ q_λ(t)e^(λt) s stopnjo q_λ manjšo od večkratnosti λ (in obratno).
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#tabela-baza
besedilo: »Skupaj je teh funkcij $n$ in so linearno neodvisne, zato po izreku iz točke 3 sestavljajo bazo.« -/
theorem tabela_baza {n : ℕ} (hn : 0 < n) (a : Fin n → ℝ) : (karP fun i => (a i : ℂ)).roots.card = n ∧
    (∀ (S : Finset ℂ) (q : ℂ → ℂ[X]), (∀ t : ℝ, ∑ l ∈ S, (q l).eval (t : ℂ) * Complex.exp (l * t) = 0) → ∀ l ∈ S, q l = 0) ∧
    ∀ y : ℝ → ℝ, Enacba univ (fun i _ => a i) (fun _ => 0) y ↔ ∃ q : ℂ → ℂ[X], (∀ l, (q l).degree < (karP fun i => (a i : ℂ)).rootMultiplicity l) ∧
      ∀ t : ℝ, (y t : ℂ) = ∑ l ∈ (karP fun i => (a i : ℂ)).roots.toFinset, (q l).eval (t : ℂ) * Complex.exp (l * t) := by
  refine ⟨by rw [IsAlgClosed.card_roots_eq_natDegree, (karP_monic _).2], fun S q h => neodv S q (Subtype.ext (funext fun t => ?_)), realne hn a⟩
  rw [Submodule.coe_sum, Finset.sum_apply]
  refine Eq.trans ?_ (h t)
  exact Finset.sum_congr rfl fun l _ => mul_comm _ _

example := (tabela_baza one_pos (fun _ => 0)).2.1 ∅ 0 (by simp)

/-- Pravilo premika za P(D), λ kompleksen ali realen, u gladka.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#premik
besedilo: »$$P(D)\left[e^{\lambda t}u\right] = e^{\lambda t}\,P(D+\lambda)[u].$$« -/
theorem pravilo_premika : (∀ (P : ℂ[X]) (l : ℂ) (u : ℝ → ℂ), ContDiff ℝ ∞ u → ∀ t : ℝ,
      Op P (fun t : ℝ => Complex.exp (l * t) * u t) t = Complex.exp (l * t) * Op (P.comp (Polynomial.X + Polynomial.C l)) u t) ∧
    ∀ (P : ℝ[X]) (l : ℝ) (u : ℝ → ℝ), ContDiff ℝ ∞ u → ∀ t : ℝ,
      Op P (fun t => exp (l * t) * u t) t = exp (l * t) * Op (P.comp (Polynomial.X + Polynomial.C l)) u t := by
  constructor
  · intro P l u hu t
    have := congrFun (congrArg Subtype.val (premik (ek_gl l) (ek_od l) P ⟨u, hu⟩)) t
    rw [← Op_eq] at this
    exact this.trans (congrArg (Complex.exp (l * t) * ·) (Op_eq _ ⟨u, hu⟩ t).symm)
  · intro P l u hu t
    have := congrFun (congrArg Subtype.val (premik (er_gl l) (hexp l) P ⟨u, hu⟩)) t
    rw [← Op_eq] at this
    exact this.trans (congrArg (exp (l * t) * ·) (Op_eq _ ⟨u, hu⟩ t).symm)

example := pravilo_premika.2 1 0 (fun _ => 0) contDiff_const 0

/-- Izpeljava: D[e^(λt)u] = e^(λt)(D + λ)u.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#premik-izpeljava
besedilo: »Po pravilu za odvod produkta je $D[e^{\lambda t}u] = e^{\lambda t}(D + \lambda)u$.« -/
theorem premik_izpeljava {l t u' : ℝ} {u : ℝ → ℝ} (hu : HasDerivAt u u' t) :
    HasDerivAt (fun t => exp (l * t) * u t) (exp (l * t) * (u' + l * u t)) t := ((hexp l t).mul hu).congr_deriv (by ring)

example := premik_izpeljava (l := 1) (hasDerivAt_const 0 (1 : ℝ))

/-- m-kratna ničla: P(D)[e^(λ₀t)u] = e^(λ₀t)Q(D + λ₀)Dᵐ[u], zato so 1, t, …, tᵐ⁻¹, pomnožene z e^(λ₀t), rešitve.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#veckratna
besedilo: »Potem je $P(D)[e^{\lambda_0t}u] = e^{\lambda_0t}Q(D+\lambda_0)D^m[u]$. Za $u = 1, t, \ldots, t^{m-1}$ je $D^mu = 0$, zato so vse te funkcije, pomnožene z $e^{\lambda_0t}$, res rešitve.« -/
theorem veckratna (Q : ℝ[X]) (l : ℝ) (m : ℕ) : (∀ u : ℝ → ℝ, ContDiff ℝ ∞ u → ∀ t : ℝ, Op (Q * (Polynomial.X - Polynomial.C l) ^ m) (fun t => exp (l * t) * u t) t =
      exp (l * t) * Op (Q.comp (Polynomial.X + Polynomial.C l)) (iteratedDeriv m u) t) ∧
    ∀ j < m, (∀ t : ℝ, iteratedDeriv m (fun t => t ^ j) t = 0) ∧ ∀ t : ℝ, Op (Q * (Polynomial.X - Polynomial.C l) ^ m) (fun t => exp (l * t) * t ^ j) t = 0 := by
  have h1 : ∀ u : ℝ → ℝ, ContDiff ℝ ∞ u → ∀ t : ℝ, Op (Q * (Polynomial.X - Polynomial.C l) ^ m) (fun t => exp (l * t) * u t) t =
      exp (l * t) * Op (Q.comp (Polynomial.X + Polynomial.C l)) (iteratedDeriv m u) t := fun u hu t => by
    rw [pravilo_premika.2 _ l u hu, Op_eq _ ⟨u, hu⟩]
    have e := D_pow m (⟨u, hu⟩ : Gl ℝ)
    have e2 := Op_eq (Q.comp (Polynomial.X + Polynomial.C l)) ((D ℝ ^ m) ⟨u, hu⟩) t
    rw [e] at e2
    rw [e2]
    simp [Polynomial.mul_comp, Polynomial.pow_comp, mul_apply_eq_comp]
  have h2 : ∀ j < m, ∀ t : ℝ, iteratedDeriv m (fun t => t ^ j) t = 0 := fun j hj t => by
    have e : iteratedDeriv m (pol (Polynomial.X ^ j) : Gl ℝ).1 t = 0 := by
      have h := veckratna_op (𝕜 := ℝ) (e := fun _ => 1) contDiff_const (μ := 0) (fun t => (hasDerivAt_const t (1 : ℝ)).congr_deriv (by ring))
        (P := Polynomial.X ^ m) (m := m) (by simp) (q := Polynomial.X ^ j) (by rw [Polynomial.degree_X_pow]; exact_mod_cast hj)
      have e1 : mn (𝕜 := ℝ) (e := fun _ => 1) contDiff_const (pol (Polynomial.X ^ j)) = pol (Polynomial.X ^ j) := Subtype.ext (funext fun t => one_mul _)
      rw [e1, map_pow, Polynomial.aeval_X] at h
      rw [← D_pow, h]; rfl
    simpa [pol] using e
  refine ⟨h1, fun j hj => ⟨h2 j hj, fun t => ?_⟩⟩
  rw [h1 _ (by fun_prop), show iteratedDeriv m (fun t : ℝ => t ^ j) = fun _ => 0 from funext (h2 j hj)]
  simp [Op]

example := (veckratna 1 0 1).2 0 one_pos

/-! ## Razlaga 7 in 8: uganka in stabilnost -/

/-- Kvadratni polinom ima ničle v levi polravnini natanko pri p, q > 0.
pomozno -/
theorem hurwitz2 (p q : ℝ) : (∀ z : ℂ, z ^ 2 + p * z + q = 0 → z.re < 0) ↔ 0 < p ∧ 0 < q := by
  constructor
  · intro h
    rcases le_or_gt 0 (p ^ 2 - 4 * q) with d | d
    · have hs := Real.sq_sqrt d
      have h1 := h (((-p + √(p ^ 2 - 4 * q)) / 2 : ℝ) : ℂ) (by
        have : ((-p + √(p ^ 2 - 4 * q)) / 2) ^ 2 + p * ((-p + √(p ^ 2 - 4 * q)) / 2) + q = 0 := by nlinarith
        exact_mod_cast this)
      rw [Complex.ofReal_re] at h1
      have h2 := Real.sqrt_nonneg (p ^ 2 - 4 * q)
      have hp : 0 < p := by linarith
      exact ⟨hp, by nlinarith⟩
    · have hs := Real.sq_sqrt (show 0 ≤ 4 * q - p ^ 2 by linarith)
      have h1 := h ⟨-p / 2, √(4 * q - p ^ 2) / 2⟩ (by
        have hs' : √(4 * q - p ^ 2) * √(4 * q - p ^ 2) = 4 * q - p ^ 2 := by rw [← pow_two]; exact hs
        apply Complex.ext
        · simp [pow_two] at hs' ⊢; nlinarith
        · simp [pow_two]; ring)
      simp only at h1
      exact ⟨by linarith, by nlinarith [sq_nonneg p]⟩
  · rintro ⟨hp, hq⟩ z hz
    have hr := congrArg Complex.re hz
    have hi := congrArg Complex.im hz
    simp [pow_two] at hr hi
    by_contra hx
    push Not at hx
    have : z.im * (2 * z.re + p) = 0 := by linarith
    rcases mul_eq_zero.1 this with h | h
    · rw [h] at hr; nlinarith
    · linarith

/-- Hurwitzev kriterij za tretji red.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#hurwitz
besedilo: »polinom $\lambda^3 + a\lambda^2 + b\lambda + c$ z realnimi koeficienti ima vse ničle v levi polravnini natanko tedaj, ko je $a > 0$, $c > 0$ in $ab > c$.« -/
theorem hurwitz (a b c : ℝ) : (∀ z : ℂ, z ^ 3 + a * z ^ 2 + b * z + c = 0 → z.re < 0) ↔ 0 < a ∧ 0 < c ∧ c < a * b := by
  have key : ∀ r : ℝ, r ^ 3 + a * r ^ 2 + b * r + c = 0 → ((∀ z : ℂ, z ^ 3 + a * z ^ 2 + b * z + c = 0 → z.re < 0) ↔ r < 0 ∧ 0 < a + r ∧ 0 < b + r * (a + r)) := by
    intro r hr
    have hr' : (r : ℂ) ^ 3 + a * (r : ℂ) ^ 2 + b * r + c = 0 := by exact_mod_cast hr
    have e : ∀ z : ℂ, z ^ 3 + a * z ^ 2 + b * z + c = (z - r) * (z ^ 2 + ((a + r : ℝ) : ℂ) * z + ((b + r * (a + r) : ℝ) : ℂ)) := fun z => by
      push_cast; linear_combination hr'
    rw [← hurwitz2]
    constructor
    · intro h
      exact ⟨by simpa using h r hr', fun z hz => h z (by rw [e, hz, mul_zero])⟩
    · rintro ⟨h1, h2⟩ z hz
      rw [e, mul_eq_zero, sub_eq_zero] at hz
      rcases hz with rfl | hz
      exacts [by simpa using h1, h2 z hz]
  have hcont : Continuous fun x : ℝ => x ^ 3 + a * x ^ 2 + b * x + c := by fun_prop
  constructor
  · intro h
    obtain ⟨r, hr⟩ : ∃ r : ℝ, r ^ 3 + a * r ^ 2 + b * r + c = 0 := by
      set M := 1 + |a| + |b| + |c| with hM
      have a1 := abs_nonneg a
      have b1 := abs_nonneg b
      have c1 := abs_nonneg c
      have hM1 : 1 ≤ M := by linarith
      have hM2 : M ≤ M ^ 2 := by nlinarith
      have ea : |a * M ^ 2| ≤ |a| * M ^ 2 := by rw [abs_mul, abs_of_nonneg (sq_nonneg M)]
      have eb : |b * M| ≤ |b| * M ^ 2 := by rw [abs_mul, abs_of_nonneg (by linarith : 0 ≤ M)]; gcongr
      have ec : |c| ≤ |c| * M ^ 2 := le_mul_of_one_le_right c1 (by linarith)
      have e3 : M ^ 3 = M ^ 2 + |a| * M ^ 2 + |b| * M ^ 2 + |c| * M ^ 2 := by rw [show M ^ 3 = M * M ^ 2 by ring]; nth_rewrite 1 [hM]; ring
      have q := sq_nonneg M
      have a2 := abs_le.1 ea
      have b2 := abs_le.1 eb
      have c2 := abs_le.1 ec
      obtain ⟨r, -, hr⟩ := intermediate_value_Icc (show -M ≤ M by linarith) hcont.continuousOn
        (show (0 : ℝ) ∈ Icc _ _ from ⟨by
          show (-M) ^ 3 + a * (-M) ^ 2 + b * (-M) + c ≤ 0
          rw [show (-M) ^ 3 + a * (-M) ^ 2 + b * (-M) + c = -M ^ 3 + a * M ^ 2 - b * M + c by ring]; linarith [a2.2, b2.1, c2.2], by
          show 0 ≤ M ^ 3 + a * M ^ 2 + b * M + c
          linarith [a2.1, b2.1, c2.1]⟩)
      exact ⟨r, hr⟩
    obtain ⟨h1, h2, h3⟩ := (key r hr).1 h
    have hc : c = -r * (b + r * (a + r)) := by linarith
    refine ⟨by linarith, by rw [hc]; exact mul_pos (by linarith) h3, ?_⟩
    have : a * b - c = (a + r) * ((b + r * (a + r)) + r ^ 2 + -r * (a + r)) := by rw [hc]; ring
    have h4 : 0 < -r * (a + r) := mul_pos (by linarith) h2
    have : 0 < a * b - c := by rw [this]; exact mul_pos h2 (by positivity)
    linarith
  · rintro ⟨h1, h2, h3⟩
    obtain ⟨r, ⟨r1, r2⟩, hr⟩ := intermediate_value_Icc (show -a ≤ 0 by linarith) hcont.continuousOn
      (show (0 : ℝ) ∈ Icc _ _ from ⟨by show (-a) ^ 3 + a * (-a) ^ 2 + b * (-a) + c ≤ 0; nlinarith, by show 0 ≤ (0 : ℝ) ^ 3 + a * 0 ^ 2 + b * 0 + c; linarith⟩)
    simp only at hr
    have r3 : r ≠ 0 := by rintro rfl; norm_num at hr; linarith
    have r4 : r ≠ -a := by rintro rfl; nlinarith
    have r5 : r < 0 := lt_of_le_of_ne r2 r3
    refine (key r hr).2 ⟨r5, by have := lt_of_le_of_ne r1 (Ne.symm r4); linarith, ?_⟩
    have hc : c = -r * (b + r * (a + r)) := by linarith
    rw [hc] at h2
    exact (pos_iff_pos_of_mul_pos h2).1 (by linarith)

example := (hurwitz 3 3 1).2 (by norm_num)

/-- q(t)e^(λt) → 0 pri Re λ < 0.
pomozno -/
theorem zamre_ena (q : ℂ[X]) {l : ℂ} (hl : l.re < 0) : Tendsto (fun t : ℝ => q.eval (t : ℂ) * Complex.exp (l * t)) atTop (𝓝 0) := by
  simp only [Polynomial.eval_eq_sum_range, Finset.sum_mul]
  rw [show (0 : ℂ) = ∑ i ∈ Finset.range (q.natDegree + 1), 0 by simp]
  refine tendsto_finsetSum _ fun i _ => ?_
  rw [tendsto_zero_iff_norm_tendsto_zero]
  have h := (tendsto_rpow_mul_exp_neg_mul_atTop_nhds_zero i (-l.re) (by linarith)).const_mul ‖q.coeff i‖
  rw [mul_zero] at h
  refine h.congr' ?_
  filter_upwards [eventually_ge_atTop 0] with t ht
  rw [norm_mul, norm_mul, norm_pow, Complex.norm_exp, Complex.norm_real, Real.norm_of_nonneg ht, rpow_natCast]
  simp; ring

/-- Asimptotska stabilnost: vse rešitve gredo proti 0 natanko tedaj, ko imajo vse ničle negativen realni del.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#stabilnost
besedilo: »To velja natanko tedaj, ko imajo **vse** ničle negativen realni del« -/
theorem stabilnost {n : ℕ} (hn : 0 < n) (a : Fin n → ℝ) : (∀ y, Enacba univ (fun i _ => a i) (fun _ => 0) y → Tendsto y atTop (𝓝 0)) ↔
    ∀ z : ℂ, z ^ n + ∑ i : Fin n, (a i : ℂ) * z ^ (i : ℕ) = 0 → z.re < 0 := by
  have e : ∀ z, z ^ n + ∑ i : Fin n, (a i : ℂ) * z ^ (i : ℕ) = (karP fun i => (a i : ℂ)).eval z := fun z => ((karakteristicni_polinom _ z).1).symm
  simp only [e]
  constructor
  · intro h z hz
    by_contra hr
    push Not at hr
    obtain ⟨h1, h2⟩ := tabela_par (a := a) (α := z.re) (β := z.im) (m := 1) (j := 0) (by
      rw [pow_one, Polynomial.dvd_iff_isRoot, Complex.re_add_im]; exact hz) one_pos
    have k := ((h _ h1).pow 2).add ((h _ h2).pow 2)
    simp only [pow_zero, one_mul] at k
    have k2 : ∀ᶠ t in atTop, (1 : ℝ) ≤ (exp (z.re * t) * cos (z.im * t)) ^ 2 + (exp (z.re * t) * sin (z.im * t)) ^ 2 := by
      filter_upwards [eventually_ge_atTop 0] with t ht
      have : 1 ≤ exp (z.re * t) := one_le_exp (mul_nonneg hr ht)
      rw [mul_pow, mul_pow, ← mul_add, cos_sq_add_sin_sq, mul_one]
      exact one_le_pow₀ this
    have := ge_of_tendsto k k2
    norm_num at this
  · intro h y hy
    obtain ⟨q, -, hq⟩ := (realne hn a y).1 hy
    have k : Tendsto (fun t => (y t : ℂ)) atTop (𝓝 0) := by
      simp only [hq]
      rw [show (0 : ℂ) = ∑ l ∈ (karP fun i => (a i : ℂ)).roots.toFinset, 0 by simp]
      refine tendsto_finsetSum _ fun l hl => zamre_ena _ (h l ?_)
      exact (Polynomial.mem_roots'.1 (Multiset.mem_toFinset.1 hl)).2
    exact ((Complex.continuous_re.tendsto 0).comp k).congr fun t => Complex.ofReal_re _

example := (stabilnost one_pos (fun _ => 1)).1

/-- tʲe^(αt) → 0 natanko pri α < 0.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#t-na-j
besedilo: »saj $t^je^{\alpha t} \to 0$ natanko pri $\alpha < 0$.« -/
theorem t_na_j (j : ℕ) (α : ℝ) : Tendsto (fun t => t ^ j * exp (α * t)) atTop (𝓝 0) ↔ α < 0 := by
  constructor
  · intro h
    by_contra ha
    push Not at ha
    have k2 : ∀ᶠ t in atTop, (1 : ℝ) ≤ t ^ j * exp (α * t) := by
      filter_upwards [eventually_ge_atTop 1] with t ht
      exact one_le_mul_of_one_le_of_one_le (one_le_pow₀ ht) (one_le_exp (mul_nonneg ha (by linarith)))
    have := ge_of_tendsto h k2
    norm_num at this
  · intro ha
    have h := tendsto_rpow_mul_exp_neg_mul_atTop_nhds_zero j (-α) (by linarith)
    simpa using h

/-- Ničle (λ + 1)ⁿ = −K: vse v levi polravnini natanko pri κ cos(π/n) < 1, κⁿ = K.
pomozno -/
theorem clani_op {n : ℕ} (hn : 2 ≤ n) {κ : ℝ} (hκ : 0 < κ) : (∀ z : ℂ, (z + 1) ^ n = -((κ ^ n : ℝ) : ℂ) → z.re < 0) ↔ κ * cos (π / n) < 1 := by
  have hn0 : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  constructor
  · intro h
    have := h (-1 + κ * Complex.exp ((π / n : ℝ) * Complex.I)) (by
      rw [neg_add_cancel_comm, mul_pow, ← Complex.exp_nat_mul, show (n : ℂ) * (((π / n : ℝ) : ℂ) * Complex.I) = π * Complex.I by
        have : (n : ℂ) ≠ 0 := by exact_mod_cast hn0.ne'
        push_cast; field_simp, Complex.exp_pi_mul_I]
      push_cast; ring)
    rw [Complex.add_re, Complex.re_ofReal_mul, Complex.exp_ofReal_mul_I_re] at this
    simp at this; linarith
  · intro h z hz
    set w := z + 1 with hw
    have h1 : ‖w‖ = κ := by
      have := congrArg norm hz
      rw [norm_pow, norm_neg, Complex.norm_real, Real.norm_of_nonneg (by positivity)] at this
      exact (pow_left_inj₀ (norm_nonneg _) hκ.le (by omega)).1 this
    have h2 : cos (n * Complex.arg w) = -1 := by
      have h3 := Complex.norm_mul_exp_arg_mul_I w
      rw [← h3, h1, mul_pow, ← Complex.exp_nat_mul, show (n : ℂ) * ((Complex.arg w : ℂ) * Complex.I) = ((n * Complex.arg w : ℝ) : ℂ) * Complex.I by push_cast; ring,
        ← Complex.ofReal_pow] at hz
      have := congrArg Complex.re hz
      rw [Complex.re_ofReal_mul, Complex.exp_ofReal_mul_I_re, Complex.neg_re, Complex.ofReal_re] at this
      have hk : (0 : ℝ) < κ ^ n := by positivity
      nlinarith
    have h3 : π / n ≤ |Complex.arg w| := by
      by_contra hc
      push Not at hc
      rw [lt_div_iff₀ hn0] at hc
      have := cos_lt_cos_of_nonneg_of_le_pi (x := |n * Complex.arg w|) (y := π) (abs_nonneg _) le_rfl (by rw [abs_mul, abs_of_pos hn0]; linarith)
      rw [cos_pi, cos_abs, h2] at this
      exact lt_irrefl _ this
    have h4 : cos (Complex.arg w) ≤ cos (π / n) := by
      rw [← cos_abs (Complex.arg w)]
      exact cos_le_cos_of_nonneg_of_le_pi (by positivity) (Complex.abs_arg_le_pi w) h3
    have h5 : w.re = κ * cos (Complex.arg w) := by rw [← h1, Complex.norm_mul_cos_arg]
    have h6 : w.re = z.re + 1 := by simp [hw]
    have : κ * cos (Complex.arg w) ≤ κ * cos (π / n) := by gcongr
    linarith

/-- Meja ojačenja za n ≥ 3 enakih členov je 1/cosⁿ(π/n).
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#clani-meja
besedilo: »Za $n \geq 3$ enakih členov je meja $K = \frac{1}{\cos^n(\pi/n)}$.« -/
theorem clani_meja {n : ℕ} (hn : 3 ≤ n) {K : ℝ} (hK : 0 < K) : (∀ z : ℂ, (z + 1) ^ n = -(K : ℂ) → z.re < 0) ↔ K < 1 / cos (π / n) ^ n := by
  have hn0 : (3 : ℝ) ≤ n := by exact_mod_cast hn
  have hc : 0 < cos (π / n) := cos_pos_of_mem_Ioo ⟨by have : 0 < π / n := by positivity
                                                      linarith [pi_pos], by
    rw [div_lt_div_iff₀ (by linarith) two_pos]; nlinarith [pi_pos]⟩
  have e : (K ^ (1 / n : ℝ)) ^ n = K := by rw [← rpow_natCast, ← rpow_mul hK.le]; field_simp; simp
  have := clani_op (n := n) (by omega) (rpow_pos_of_pos hK (1 / n : ℝ))
  rw [e] at this
  rw [this, lt_div_iff₀ (by positivity), ← pow_lt_one_iff_of_nonneg (by positivity) (by omega : n ≠ 0), mul_pow, e]

example := clani_meja le_rfl one_pos

/-- n = 3 da 8, n = 4 da 4, meja gre proti 1; pri n = 2 je kosinus nič in vezje je stabilno pri vsakem K.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#clani-vrednosti
besedilo: »Za $n = 3$ da $8$, za $n = 4$ da $4$, z večanjem $n$ pa se bliža $1$. Pri $n = 2$ je $\cos\frac{\pi}{2} = 0$, zato končne meje ni.« -/
theorem clani_vrednosti : 1 / cos (π / (3 : ℕ)) ^ 3 = 8 ∧ 1 / cos (π / (4 : ℕ)) ^ 4 = 4 ∧ Tendsto (fun n : ℕ => 1 / cos (π / n) ^ n) atTop (𝓝 1) ∧
    cos (π / 2) = 0 ∧ ∀ K : ℝ, 0 < K → ∀ z : ℂ, (z + 1) ^ 2 = -(K : ℂ) → z.re < 0 := by
  refine ⟨by norm_num, ?_, ?_, cos_pi_div_two, fun K hK z hz => ?_⟩
  · have : √2 ^ 4 = 4 := by rw [show √2 ^ 4 = (√2 ^ 2) ^ 2 by ring, sq_sqrt two_pos.le]; norm_num
    rw [show π / ((4 : ℕ) : ℝ) = π / 4 by norm_num, cos_pi_div_four, div_pow, this]; norm_num
  · have h : Tendsto (fun n : ℕ => cos (π / n) ^ n) atTop (𝓝 1) := by
      have hl : Tendsto (fun n : ℕ => 1 - π ^ 2 / 2 / (n : ℝ)) atTop (𝓝 1) := by
        have := (tendsto_const_div_atTop_nhds_zero_nat (π ^ 2 / 2)).const_sub 1
        rwa [sub_zero] at this
      refine tendsto_of_tendsto_of_tendsto_of_le_of_le' hl tendsto_const_nhds ?_ ?_
      · filter_upwards [eventually_ge_atTop 3] with n hn
        have hn0 : (3 : ℝ) ≤ n := by exact_mod_cast hn
        have h1 := one_sub_sq_div_two_le_cos (x := π / n)
        have h2 := one_add_mul_le_pow (a := cos (π / n) - 1) (by linarith [neg_one_le_cos (π / n)]) n
        rw [add_sub_cancel] at h2
        refine le_trans ?_ h2
        have h3 : (n : ℝ) * ((π / n) ^ 2 / 2) = π ^ 2 / 2 / n := by field_simp
        have h4 : (n : ℝ) * (-((π / n) ^ 2 / 2)) ≤ n * (cos (π / n) - 1) := by gcongr; linarith
        linarith
      · filter_upwards [eventually_ge_atTop 3] with n hn
        have hn0 : (3 : ℝ) ≤ n := by exact_mod_cast hn
        have hx : 0 ≤ π / n := by positivity
        have hy : π / n ≤ π / 2 := by gcongr; linarith
        exact pow_le_one₀ (cos_nonneg_of_mem_Icc ⟨by linarith [pi_pos], hy⟩) (cos_le_one _)
    simpa using h.inv₀ one_ne_zero
  · refine (clani_op (n := 2) le_rfl (sqrt_pos.2 hK)).2 (by norm_num) z ?_
    rw [sq_sqrt hK.le]; exact hz

example := clani_vrednosti.2.2.2.2 1 one_pos (-1 + Complex.I) (by simp)

/-- Ničle zanke s tremi členi.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#uganka-nicle
besedilo: »Pišimo $K = \kappa^3$. Ničle so $$\lambda_1 = -1-\kappa$$ $$\lambda_{2,3} = -1+\frac{\kappa}{2} \pm i\,\frac{\sqrt3}{2}\kappa.$$« -/
theorem uganka_nicle (κ : ℝ) (z : ℂ) : (z + 1) ^ 3 = -((κ ^ 3 : ℝ) : ℂ) ↔
    z = -1 - κ ∨ z = -1 + κ / 2 + Complex.I * ((√3 / 2 * κ : ℝ) : ℂ) ∨ z = -1 + κ / 2 - Complex.I * ((√3 / 2 * κ : ℝ) : ℂ) := by
  have h3 : ((√3 : ℝ) : ℂ) ^ 2 = 3 := by exact_mod_cast sq_sqrt (show (0 : ℝ) ≤ 3 by norm_num)
  have e : (z + 1) ^ 3 - -((κ ^ 3 : ℝ) : ℂ) = (z - (-1 - κ)) * ((z - (-1 + κ / 2 + Complex.I * ((√3 / 2 * κ : ℝ) : ℂ))) * (z - (-1 + κ / 2 - Complex.I * ((√3 / 2 * κ : ℝ) : ℂ)))) := by
    push_cast
    linear_combination (z + 1 + κ) * (κ : ℂ) ^ 2 / 4 * (((√3 : ℝ) : ℂ) ^ 2 * Complex.I_sq - h3)
  rw [← sub_eq_zero, e, mul_eq_zero, mul_eq_zero, sub_eq_zero, sub_eq_zero, sub_eq_zero]

/-- Realni del para je negativen za κ < 2, torej K < 8.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#uganka-meja
besedilo: »Realni del para je negativen za $\kappa < 2$, torej za $K < 8$.« -/
theorem uganka_meja (κ : ℝ) : (-1 + κ / 2 + Complex.I * ((√3 / 2 * κ : ℝ) : ℂ)).re = -1 + κ / 2 ∧ (-1 + κ / 2 < 0 ↔ κ < 2) ∧ (κ < 2 ↔ κ ^ 3 < 8) := by
  refine ⟨by simp, ⟨fun h => by linarith, fun h => by linarith⟩, ?_⟩
  rw [show (8 : ℝ) = 2 ^ 3 by norm_num]
  exact ((Odd.strictMono_pow (by decide : Odd 3)).lt_iff_lt).symm

/-- Meja zanke s tremi členi po Hurwitzu: 9 > 1 + K, torej K < 8.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#zanka-hurwitz
besedilo: »Pri naši zanki to da $9 > 1 + K$, torej spet $K < 8$.« -/
theorem zanka_hurwitz {K : ℝ} (hK : 0 < K) : ((∀ z : ℂ, z ^ 3 + 3 * z ^ 2 + 3 * z + (1 + K) = 0 → z.re < 0) ↔ 1 + K < 9) ∧ (1 + K < 9 ↔ K < 8) := by
  refine ⟨?_, by constructor <;> intro h <;> linarith⟩
  have := hurwitz 3 3 (1 + K)
  push_cast at this
  rw [this]
  constructor
  · rintro ⟨-, -, h⟩; linarith
  · intro h; exact ⟨by norm_num, by linarith, by linarith⟩

example := zanka_hurwitz one_pos

/-- Pri K = 8 se polinom razstavi, ničle so −3 in ±i√3.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#uganka-osem
besedilo: »$$\begin{aligned} & \lambda^3 + 3\lambda^2 + 3\lambda + 9 \\ & = (\lambda+3)(\lambda^2+3). \end{aligned}$$« -/
theorem uganka_osem (z : ℂ) : z ^ 3 + 3 * z ^ 2 + 3 * z + 9 = (z + 3) * (z ^ 2 + 3) ∧
    (z ^ 3 + 3 * z ^ 2 + 3 * z + 9 = 0 ↔ z = -3 ∨ z = Complex.I * (√3 : ℝ) ∨ z = -(Complex.I * (√3 : ℝ))) := by
  have e : z ^ 3 + 3 * z ^ 2 + 3 * z + 9 = (z + 3) * (z ^ 2 + 3) := by ring
  have h3 : ((√3 : ℝ) : ℂ) ^ 2 = 3 := by exact_mod_cast sq_sqrt (show (0 : ℝ) ≤ 3 by norm_num)
  have e2 : z ^ 2 + 3 = (z - Complex.I * (√3 : ℝ)) * (z + Complex.I * (√3 : ℝ)) := by linear_combination ((√3 : ℝ) : ℂ) ^ 2 * Complex.I_sq - h3
  exact ⟨e, by rw [e, e2, mul_eq_zero, mul_eq_zero, sub_eq_zero, add_eq_zero_iff_eq_neg, add_eq_zero_iff_eq_neg]⟩

/-- Pri dveh členih je λ = −1 ± i√K z realnim delom −1.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#dva-clena
besedilo: »Pri dveh členih je $(\lambda+1)^2 = -K$, zato $\lambda = -1 \pm i\sqrt K$. Realni del je $-1$ pri vsakem $K$« -/
theorem dva_clena {K : ℝ} (hK : 0 < K) (z : ℂ) : ((z + 1) ^ 2 = -(K : ℂ) ↔ z = -1 + Complex.I * (√K : ℝ) ∨ z = -1 - Complex.I * (√K : ℝ)) ∧
    ((z + 1) ^ 2 = -(K : ℂ) → z.re = -1) := by
  have h3 : ((√K : ℝ) : ℂ) ^ 2 = K := by exact_mod_cast sq_sqrt hK.le
  have e : (z + 1) ^ 2 - -(K : ℂ) = (z - (-1 + Complex.I * (√K : ℝ))) * (z - (-1 - Complex.I * (√K : ℝ))) := by
    linear_combination ((√K : ℝ) : ℂ) ^ 2 * Complex.I_sq - h3
  have h : (z + 1) ^ 2 = -(K : ℂ) ↔ z = -1 + Complex.I * (√K : ℝ) ∨ z = -1 - Complex.I * (√K : ℝ) := by
    rw [← sub_eq_zero, e, mul_eq_zero, sub_eq_zero, sub_eq_zero]
  refine ⟨h, fun hz => ?_⟩
  rcases h.1 hz with rfl | rfl <;> simp

example := (dva_clena one_pos (-1 + Complex.I)).2 (by simp)

/-- κ³ = K in κ > 2 pri K > 8.
pomozno -/
theorem kub_koren {K : ℝ} (hK : 8 < K) : ∃ κ : ℝ, 2 < κ ∧ κ ^ 3 = K := by
  have h : (K ^ (1 / 3 : ℝ)) ^ 3 = K := by rw [← Real.rpow_natCast, ← Real.rpow_mul (by linarith)]; norm_num
  refine ⟨K ^ (1 / 3 : ℝ), ?_, h⟩
  by_contra c
  have := pow_le_pow_left₀ (Real.rpow_nonneg (by linarith : (0 : ℝ) ≤ K) _) (not_lt.1 c) 3
  rw [h] at this
  linarith

/-- K = 26: koeficienti so pozitivni, a 9 < 27 in ena ničla ima pozitiven realni del; pozitivni koeficienti izključijo nenegativne realne ničle.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#k-26
besedilo: »Pri $K = 26$ so koeficienti $3$, $3$ in $27$ pozitivni, a $3 \cdot 3 = 9$ je manj kot $27$. Pozitivni koeficienti preprečijo le pozitivne realne ničle: vsota pozitivnih členov ne more biti nič.« -/
theorem k_26 : (3 : ℝ) * 3 = 9 ∧ (9 : ℝ) < 27 ∧ (∃ z : ℂ, z ^ 3 + 3 * z ^ 2 + 3 * z + 27 = 0 ∧ 0 < z.re) ∧
    ∀ a b c x : ℝ, 0 < a → 0 < b → 0 < c → 0 ≤ x → x ^ 3 + a * x ^ 2 + b * x + c ≠ 0 := by
  refine ⟨by norm_num, by norm_num, ?_, fun a b c x ha hb hc hx => by positivity⟩
  obtain ⟨κ, h2, h3⟩ := kub_koren (K := 26) (by norm_num)
  refine ⟨-1 + κ / 2 + Complex.I * ((√3 / 2 * κ : ℝ) : ℂ), ?_, by rw [(uganka_meja κ).1]; linarith⟩
  have := (uganka_nicle κ _).2 (Or.inr (Or.inl rfl))
  rw [h3] at this
  push_cast at this ⊢
  linear_combination this

example := k_26.2.2.2 1 1 1 1 one_pos one_pos one_pos zero_le_one

/-! ## Razlaga 9: nastavki -/

/-- R(δ) z R(0) ≠ 0 ohrani stopnjo polinoma (δ je odvajanje).
pomozno -/
theorem deg_op {𝕜 : Type*} [RCLike 𝕜] {R : 𝕜[X]} (hR : R.coeff 0 ≠ 0) (V : 𝕜[X]) :
    (Polynomial.aeval (Polynomial.derivative : 𝕜[X] →ₗ[𝕜] 𝕜[X]) R V).degree = V.degree := by
  by_cases h0 : V = 0
  · simp [h0]
  have le : ∀ (Q W : 𝕜[X]), (Polynomial.aeval (Polynomial.derivative : 𝕜[X] →ₗ[𝕜] 𝕜[X]) Q W).degree ≤ W.degree := fun Q W => by
    have hk : ∀ k, (((Polynomial.derivative : 𝕜[X] →ₗ[𝕜] 𝕜[X]) ^ k) W).degree ≤ W.degree := fun k => by
      induction k with
      | zero => simp
      | succ k ih => rw [pow_succ', mul_apply_eq_comp]; exact Polynomial.degree_derivative_le.trans ih
    rw [Polynomial.aeval_eq_sum_range, LinearMap.sum_apply]
    refine (Polynomial.degree_sum_le _ _).trans (Finset.sup_le fun k _ => ?_)
    exact (Polynomial.degree_smul_le _ _).trans (hk k)
  have e : Polynomial.aeval (Polynomial.derivative : 𝕜[X] →ₗ[𝕜] 𝕜[X]) R V =
      Polynomial.aeval (Polynomial.derivative : 𝕜[X] →ₗ[𝕜] 𝕜[X]) R.divX (Polynomial.derivative V) + Polynomial.C (R.coeff 0) * V := by
    conv_lhs => rw [← Polynomial.divX_mul_X_add R]
    rw [map_add, map_mul, LinearMap.add_apply, mul_apply_eq_comp, Polynomial.aeval_X, Polynomial.aeval_C, Module.algebraMap_end_apply, Polynomial.smul_eq_C_mul]
  have hd : (Polynomial.C (R.coeff 0) * V).degree = V.degree := Polynomial.degree_C_mul hR
  rw [e, Polynomial.degree_add_eq_right_of_degree_lt, hd]
  rw [hd]
  exact (le _ _).trans_lt (Polynomial.degree_derivative_lt h0)

/-- Dˢ(tˢQ) ohrani stopnjo.
pomozno -/
theorem deg_s {𝕜 : Type*} [RCLike 𝕜] (s : ℕ) (Q : 𝕜[X]) : (((Polynomial.derivative : 𝕜[X] →ₗ[𝕜] 𝕜[X]) ^ s) (Polynomial.X ^ s * Q)).degree = Q.degree := by
  have h : (((Polynomial.derivative : 𝕜[X] →ₗ[𝕜] 𝕜[X]) ^ s) (Polynomial.X ^ s * Q)).support = Q.support := by
    ext m
    rw [pow_apply_eq_iterate, Polynomial.mem_support_iff, Polynomial.mem_support_iff, Polynomial.coeff_iterate_derivative, Polynomial.coeff_X_pow_mul, nsmul_eq_mul]
    have : (((m + s).descFactorial s : ℕ) : 𝕜) ≠ 0 := by
      have h : (m + s).descFactorial s ≠ 0 := fun h => by have := Nat.descFactorial_eq_zero_iff_lt.1 h; omega
      exact_mod_cast h
    simp [this]
  rw [Polynomial.degree, Polynomial.degree, h]

/-- Nastavek tˢQ(t)e za desno stran q(t)e, deg Q = deg q, s večkratnost ničle μ.
pomozno -/
theorem nastavek_op {𝕜 : Type*} [RCLike 𝕜] {e : ℝ → 𝕜} (he : ContDiff ℝ ∞ e) {μ : 𝕜} (hd : ∀ t, HasDerivAt e (μ * e t) t) {P : 𝕜[X]} (hP : P ≠ 0) (q : 𝕜[X]) :
    ∃ Q : 𝕜[X], Q.degree = q.degree ∧ Polynomial.aeval (D 𝕜) P (mn he (pol (Polynomial.X ^ P.rootMultiplicity μ * Q))) = mn he (pol q) := by
  set s := P.rootMultiplicity μ with hs
  obtain ⟨R, h1, h2⟩ := premik_faktor (Polynomial.pow_rootMultiplicity_dvd P μ)
  rw [← hs] at h1 h2
  have hR : R.coeff 0 ≠ 0 := by
    intro h
    rw [h, mul_zero, hs, Polynomial.eval_iterate_derivative_rootMultiplicity, nsmul_eq_mul, mul_eq_zero] at h2
    rcases h2 with h2 | h2
    · exact Nat.factorial_ne_zero _ (by exact_mod_cast h2)
    · exact Polynomial.eval_divByMonic_pow_rootMultiplicity_ne_zero μ hP h2
  let T : 𝕜[X] →ₗ[𝕜] 𝕜[X] := (Polynomial.aeval (Polynomial.derivative : 𝕜[X] →ₗ[𝕜] 𝕜[X]) R) ∘ₗ ((Polynomial.derivative : 𝕜[X] →ₗ[𝕜] 𝕜[X]) ^ s) ∘ₗ
    LinearMap.mulLeft 𝕜 (Polynomial.X ^ s)
  have hT : ∀ Q, (T Q).degree = Q.degree := fun Q => (deg_op hR _).trans (deg_s s Q)
  have hS : ∀ x ∈ Polynomial.degreeLT 𝕜 (q.natDegree + 1), T x ∈ Polynomial.degreeLT 𝕜 (q.natDegree + 1) := fun x hx => by
    rw [Polynomial.mem_degreeLT] at hx ⊢; rwa [hT]
  have : FiniteDimensional 𝕜 (Polynomial.degreeLT 𝕜 (q.natDegree + 1)) := Module.Finite.equiv (Polynomial.degreeLTEquiv 𝕜 _).symm
  have hi : Function.Injective (T.restrict hS) := by
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    intro x hx
    have : T x.1 = 0 := congrArg Subtype.val hx
    have h3 := hT x.1
    rw [this, Polynomial.degree_zero] at h3
    exact Subtype.ext (Polynomial.degree_eq_bot.1 h3.symm)
  obtain ⟨Q, hQ⟩ := LinearMap.injective_iff_surjective.1 hi ⟨q, Polynomial.mem_degreeLT.2 (Polynomial.degree_le_natDegree.trans_lt (by exact_mod_cast Nat.lt_succ_self _))⟩
  have hQ' : T Q.1 = q := congrArg Subtype.val hQ
  refine ⟨Q.1, (hT Q.1).symm.trans (congrArg _ hQ'), ?_⟩
  rw [premik he hd, h1, aeval_prehod (T := pol) (D₁ := (Polynomial.derivative : 𝕜[X] →ₗ[𝕜] 𝕜[X])) D_pol]
  have h3 : Polynomial.aeval (Polynomial.derivative : 𝕜[X] →ₗ[𝕜] 𝕜[X]) (R * Polynomial.X ^ s) (Polynomial.X ^ s * Q.1) = T Q.1 := by
    rw [map_mul (Polynomial.aeval _) R, mul_apply_eq_comp, map_pow (Polynomial.aeval _), Polynomial.aeval_X]; rfl
  rw [h3, hQ']

/-- Nastavek za f = q(t)e^(μt): obstaja Q iste stopnje kot q, da je tˢQ(t)e^(μt) rešitev, s je večkratnost ničle μ (kompleksno in realno).
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#nastavek
besedilo: »Nastavek je $$y_p = t^s\,Q(t)\,e^{\mu t}.$$ Polinom $Q$ ima isto stopnjo kot $q$ in neznane koeficiente, $s$ pa je večkratnost števila $\mu$ kot ničle polinoma $P$ (če ni ničla, je $s = 0$).« -/
theorem nastavek {n : ℕ} : (∀ (a : Fin n → ℂ) (μ : ℂ) (q : ℂ[X]), ∃ Q : ℂ[X], Q.degree = q.degree ∧
      ∀ t : ℝ, L a (fun t : ℝ => (t : ℂ) ^ (karP a).rootMultiplicity μ * Q.eval (t : ℂ) * Complex.exp (μ * t)) t = q.eval (t : ℂ) * Complex.exp (μ * t)) ∧
    ∀ (a : Fin n → ℝ) (μ : ℝ) (q : ℝ[X]), ∃ Q : ℝ[X], Q.degree = q.degree ∧
      Enacba univ (fun i _ => a i) (fun t => q.eval t * exp (μ * t)) (fun t => t ^ (karP a).rootMultiplicity μ * Q.eval t * exp (μ * t)) := by
  constructor
  · intro a μ q
    obtain ⟨Q, h1, h2⟩ := nastavek_op (ek_gl μ) (ek_od μ) (karP_monic a).1.ne_zero q
    refine ⟨Q, h1, fun t => ?_⟩
    have := congrFun (congrArg Subtype.val h2) t
    rw [L_eq] at this
    refine (congrArg (fun u => L a u t) (funext fun t => ?_)).trans (this.trans ?_)
    · simp [mn, pol, ek]; ring
    · simp [mn, pol, ek]; ring
  · intro a μ q
    obtain ⟨Q, h1, h2⟩ := nastavek_op (er_gl μ) (hexp μ) (karP_monic a).1.ne_zero q
    refine ⟨Q, h1, ?_⟩
    have e : (fun t => t ^ (karP a).rootMultiplicity μ * Q.eval t * exp (μ * t)) = (mn (er_gl μ) (pol (Polynomial.X ^ (karP a).rootMultiplicity μ * Q))).1 := by
      ext t; simp [mn, pol]; ring
    rw [e, enacba_L (mn (er_gl μ) _).2]
    intro t
    rw [← L_eq, h2]
    simp [mn, pol]; ring

/-- Nastavek za sinus in kosinus: za μ = α + iβ sta v rešitvi potrebna oba (Q₁, Q₂ sta realna polinoma).
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#nastavek-sin-cos
besedilo: »Za desno stran $e^{\alpha t}\cos\beta t$ ali $e^{\alpha t}\sin\beta t$ preverimo $\mu = \alpha + i\beta$, v nastavek pa vedno zapišemo sinus **in** kosinus.« -/
theorem nastavek_sin_cos {n : ℕ} (a : Fin n → ℝ) (α β : ℝ) : ∃ A B : ℝ,
    Enacba univ (fun i _ => a i) (fun t => exp (α * t) * cos (β * t))
      (fun t => t ^ (karP fun i => (a i : ℂ)).rootMultiplicity ((α : ℂ) + β * Complex.I) * (exp (α * t) * (A * cos (β * t) + B * sin (β * t)))) ∧
    Enacba univ (fun i _ => a i) (fun t => exp (α * t) * sin (β * t))
      (fun t => t ^ (karP fun i => (a i : ℂ)).rootMultiplicity ((α : ℂ) + β * Complex.I) * (exp (α * t) * (A * sin (β * t) - B * cos (β * t)))) := by
  set μ := (α : ℂ) + β * Complex.I with hμ
  obtain ⟨Q, h1, h2⟩ := nastavek_op (ek_gl μ) (ek_od μ) (karP_monic fun i => (a i : ℂ)).1.ne_zero 1
  set s := (karP fun i => (a i : ℂ)).rootMultiplicity μ
  obtain ⟨c, rfl⟩ : ∃ c, Q = Polynomial.C c := ⟨_, Polynomial.eq_C_of_degree_le_zero (by rw [h1]; simp)⟩
  set u := mn (ek_gl μ) (pol (Polynomial.X ^ s * Polynomial.C c)) with hu
  have ex : ∀ t : ℝ, Complex.exp (μ * t) = ⟨exp (α * t) * cos (β * t), exp (α * t) * sin (β * t)⟩ := fun t => by
    apply Complex.ext
    · rw [Complex.exp_re]; simp [hμ]
    · rw [Complex.exp_im]; simp [hμ]
  have ev : ∀ t : ℝ, u.1 t = Complex.exp (μ * t) * (((t ^ s : ℝ) : ℂ) * c) := fun t => by simp [hu, mn, pol, ek, mul_comm]
  have hr : ∀ t : ℝ, L (fun i => (a i : ℂ)) u.1 t = Complex.exp (μ * t) := fun t => by
    rw [← L_eq, h2]; simp [mn, pol, ek]
  refine ⟨c.re, -c.im, ?_, ?_⟩
  · have e : (fun t => t ^ s * (exp (α * t) * (c.re * cos (β * t) + -c.im * sin (β * t)))) = fun t => (u.1 t).re := by
      ext t; rw [ev, ex, Complex.mul_re, Complex.re_ofReal_mul, Complex.im_ofReal_mul]; ring
    rw [e]
    exact (enacba_L (Complex.reCLM.contDiff.comp u.2)).2 fun t => (L_re_im a u.2 t).1.trans (by rw [hr, ex])
  · have e : (fun t => t ^ s * (exp (α * t) * (c.re * sin (β * t) - -c.im * cos (β * t)))) = fun t => (u.1 t).im := by
      ext t; rw [ev, ex, Complex.mul_im, Complex.re_ofReal_mul, Complex.im_ofReal_mul]; ring
    rw [e]
    exact (enacba_L (Complex.imCLM.contDiff.comp u.2)).2 fun t => (L_re_im a u.2 t).2.trans (by rw [hr, ex])

/-- Kratka formula y_p = B tˢ e^(μt)/P⁽ˢ⁾(μ).
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#kratka-formula
besedilo: »$$y_p = \frac{B\,t^s\,e^{\mu t}}{P^{(s)}(\mu)}.$$« -/
theorem kratka_formula {n : ℕ} (a : Fin n → ℝ) (μ B : ℝ) : (Polynomial.derivative^[(karP a).rootMultiplicity μ] (karP a)).eval μ ≠ 0 ∧
    Enacba univ (fun i _ => a i) (fun t => B * exp (μ * t))
      (fun t => B * t ^ (karP a).rootMultiplicity μ * exp (μ * t) / (Polynomial.derivative^[(karP a).rootMultiplicity μ] (karP a)).eval μ) := by
  set s := (karP a).rootMultiplicity μ with hs
  set d := (Polynomial.derivative^[s] (karP a)).eval μ with hd
  have h0 : d ≠ 0 := by
    rw [hd, hs, Polynomial.eval_iterate_derivative_rootMultiplicity, nsmul_eq_mul]
    exact mul_ne_zero (by exact_mod_cast Nat.factorial_ne_zero _) (Polynomial.eval_divByMonic_pow_rootMultiplicity_ne_zero μ (karP_monic a).1.ne_zero)
  refine ⟨h0, ?_⟩
  have h := resonanca_op (er_gl μ) (hexp μ) (Polynomial.pow_rootMultiplicity_dvd (karP a) μ)
  rw [← hs, ← hd] at h
  have e : (fun t => B * t ^ s * exp (μ * t) / d) = ((B / d) • mn (er_gl μ) (pol (Polynomial.X ^ s))).1 := by ext t; simp [mn, pol]; ring
  rw [e, enacba_L ((B / d) • mn (er_gl μ) (pol (Polynomial.X ^ s))).2]
  intro t
  rw [← L_eq, map_smul, h]
  simp [mn, pol]; field_simp

/-- Odvod sin in cos s koeficientom.
pomozno -/
theorem hcos (k t : ℝ) : HasDerivAt (fun t => cos (k * t)) (-k * sin (k * t)) t := (((hasDerivAt_id' t).const_mul k).cos).congr_deriv (by ring)

/-- Odvod sin(kt).
pomozno -/
theorem hsin (k t : ℝ) : HasDerivAt (fun t => sin (k * t)) (k * cos (k * t)) t := (((hasDerivAt_id' t).const_mul k).sin).congr_deriv (by ring)

/-- Preizkus: y''' + y' = 5 ima partikularno rešitev 5t.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#preizkus-5t
besedilo: »pri $y''' + y' = 5$ je $\mu = 0$ enojna ničla in $P'(0) = 1$, zato $y_p = 5t$. Res je $y_p' = 5$.« -/
theorem preizkus_5t : (∀ x : ℝ, HasDerivAt (fun x : ℝ => x ^ 3 + x) (3 * x ^ 2 + 1) x) ∧ (0 : ℝ) ^ 3 + 0 = 0 ∧ 3 * (0 : ℝ) ^ 2 + 1 = 1 ∧
    Red3 univ 0 1 0 (fun _ => 5) (fun t => 5 * t) ∧ ∀ t, deriv (fun t : ℝ => 5 * t) t = 5 := by
  have h := ver3 (I := univ) (a := 0) (b := 1) (c := 0) (f := fun _ => 5) (g := fun t => 5 * t) (g₁ := fun _ => 5) (g₂ := fun _ => 0) isOpen_univ fun t _ =>
    ⟨((hasDerivAt_id' t).const_mul 5).congr_deriv (by ring), hasDerivAt_const t _, (hasDerivAt_const t _).congr_deriv (by ring)⟩
  exact ⟨fun x => ((hasDerivAt_pow 3 x).add (hasDerivAt_id' x)).congr_deriv (by norm_num), by norm_num, by norm_num, h.1, fun t => (h.2 t (mem_univ t)).1⟩

/-- Preizkus tabele: λ²(λ+5) = 0 da bazo 1, t, e^(−5t), torej splošno rešitev y''' + 5y'' = 0.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#preizkus-baza
besedilo: »$\lambda^2(\lambda+5) = 0$ da bazo $1$, $t$, $e^{-5t}$.« -/
theorem preizkus_baza : (∀ x : ℝ, x ^ 2 * (x + 5) = x ^ 3 + 5 * x ^ 2) ∧
    ∀ y, Red3 univ 5 0 0 (fun _ => 0) y ↔ ∃ C₁ C₂ C₃ : ℝ, ∀ t, y t = C₁ * 1 + C₂ * t + C₃ * exp (-5 * t) + 0 := by
  refine ⟨fun x => by ring, fun y => ?_⟩
  exact spl3 (u₁ := fun _ => 0) (u₂ := fun _ => 0) (v₁ := fun _ => 1) (v₂ := fun _ => 0) (w₁ := fun t => -5 * exp (-5 * t)) (w₂ := fun t => 25 * exp (-5 * t))
    (p := fun _ => 0) (p₁ := fun _ => 0) (p₂ := fun _ => 0)
    (fun t => ⟨hasDerivAt_const t _, hasDerivAt_const t _, (hasDerivAt_const t _).congr_deriv (by ring)⟩)
    (fun t => ⟨hasDerivAt_id' t, hasDerivAt_const t _, (hasDerivAt_const t _).congr_deriv (by ring)⟩)
    (fun t => ⟨hexp (-5) t, ((hexp (-5) t).const_mul (-5)).congr_deriv (by ring), ((hexp (-5) t).const_mul 25).congr_deriv (by ring)⟩)
    (fun t => ⟨hasDerivAt_const t _, hasDerivAt_const t _, (hasDerivAt_const t _).congr_deriv (by ring)⟩)
    (by simp [Matrix.det_fin_three]) y

/-! ## Orodja za primere -/

/-- Odvod e^(−t).
pomozno -/
theorem hexpn (t : ℝ) : HasDerivAt (fun t => exp (-t)) (-exp (-t)) t := ((hasDerivAt_id' t).neg.exp).congr_deriv (by simp)

/-- Stabilnost za tretji red.
pomozno -/
theorem stab3 (a b c : ℝ) : (∀ y, Red3 univ a b c (fun _ => 0) y → Tendsto y atTop (𝓝 0)) ↔ 0 < a ∧ 0 < c ∧ c < a * b := by
  have ec : (![fun _ => c, fun _ => b, fun _ => a] : Fin 3 → ℝ → ℝ) = fun i _ => (![c, b, a] : Fin 3 → ℝ) i := by ext i t; fin_cases i <;> rfl
  simp only [red3, ec]
  rw [stabilnost (by norm_num) ![c, b, a], ← hurwitz]
  refine forall_congr' fun z => ?_
  rw [show z ^ 3 + ∑ i : Fin 3, ((![c, b, a] : Fin 3 → ℝ) i : ℂ) * z ^ (i : ℕ) = z ^ 3 + a * z ^ 2 + b * z + c by simp [Fin.sum_univ_three]; ring]

/-- Kompleksna ničla ±iβ iz rešitve cos βt ali sin βt.
pomozno -/
theorem nicla_iz {n : ℕ} (a : Fin n → ℝ) {β : ℝ} (hβ : β ≠ 0) (h : Enacba univ (fun i _ => a i) (fun _ => 0) (fun t => cos (β * t)) ∨
    Enacba univ (fun i _ => a i) (fun _ => 0) (fun t => sin (β * t))) : (karP fun i => (a i : ℂ)).eval (β * Complex.I) = 0 := by
  set w := (karP fun i => (a i : ℂ)).eval (β * Complex.I)
  have hu : ContDiff ℝ ∞ fun t : ℝ => Complex.exp (β * Complex.I * t) := ek_gl _
  have hL := (karakteristicni_polinom (fun i => (a i : ℂ)) (β * Complex.I)).2
  have hc : (fun t : ℝ => (Complex.exp (β * Complex.I * t)).re) = fun t => cos (β * t) := by ext t; rw [Complex.exp_re]; simp
  have hs : (fun t : ℝ => (Complex.exp (β * Complex.I * t)).im) = fun t => sin (β * t) := by ext t; rw [Complex.exp_im]; simp
  have e0 : Complex.exp (β * Complex.I * (0 : ℝ)) = 1 := by simp
  have e1 : Complex.exp (β * Complex.I * (π / 2 / β : ℝ)) = Complex.I := by
    have : (β : ℂ) ≠ 0 := by exact_mod_cast hβ
    rw [show (β : ℂ) * Complex.I * (π / 2 / β : ℝ) = π / 2 * Complex.I by push_cast; field_simp, Complex.exp_pi_div_two_mul_I]
  rcases h with h | h
  · have k : ∀ t : ℝ, (w * Complex.exp (β * Complex.I * t)).re = 0 := fun t => by
      rw [← hL, ← (L_re_im a hu t).1, hc]
      exact (enacba_L (by fun_prop)).1 h t
    have k0 := k 0
    have k1 := k (π / 2 / β)
    rw [e0, mul_one] at k0
    rw [e1, Complex.mul_I_re] at k1
    exact Complex.ext k0 (by simpa using k1)
  · have k : ∀ t : ℝ, (w * Complex.exp (β * Complex.I * t)).im = 0 := fun t => by
      rw [← hL, ← (L_re_im a hu t).2, hs]
      exact (enacba_L (by fun_prop)).1 h t
    have k0 := k 0
    have k1 := k (π / 2 / β)
    rw [e0, mul_one] at k0
    rw [e1, Complex.mul_I_im] at k1
    exact Complex.ext k1 k0

/-- Enačba s konstantnimi koeficienti z rešitvama te^(μt) in cos βt (ali sin βt) je vsaj četrtega reda.
pomozno -/
theorem najnizji {n : ℕ} (hn : 0 < n) (a : Fin n → ℝ) {μ β : ℝ} (hβ : β ≠ 0) (h1 : Enacba univ (fun i _ => a i) (fun _ => 0) (fun t => t * exp (μ * t)))
    (h2 : Enacba univ (fun i _ => a i) (fun _ => 0) (fun t => cos (β * t)) ∨ Enacba univ (fun i _ => a i) (fun _ => 0) (fun t => sin (β * t))) : 4 ≤ n := by
  set P := karP fun i => (a i : ℂ)
  have hy : ContDiff ℝ ∞ fun t : ℝ => t * exp (μ * t) := by fun_prop
  have k : Polynomial.aeval (D ℂ) P (mn (ek_gl μ) (pol Polynomial.X)) = 0 := Subtype.ext (funext fun t => by
    rw [L_eq]
    have e : (mn (ek_gl μ) (pol Polynomial.X)).1 = fun t : ℝ => ((t * exp (μ * t) : ℝ) : ℂ) := by ext t; simp [mn, pol, ek, mul_comm]
    rw [e, L_ofReal a hy, (enacba_L hy).1 h1 t]; simp)
  rw [premik (ek_gl μ) (ek_od μ)] at k
  set R := P.comp (Polynomial.X + Polynomial.C (μ : ℂ)) with hR
  have k2 : Polynomial.aeval (D ℂ) R (pol Polynomial.X) = pol (Polynomial.C (R.coeff 1) + Polynomial.C (R.coeff 0) * Polynomial.X) := by
    conv_lhs => rw [← Polynomial.divX_mul_X_add R]
    rw [map_add, map_mul, LinearMap.add_apply, mul_apply_eq_comp, Polynomial.aeval_X, D_pol, Polynomial.derivative_X, ← Polynomial.C_1, aeval_konst, Polynomial.aeval_C,
      Module.algebraMap_end_apply, ← map_smul, ← map_add, Polynomial.smul_eq_C_mul, mul_one, Polynomial.coeff_divX, zero_add]
  have k3 : Polynomial.C (R.coeff 1) + Polynomial.C (R.coeff 0) * Polynomial.X = 0 := pol_inj fun t => by
    have := congrFun (congrArg Subtype.val k) t
    rw [k2] at this
    exact (mul_eq_zero.1 this).resolve_left (Complex.exp_ne_zero _)
  have c0 : R.coeff 0 = 0 := by simpa using congrArg (fun p : ℂ[X] => p.coeff 1) k3
  have c1 : R.coeff 1 = 0 := by simpa using congrArg (fun p : ℂ[X] => p.coeff 0) k3
  have d1 : (Polynomial.X - Polynomial.C (μ : ℂ)) ^ 2 ∣ P := by
    obtain ⟨Q, hQ⟩ := Polynomial.X_pow_dvd_iff.2 (show ∀ d < 2, R.coeff d = 0 from fun d hd => by interval_cases d; exacts [c0, c1])
    refine ⟨Q.comp (Polynomial.X - Polynomial.C (μ : ℂ)), ?_⟩
    have e : P = R.comp (Polynomial.X - Polynomial.C (μ : ℂ)) := by rw [hR, Polynomial.comp_assoc]; simp
    rw [e, hQ]; simp [Polynomial.mul_comp, Polynomial.pow_comp]
  have h2' : Enacba univ (fun i _ => a i) (fun _ => 0) (fun t => cos (-β * t)) ∨ Enacba univ (fun i _ => a i) (fun _ => 0) (fun t => sin (-β * t)) := by
    rcases h2 with h | h
    · left; simpa using h
    · right; simpa using lk2 hn isOpen_univ h h (-1) 0
  have d2 : Polynomial.X - Polynomial.C ((β : ℂ) * Complex.I) ∣ P := Polynomial.dvd_iff_isRoot.2 (nicla_iz a hβ h2)
  have d3 : Polynomial.X - Polynomial.C (((-β : ℝ) : ℂ) * Complex.I) ∣ P := Polynomial.dvd_iff_isRoot.2 (nicla_iz a (neg_ne_zero.2 hβ) h2')
  have hβ' : (β : ℂ) ≠ 0 := by exact_mod_cast hβ
  have t1 : IsCoprime (Polynomial.X - Polynomial.C ((β : ℂ) * Complex.I)) (Polynomial.X - Polynomial.C (((-β : ℝ) : ℂ) * Complex.I)) :=
    Polynomial.isCoprime_X_sub_C_of_isUnit_sub (isUnit_iff_ne_zero.2 (by
      rw [show (β : ℂ) * Complex.I - ((-β : ℝ) : ℂ) * Complex.I = 2 * β * Complex.I by push_cast; ring]
      exact mul_ne_zero (mul_ne_zero two_ne_zero hβ') Complex.I_ne_zero))
  have t2 : ∀ x : ℝ, x ≠ 0 → IsCoprime ((Polynomial.X - Polynomial.C (μ : ℂ)) ^ 2) (Polynomial.X - Polynomial.C ((x : ℂ) * Complex.I)) := fun x hx =>
    IsCoprime.pow_left (Polynomial.isCoprime_X_sub_C_of_isUnit_sub (isUnit_iff_ne_zero.2 fun h => hx (by simpa using congrArg Complex.im h)))
  have dv := ((t2 β hβ).mul_right (t2 (-β) (neg_ne_zero.2 hβ))).mul_dvd d1 (t1.mul_dvd d2 d3)
  have := Polynomial.natDegree_le_of_dvd dv (karP_monic _).1.ne_zero
  rw [(karP_monic _).2, ((Polynomial.monic_X_sub_C _).pow 2).natDegree_mul ((Polynomial.monic_X_sub_C _).mul (Polynomial.monic_X_sub_C _)),
    (Polynomial.monic_X_sub_C _).natDegree_mul (Polynomial.monic_X_sub_C _), (Polynomial.monic_X_sub_C _).natDegree_pow] at this
  simp only [Polynomial.natDegree_X_sub_C] at this
  omega

/-! ## Uganka: številke in konec -/

/-- Pri K = 8 je cos(√3 t) rešitev, ki ne zamre; 2π/√3 ≈ 3,63 ms je njena najmanjša pozitivna perioda.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#uganka-perioda
besedilo: »Ničli $\pm i\sqrt3$ pomenita nihanje, ki ne zamre. Perioda je $2\pi/\sqrt3 \approx 3{,}63\,\mathrm{ms}$.« -/
theorem uganka_perioda : Red3 univ 3 3 9 (fun _ => 0) (fun t => cos (√3 * t)) ∧ (∀ t, cos (√3 * (t + 2 * π / √3)) = cos (√3 * t)) ∧
    (∀ p, 0 < p → (∀ t, cos (√3 * (t + p)) = cos (√3 * t)) → 2 * π / √3 ≤ p) ∧ ¬Tendsto (fun t => cos (√3 * t)) atTop (𝓝 0) ∧ |2 * π / √3 - 3.63| < 0.005 := by
  have h3 : √3 ^ 2 = 3 := sq_sqrt (by norm_num)
  have h0 : 0 < √3 := by positivity
  have per : ∀ t, cos (√3 * (t + 2 * π / √3)) = cos (√3 * t) := fun t => by
    rw [show √3 * (t + 2 * π / √3) = √3 * t + 2 * π by field_simp, cos_add_two_pi]
  refine ⟨(ver3 (g₁ := fun t => -√3 * sin (√3 * t)) (g₂ := fun t => -3 * cos (√3 * t)) isOpen_univ fun t _ => ⟨hcos _ t,
      ((hsin _ t).const_mul (-√3)).congr_deriv (by linear_combination (-cos (√3 * t)) * h3), ((hcos _ t).const_mul (-3)).congr_deriv (by ring)⟩).1, per, fun p hp h => ?_, fun h => ?_, ?_⟩
  · have h1 := h 0
    rw [zero_add, mul_zero, cos_zero, cos_eq_one_iff] at h1
    obtain ⟨n, hn⟩ := h1
    have n0 : (0 : ℝ) < n := pos_of_mul_pos_left (by rw [hn]; positivity) two_pi_pos.le
    have n1 : (1 : ℝ) ≤ n := by exact_mod_cast Int.add_one_le_iff.2 (by exact_mod_cast n0 : (0 : ℤ) < n)
    rw [div_le_iff₀ h0, mul_comm p, ← hn]
    nlinarith [two_pi_pos]
  · have ht : Tendsto (fun n : ℕ => (n : ℝ) * (2 * π / √3)) atTop atTop := tendsto_natCast_atTop_atTop.atTop_mul_const (by positivity)
    have := h.comp ht
    have e : ((fun t => cos (√3 * t)) ∘ fun n : ℕ => (n : ℝ) * (2 * π / √3)) = fun _ => 1 := by
      ext n
      simp only [Function.comp]
      rw [show √3 * ((n : ℝ) * (2 * π / √3)) = n * (2 * π) by field_simp, cos_nat_mul_two_pi]
    rw [e] at this
    exact one_ne_zero (tendsto_nhds_unique tendsto_const_nhds this)
  · have l : 1.7320508 < √3 := lt_sqrt_of_sq_lt (by norm_num)
    have u : √3 < 1.7320509 := (sqrt_lt' (by norm_num)).2 (by norm_num)
    have p1 := pi_gt_d4
    have p2 := pi_lt_d4
    refine meja ?_ ?_
    · rw [lt_div_iff₀ h0]; norm_num at *; nlinarith
    · rw [div_lt_iff₀ h0]; norm_num at *; nlinarith

example := uganka_perioda.2.2.1 (2 * π / √3) (by positivity) uganka_perioda.2.1

/-- Razplet uganke: pri dveh členih vsak odmik zamre pri vsakem K > 0, pri treh natanko pri K < 8, frekvenca pri K = 8 je okoli 276 Hz.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#uganka-razplet
besedilo: »Pri dveh členih vsak odmik zamre, tudi če je $K$ milijon. Pri treh pa je že pri $K = 8$ konec miru: vezje trajno niha s frekvenco okoli $276\,\mathrm{Hz}$« -/
theorem uganka_razplet {K : ℝ} (hK : 0 < K) : (∀ y, Enacba univ (fun i _ => (![1 + K, 2] : Fin 2 → ℝ) i) (fun _ => 0) y → Tendsto y atTop (𝓝 0)) ∧
    ((∀ y, Red3 univ 3 3 (1 + K) (fun _ => 0) y → Tendsto y atTop (𝓝 0)) ↔ K < 8) ∧ |1000 * √3 / (2 * π) - 276| < 0.5 := by
  refine ⟨(stabilnost two_pos _).2 fun z hz => ?_, ?_, ?_⟩
  · refine clani_vrednosti.2.2.2.2 K hK z ?_
    simp [Fin.sum_univ_two] at hz
    linear_combination hz
  · rw [stab3]
    constructor
    · rintro ⟨-, -, h⟩; linarith
    · intro h; exact ⟨by norm_num, by linarith, by linarith⟩
  · have l : 1.7320508 < √3 := lt_sqrt_of_sq_lt (by norm_num)
    have u : √3 < 1.7320509 := (sqrt_lt' (by norm_num)).2 (by norm_num)
    have p1 := pi_gt_d4
    have p2 := pi_lt_d4
    refine meja ?_ ?_
    · rw [lt_div_iff₀ (by positivity)]; norm_num at *; linarith
    · rw [div_lt_iff₀ (by positivity)]; norm_num at *; linarith

example := uganka_razplet one_pos

/-- Pri K > 8 ima enačba zanke s tremi členi nihajočo rešitev e^(αt)cos βt z α > 0; ovojnica raste čez vse meje in rešitev sama navzgor ni omejena.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#uganka-narasca
besedilo: »pri večjem $K$ nihanje celo narašča.« -/
theorem uganka_narasca {K : ℝ} (hK : 8 < K) : ∃ α β : ℝ, 0 < α ∧ 0 < β ∧ Red3 univ 3 3 (1 + K) (fun _ => 0) (fun t => exp (α * t) * cos (β * t)) ∧
    Tendsto (fun t => exp (α * t)) atTop atTop ∧ ∀ M, ∃ t, 0 < t ∧ M < exp (α * t) * cos (β * t) := by
  obtain ⟨κ, h2, h3⟩ := kub_koren hK
  have ha : 0 < -1 + κ / 2 := by linarith
  have hb : 0 < √3 / 2 * κ := by positivity
  have ht : Tendsto (fun t => exp ((-1 + κ / 2) * t)) atTop atTop := tendsto_exp_atTop.comp (tendsto_id.const_mul_atTop ha)
  refine ⟨-1 + κ / 2, √3 / 2 * κ, ha, hb, ?_, ht, fun M => ?_⟩
  swap
  · have hn : Tendsto (fun n : ℕ => (n : ℝ) * (2 * π / (√3 / 2 * κ))) atTop atTop := tendsto_natCast_atTop_atTop.atTop_mul_const (by positivity)
    obtain ⟨n, h4, h5⟩ := (((ht.comp hn).eventually_gt_atTop M).and (hn.eventually_gt_atTop 0)).exists
    refine ⟨_, h5, ?_⟩
    rw [show √3 / 2 * κ * ((n : ℝ) * (2 * π / (√3 / 2 * κ))) = n * (2 * π) by field_simp, cos_nat_mul_two_pi, mul_one]
    exact h4
  have r := (uganka_nicle κ _).2 (Or.inr (Or.inl rfl))
  rw [h3] at r
  have k := (tabela_par (n := 3) (a := ![1 + K, 3, 3]) (α := -1 + κ / 2) (β := √3 / 2 * κ) (m := 1) (j := 0) (by
    rw [pow_one, Polynomial.dvd_iff_isRoot, Polynomial.IsRoot, (karakteristicni_polinom _ _).1]
    simp only [Fin.sum_univ_three]
    push_cast at r ⊢
    simp
    linear_combination r) one_pos).1
  have ec : (![fun _ => 1 + K, fun _ => 3, fun _ => 3] : Fin 3 → ℝ → ℝ) = fun i _ => (![1 + K, 3, 3] : Fin 3 → ℝ) i := by ext i t; fin_cases i <;> rfl
  rw [red3, ec]
  simpa using k

example := uganka_narasca (K := 9) (by norm_num)

/-! ## Primer 1 -/

/-- Korak 1: −1 je ničla.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#p1-korak1
besedilo: »$$\begin{aligned} P(-1) &= -1 + 6 - 11 + 6 \\ &= 0. \end{aligned}$$« -/
theorem p1_korak1 : (-1 : ℝ) ^ 3 + 6 * (-1) ^ 2 + 11 * (-1) + 6 = 0 := by
  calc (-1 : ℝ) ^ 3 + 6 * (-1) ^ 2 + 11 * (-1) + 6 = -1 + 6 - 11 + 6 := by norm_num
    _ = 0 := by norm_num

/-- Korak 2: razcep in ničle.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#p1-korak2
besedilo: »$$\begin{aligned} P(\lambda) = {} & (\lambda+1)(\lambda+2) \\ & \cdot (\lambda+3). \end{aligned}$$ Ničle so $-1$, $-2$ in $-3$.« -/
theorem p1_korak2 (z : ℂ) : z ^ 3 + 6 * z ^ 2 + 11 * z + 6 = (z + 1) * (z + 2) * (z + 3) ∧ (z ^ 3 + 6 * z ^ 2 + 11 * z + 6 = 0 ↔ z = -1 ∨ z = -2 ∨ z = -3) := by
  have e : z ^ 3 + 6 * z ^ 2 + 11 * z + 6 = (z + 1) * (z + 2) * (z + 3) := by ring
  exact ⟨e, by rw [e, mul_eq_zero, mul_eq_zero, add_eq_zero_iff_eq_neg, add_eq_zero_iff_eq_neg, add_eq_zero_iff_eq_neg, or_assoc]⟩

/-- Korak 3: sistem za konstante.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#p1-korak3
besedilo: »Začetni pogoji dajo $C_1 + C_2 + C_3 = 0$, $-C_1 - 2C_2 - 3C_3 = 0$ in $C_1 + 4C_2 + 9C_3 = 2$. Rešitev sistema je $C_1 = 1$, $C_2 = -2$, $C_3 = 1$.« -/
theorem p1_korak3 (A B C : ℝ) : (A + B + C = 0 ∧ -A - 2 * B - 3 * C = 0 ∧ A + 4 * B + 9 * C = 2) ↔ A = 1 ∧ B = -2 ∧ C = 1 := by
  constructor
  · rintro ⟨h1, h2, h3⟩; exact ⟨by linarith, by linarith, by linarith⟩
  · rintro ⟨rfl, rfl, rfl⟩; norm_num

/-- Korak 4: edina rešitev začetnega problema.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#p1-korak4
besedilo: »Zato je $\varphi = e^{-t} - 2e^{-2t} + e^{-3t}$, kar je enako $e^{-t}(1-e^{-t})^2$.« -/
theorem p1_korak4 (y : ℝ → ℝ) : ((Red3 univ 6 11 6 (fun _ => 0) y ∧ y 0 = 0 ∧ deriv y 0 = 0 ∧ iteratedDeriv 2 y 0 = 2) ↔
      y = fun t => exp (-t) - 2 * exp (-2 * t) + exp (-3 * t)) ∧ ∀ t : ℝ, exp (-t) - 2 * exp (-2 * t) + exp (-3 * t) = exp (-t) * (1 - exp (-t)) ^ 2 := by
  constructor
  · exact zac3 (g := fun t => exp (-t) - 2 * exp (-2 * t) + exp (-3 * t)) (g₁ := fun t => -exp (-t) + 4 * exp (-2 * t) - 3 * exp (-3 * t)) (g₂ := fun t => exp (-t) - 8 * exp (-2 * t) + 9 * exp (-3 * t))
      (fun t => ⟨(((hexpn t).sub ((hexp (-2) t).const_mul 2)).add (hexp (-3) t)).congr_deriv (by ring),
        (((hexpn t).neg.add ((hexp (-2) t).const_mul 4)).sub ((hexp (-3) t).const_mul 3)).congr_deriv (by ring),
        (((hexpn t).sub ((hexp (-2) t).const_mul 8)).add ((hexp (-3) t).const_mul 9)).congr_deriv (by ring)⟩)
      (by norm_num) (by norm_num) (by norm_num) y
  · intro t
    have e2 : exp (-2 * t) = exp (-t) ^ 2 := by rw [← exp_nat_mul]; congr 1; push_cast; ring
    have e3 : exp (-3 * t) = exp (-t) ^ 3 := by rw [← exp_nat_mul]; congr 1; push_cast; ring
    rw [e2, e3]; ring

/-- Korak 5: odvod q(1−q)² in stacionarna točka t = ln 3 ≈ 1,10.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#p1-korak5
besedilo: »funkcija $q(1-q)^2$ ima odvod $(1-q)(1-3q)$. Za $t > 0$ je $0 < q < 1$, zato pride v poštev le ničla $q = \frac13$, torej $t = \ln 3 \approx 1{,}10\,\mathrm{s}$.« -/
theorem p1_korak5 : (∀ q : ℝ, HasDerivAt (fun q => q * (1 - q) ^ 2) ((1 - q) * (1 - 3 * q)) q) ∧ (∀ t : ℝ, 0 < t → 0 < exp (-t) ∧ exp (-t) < 1) ∧
    (∀ q : ℝ, 0 < q → q < 1 → ((1 - q) * (1 - 3 * q) = 0 ↔ q = 1 / 3)) ∧ (∀ t : ℝ, exp (-t) = 1 / 3 ↔ t = log 3) ∧ |log 3 - 1.10| < 0.005 := by
  refine ⟨fun q => ((hasDerivAt_id' q).mul (((hasDerivAt_id' q).const_sub 1).pow 2)).congr_deriv (by simp only [Pi.pow_apply]; push_cast; ring), fun t ht => ⟨exp_pos _, by simpa using ht⟩,
    fun q _ h1 => ⟨fun h => ?_, by rintro rfl; norm_num⟩, fun t => ?_, meja (by linarith [log_three_gt_d9]) (by linarith [log_three_lt_d9])⟩
  · have := (mul_eq_zero.1 h).resolve_left (by linarith); linarith
  · rw [← exp_log (show (0 : ℝ) < 1 / 3 by norm_num), exp_eq_exp, one_div, log_inv]
    constructor <;> intro h <;> linarith

example := p1_korak5.2.2.1 (1 / 3) (by norm_num) (by norm_num)

/-- Korak 6: vrednost maksimuma.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#p1-korak6
besedilo: »Največji odmik je $\varphi_{\max} = \frac13 \cdot \left(\frac23\right)^2 = \frac{4}{27} \approx 0{,}148$.« -/
theorem p1_korak6 : (1 : ℝ) / 3 * (2 / 3) ^ 2 = 4 / 27 ∧ |(4 : ℝ) / 27 - 0.148| < 0.0005 ∧
    ∀ t : ℝ, 0 ≤ t → exp (-t) * (1 - exp (-t)) ^ 2 ≤ 4 / 27 ∧ (exp (-t) * (1 - exp (-t)) ^ 2 = 4 / 27 ↔ t = log 3) := by
  refine ⟨by norm_num, by rw [abs_lt]; norm_num, fun t ht => ?_⟩
  have h1 : exp (-t) ≤ 1 := by simpa using ht
  have e : 4 / 27 - exp (-t) * (1 - exp (-t)) ^ 2 = (4 / 3 - exp (-t)) * (exp (-t) - 1 / 3) ^ 2 := by ring
  have h2 : 0 ≤ (4 / 3 - exp (-t)) * (exp (-t) - 1 / 3) ^ 2 := mul_nonneg (by linarith) (sq_nonneg _)
  refine ⟨by linarith, ?_⟩
  rw [← p1_korak5.2.2.2.1 t]
  constructor
  · intro h
    have := (mul_eq_zero.1 (e.symm.trans (by linarith) : (4 / 3 - exp (-t)) * (exp (-t) - 1 / 3) ^ 2 = 0)).resolve_left (by linarith)
    have := pow_eq_zero_iff two_ne_zero |>.1 this; linarith
  · intro h; rw [h]; norm_num

example := p1_korak6.2.2 1 zero_le_one

/-- Korak 7: 0,148 rad je okoli 8,5°, odmik je ves čas pozitiven in gre proti 0.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#p1-korak7
besedilo: »roka se odmakne največ za $0{,}148\,\mathrm{rad}$ (okoli $8{,}5^\circ$) po $1{,}10\,\mathrm{s}$, nato se vrne brez nihanja.« -/
theorem p1_korak7 : |4 / 27 * (180 / π) - 8.5| < 0.05 ∧ (∀ t : ℝ, 0 < t → 0 < exp (-t) * (1 - exp (-t)) ^ 2) ∧
    (∀ s t : ℝ, log 3 ≤ s → s < t → exp (-t) * (1 - exp (-t)) ^ 2 < exp (-s) * (1 - exp (-s)) ^ 2) ∧
    Tendsto (fun t => exp (-t) * (1 - exp (-t)) ^ 2) atTop (𝓝 0) := by
  refine ⟨?_, fun t ht => ?_, fun s t hs hst => ?_, ?_⟩
  · have p1 := pi_gt_d4
    have p2 := pi_lt_d4
    rw [show 4 / 27 * (180 / π) = 80 / 3 / π by field_simp; norm_num]
    refine meja ?_ ?_
    · rw [lt_div_iff₀ pi_pos]; norm_num at *; linarith
    · rw [div_lt_iff₀ pi_pos]; norm_num at *; linarith
  · have h := (p1_korak5.2.1 t ht).2
    exact mul_pos (exp_pos _) (pow_pos (by linarith) 2)
  · have h1 : exp (-s) ≤ 1 / 3 := by
      rw [← (p1_korak5.2.2.2.1 (log 3)).2 rfl, exp_le_exp]; linarith
    have h2 : exp (-t) < exp (-s) := exp_lt_exp.2 (by linarith)
    have h3 := exp_pos (-t)
    set p := exp (-t)
    set q := exp (-s)
    have e : q * (1 - q) ^ 2 - p * (1 - p) ^ 2 = (q - p) * (1 - 2 * (q + p) + (q ^ 2 + q * p + p ^ 2)) := by ring
    have h4 : 0 < 1 - 2 * (q + p) + (q ^ 2 + q * p + p ^ 2) := by nlinarith [mul_pos (sub_pos.2 h2) (sub_pos.2 h2), sq_nonneg (q + p - 2 / 3), sq_nonneg (q - p)]
    have := mul_pos (sub_pos.2 h2) h4
    linarith
  · have h : Tendsto (fun t : ℝ => exp (-t)) atTop (𝓝 0) := tendsto_exp_neg_atTop_nhds_zero
    simpa using h.mul ((h.const_sub 1).pow 2)

example := p1_korak7.2.2.1 (log 3) (log 3 + 1) le_rfl (by linarith)

/-! ## Primer 2 -/

/-- Korak 1: (λ+1)³ = λ³ + 3λ² + 3λ + 1 ima samo ničlo −1.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#p2-korak1
besedilo: »Karakteristična enačba $(\lambda+1)^3 = 0$ ima trojno ničlo $-1$.« -/
theorem p2_korak1 (z : ℂ) : z ^ 3 + 3 * z ^ 2 + 3 * z + 1 = (z + 1) ^ 3 ∧ ((z + 1) ^ 3 = 0 ↔ z = -1) :=
  ⟨by ring, by rw [pow_eq_zero_iff three_ne_zero, add_eq_zero_iff_eq_neg]⟩

/-- Koraka 2 in 3: u_p = 6 in splošna rešitev.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#p2-splosna
besedilo: »$$\begin{aligned} u = {} & 6 + e^{-t}(C_1 \\ & + C_2t + C_3t^2). \end{aligned}$$« -/
theorem p2_splosna : Red3 univ 3 3 1 (fun _ => 6) (fun _ => 6) ∧
    ∀ y, Red3 univ 3 3 1 (fun _ => 6) y ↔ ∃ C₁ C₂ C₃ : ℝ, ∀ t, y t = 6 + exp (-t) * (C₁ + C₂ * t + C₃ * t ^ 2) := by
  have hp : ∀ t : ℝ, HasDerivAt (fun _ : ℝ => (6 : ℝ)) 0 t ∧ HasDerivAt (fun _ : ℝ => (0 : ℝ)) 0 t ∧ HasDerivAt (fun _ : ℝ => (0 : ℝ)) (6 - 3 * 0 - 3 * 0 - 1 * 6) t :=
    fun t => ⟨hasDerivAt_const t _, hasDerivAt_const t _, (hasDerivAt_const t _).congr_deriv (by ring)⟩
  refine ⟨(ver3 (g₁ := fun _ => 0) (g₂ := fun _ => 0) isOpen_univ fun t _ => hp t).1, fun y => ?_⟩
  have h := spl3 (a := 3) (b := 3) (c := 1) (f := fun _ => 6) (p := fun _ => 6) (p₁ := fun _ => 0) (p₂ := fun _ => 0)
    (u := fun t => exp (-t)) (u₁ := fun t => -exp (-t)) (u₂ := fun t => exp (-t))
    (v := fun t => t * exp (-t)) (v₁ := fun t => (1 - t) * exp (-t)) (v₂ := fun t => (t - 2) * exp (-t))
    (w := fun t => t ^ 2 * exp (-t)) (w₁ := fun t => (2 * t - t ^ 2) * exp (-t)) (w₂ := fun t => (2 - 4 * t + t ^ 2) * exp (-t))
    (fun t => ⟨hexpn t, (hexpn t).neg.congr_deriv (by ring), (hexpn t).congr_deriv (by ring)⟩)
    (fun t => ⟨((hasDerivAt_id' t).mul (hexpn t)).congr_deriv (by ring), (((hasDerivAt_id' t).const_sub 1).mul (hexpn t)).congr_deriv (by ring),
      (((hasDerivAt_id' t).sub_const 2).mul (hexpn t)).congr_deriv (by ring)⟩)
    (fun t => ⟨((hasDerivAt_pow 2 t).mul (hexpn t)).congr_deriv (by push_cast; ring),
      ((((hasDerivAt_id' t).const_mul 2).sub (hasDerivAt_pow 2 t)).mul (hexpn t)).congr_deriv (by simp only [Pi.sub_apply]; push_cast; ring),
      ((((hasDerivAt_id' t).const_mul 4).const_sub 2 |>.add (hasDerivAt_pow 2 t)).mul (hexpn t)).congr_deriv (by simp only [Pi.add_apply]; push_cast; ring)⟩)
    hp (by simp [Matrix.det_fin_three]) y
  rw [h]
  exact exists_congr fun A => exists_congr fun B => exists_congr fun C => forall_congr' fun t => by
    rw [show A * exp (-t) + B * (t * exp (-t)) + C * (t ^ 2 * exp (-t)) + 6 = 6 + exp (-t) * (A + B * t + C * t ^ 2) by ring]

/-- Korak 4: C₁ = −6, C₂ = −6.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#p2-korak4
besedilo: »Iz $u(0) = 0$ sledi $C_1 = -6$. Pogoj $u'(0) = C_2 - C_1 = 0$ da $C_2 = -6$.« -/
theorem p2_korak4 (A B C : ℝ) : HasDerivAt (fun t => 6 + exp (-t) * (A + B * t + C * t ^ 2)) (B - A) 0 ∧
    (6 + exp (-0) * (A + B * 0 + C * 0 ^ 2) = 0 ∧ B - A = 0 ↔ A = -6 ∧ B = -6) := by
  refine ⟨(((hexpn 0).mul ((((hasDerivAt_id' 0).const_mul B).const_add A).add ((hasDerivAt_pow 2 0).const_mul C))).const_add 6).congr_deriv (by simp; ring), ?_⟩
  simp only [neg_zero, exp_zero]
  constructor
  · rintro ⟨h1, h2⟩; constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; norm_num

/-- Korak 5: u''(0) = C₁ − 2C₂ + 2C₃ = 0 da C₃ = −3.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#p2-korak5
besedilo: »Pogoj $u''(0) = C_1 - 2C_2 + 2C_3 = 0$ da $C_3 = -3$.« -/
theorem p2_korak5 (A B C : ℝ) : (∀ t, HasDerivAt (fun t => 6 + exp (-t) * (A + B * t + C * t ^ 2)) (exp (-t) * (B - A + (2 * C - B) * t - C * t ^ 2)) t) ∧
    HasDerivAt (fun t => exp (-t) * (B - A + (2 * C - B) * t - C * t ^ 2)) (A - 2 * B + 2 * C) 0 ∧ ((-6 : ℝ) - 2 * (-6) + 2 * C = 0 ↔ C = -3) := by
  refine ⟨fun t => (((hexpn t).mul ((((hasDerivAt_id' t).const_mul B).const_add A).add ((hasDerivAt_pow 2 t).const_mul C))).const_add 6).congr_deriv (by
      simp only [Pi.add_apply]; push_cast; ring),
    ((hexpn 0).mul ((((hasDerivAt_id' 0).const_mul (2 * C - B)).const_add (B - A)).sub ((hasDerivAt_pow 2 0).const_mul C))).congr_deriv (by simp; ring), ?_⟩
  constructor <;> intro h <;> linarith

/-- Meje za e^(−3).
pomozno -/
theorem e3 : 0.049786 < exp (-3) ∧ exp (-3) < 0.04979 := by
  have a := exp_neg_one_gt_d9
  have b := exp_neg_one_lt_d9
  have e : exp (-3) = exp (-1) ^ 3 := by rw [← exp_nat_mul]; norm_num
  have p3 : (0.367879 : ℝ) ^ 3 < exp (-1) ^ 3 := by gcongr; linarith
  have p4 : exp (-1) ^ 3 < (0.367880 : ℝ) ^ 3 := by gcongr; linarith
  rw [e]; norm_num at *; constructor <;> linarith

/-- Korak 6: edina rešitev in vrednost pri t = 3.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#p2-korak6
besedilo: »$$u = 6 - 6e^{-t}\left(1 + t + \frac{t^2}{2}\right).$$ Pri $t = 3$ je oklepaj $1 + 3 + 4{,}5 = 8{,}5$, zato je $u \approx 3{,}46\,\mathrm{V}$.« -/
theorem p2_korak6 (y : ℝ → ℝ) : ((Red3 univ 3 3 1 (fun _ => 6) y ∧ y 0 = 0 ∧ deriv y 0 = 0 ∧ iteratedDeriv 2 y 0 = 0) ↔ y = fun t => 6 - 6 * exp (-t) * (1 + t + t ^ 2 / 2)) ∧
    (1 : ℝ) + 3 + 3 ^ 2 / 2 = 8.5 ∧ |6 - 6 * exp (-3) * 8.5 - 3.46| < 0.005 := by
  refine ⟨zac3 (g₁ := fun t => 3 * t ^ 2 * exp (-t)) (g₂ := fun t => (6 * t - 3 * t ^ 2) * exp (-t)) (fun t => ⟨?_, ?_, ?_⟩) (by norm_num) (by norm_num) (by norm_num) y,
    by norm_num, ?_⟩
  · exact ((((hexpn t).const_mul 6).mul (((hasDerivAt_id' t).const_add 1).add ((hasDerivAt_pow 2 t).div_const 2))).const_sub 6).congr_deriv (by
      simp only [Pi.add_apply]; push_cast; ring)
  · exact (((hasDerivAt_pow 2 t).const_mul 3).mul (hexpn t)).congr_deriv (by push_cast; ring)
  · exact ((((hasDerivAt_id' t).const_mul 6).sub ((hasDerivAt_pow 2 t).const_mul 3)).mul (hexpn t)).congr_deriv (by simp only [Pi.sub_apply]; push_cast; ring)
  · obtain ⟨a, b⟩ := e3
    norm_num at *
    exact meja (by linarith) (by linarith)

/-- Korak 7: en sam člen bi po 3 ms dosegel 5,70 V.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#p2-korak7
besedilo: »En sam člen bi takrat dosegel že $6(1-e^{-3}) \approx 5{,}70\,\mathrm{V}$« -/
theorem p2_korak7 : (∀ t, HasDerivAt (fun t => 6 * (1 - exp (-t))) (6 - 6 * (1 - exp (-t))) t) ∧ 6 * (1 - exp (-0)) = 0 ∧ |6 * (1 - exp (-3)) - 5.70| < 0.005 := by
  refine ⟨fun t => (((hexpn t).const_sub 1).const_mul 6).congr_deriv (by ring), by norm_num, ?_⟩
  obtain ⟨a, b⟩ := e3
  norm_num at *
  exact meja (by linarith) (by linarith)

/-! ## Primer 3 -/

/-- Korak 1: LC = 2,5·10⁻⁷ s², ω₀² = 4·10⁶ s⁻², v milisekundah 4.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#p3-korak1
besedilo: »Velja $LC = 2{,}5 \cdot 10^{-7}\,\mathrm{s^2}$, zato je $\omega_0^2 = 4 \cdot 10^6\,\mathrm{s^{-2}}$. V milisekundah je to $\omega_0^2 = 4$.« -/
theorem p3_korak1 : (25e-3 : ℝ) * 10e-6 = 2.5e-7 ∧ 1 / (2.5e-7 : ℝ) = 4 * 10 ^ 6 ∧ (4 * 10 ^ 6 : ℝ) * (1e-3) ^ 2 = 4 := by norm_num

/-- Korak 2: iz LC-filtra in RC-člena sledi enačba tretjega reda.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#p3-korak2
besedilo: »$$\begin{aligned} & u''' + u'' + 4u' + 4u \\ & = 8 + 10e^{-t}. \end{aligned}$$« -/
theorem p3_korak2 {u u' w w' w'' : ℝ → ℝ} (h1 : ∀ t, HasDerivAt u (u' t) t ∧ u' t + u t = w t) (h2 : ∀ t, HasDerivAt w (w' t) t ∧ HasDerivAt w' (w'' t) t)
    (h3 : ∀ t, w'' t + 4 * w t = 4 * (2 + 2.5 * exp (-t))) : Red3 univ 1 4 4 (fun t => 8 + 10 * exp (-t)) u :=
  (ver3 (g₁ := fun t => w t - u t) (g₂ := fun t => w' t - w t + u t) isOpen_univ fun t _ => by
    obtain ⟨a1, a2⟩ := h1 t
    obtain ⟨b1, b2⟩ := h2 t
    have c := h3 t
    norm_num at c
    exact ⟨a1.congr_deriv (by linarith), (b1.sub a1).congr_deriv (by linarith), ((b2.sub b1).add a1).congr_deriv (by linarith)⟩).1

/-- Funkcija 2 + (2t − 0,8)e^(−t) − 1,2cos 2t − 1,4sin 2t z odvodi.
pomozno -/
theorem p3_ver (t : ℝ) : HasDerivAt (fun t => 2 + (2 * t - 0.8) * exp (-t) - 1.2 * cos (2 * t) - 1.4 * sin (2 * t))
      ((2.8 - 2 * t) * exp (-t) + 2.4 * sin (2 * t) - 2.8 * cos (2 * t)) t ∧
    HasDerivAt (fun t => (2.8 - 2 * t) * exp (-t) + 2.4 * sin (2 * t) - 2.8 * cos (2 * t)) ((2 * t - 4.8) * exp (-t) + 4.8 * cos (2 * t) + 5.6 * sin (2 * t)) t ∧
    HasDerivAt (fun t => (2 * t - 4.8) * exp (-t) + 4.8 * cos (2 * t) + 5.6 * sin (2 * t)) (8 + 10 * exp (-t) - 1 * ((2 * t - 4.8) * exp (-t) + 4.8 * cos (2 * t) + 5.6 * sin (2 * t)) -
      4 * ((2.8 - 2 * t) * exp (-t) + 2.4 * sin (2 * t) - 2.8 * cos (2 * t)) - 4 * (2 + (2 * t - 0.8) * exp (-t) - 1.2 * cos (2 * t) - 1.4 * sin (2 * t))) t :=
  ⟨((((((hasDerivAt_id' t).const_mul 2).sub_const 0.8).mul (hexpn t)).const_add 2 |>.sub ((hcos 2 t).const_mul 1.2)).sub ((hsin 2 t).const_mul 1.4)).congr_deriv (by ring),
    (((((hasDerivAt_id' t).const_mul 2).const_sub 2.8).mul (hexpn t)).add ((hsin 2 t).const_mul 2.4) |>.sub ((hcos 2 t).const_mul 2.8)).congr_deriv (by ring),
    (((((hasDerivAt_id' t).const_mul 2).sub_const 4.8).mul (hexpn t)).add ((hcos 2 t).const_mul 4.8) |>.add ((hsin 2 t).const_mul 5.6)).congr_deriv (by ring)⟩

example := p3_korak2 (u := fun t => 2 + (2 * t - 0.8) * exp (-t) - 1.2 * cos (2 * t) - 1.4 * sin (2 * t)) (w := fun t => 2 + 2 * exp (-t) + 1 * sin (2 * t) - 4 * cos (2 * t))
  (w' := fun t => -2 * exp (-t) + 2 * cos (2 * t) + 8 * sin (2 * t)) (w'' := fun t => 2 * exp (-t) - 4 * sin (2 * t) + 16 * cos (2 * t))
  (fun t => ⟨(p3_ver t).1, by ring⟩)
  (fun t => ⟨((((hexpn t).const_mul 2).const_add 2 |>.add ((hsin 2 t).const_mul 1)).sub ((hcos 2 t).const_mul 4)).congr_deriv (by ring),
    ((((hexpn t).const_mul (-2)).add ((hcos 2 t).const_mul 2)).add ((hsin 2 t).const_mul 8)).congr_deriv (by ring)⟩) (fun t => by ring)

/-- Partikularni del 2 + 2te^(−t) z odvodi.
pomozno -/
theorem p3_part (t : ℝ) : HasDerivAt (fun t => 2 + 2 * t * exp (-t)) ((2 - 2 * t) * exp (-t)) t ∧ HasDerivAt (fun t => (2 - 2 * t) * exp (-t)) ((2 * t - 4) * exp (-t)) t ∧
    HasDerivAt (fun t => (2 * t - 4) * exp (-t)) (8 + 10 * exp (-t) - 1 * ((2 * t - 4) * exp (-t)) - 4 * ((2 - 2 * t) * exp (-t)) - 4 * (2 + 2 * t * exp (-t))) t :=
  ⟨((((hasDerivAt_id' t).const_mul 2).mul (hexpn t)).const_add 2).congr_deriv (by ring), ((((hasDerivAt_id' t).const_mul 2).const_sub 2).mul (hexpn t)).congr_deriv (by ring),
    ((((hasDerivAt_id' t).const_mul 2).sub_const 4).mul (hexpn t)).congr_deriv (by ring)⟩

/-- Splošna rešitev za poljubno desno stran z znano partikularno.
pomozno -/
theorem p3_spl {f p p₁ p₂ : ℝ → ℝ} (hp : ∀ t, HasDerivAt p (p₁ t) t ∧ HasDerivAt p₁ (p₂ t) t ∧ HasDerivAt p₂ (f t - 1 * p₂ t - 4 * p₁ t - 4 * p t) t) (y : ℝ → ℝ) :
    Red3 univ 1 4 4 f y ↔ ∃ C₁ C₂ C₃ : ℝ, ∀ t, y t = C₁ * exp (-t) + C₂ * cos (2 * t) + C₃ * sin (2 * t) + p t :=
  spl3 (u₁ := fun t => -exp (-t)) (u₂ := fun t => exp (-t)) (v₁ := fun t => -2 * sin (2 * t)) (v₂ := fun t => -4 * cos (2 * t))
    (w₁ := fun t => 2 * cos (2 * t)) (w₂ := fun t => -4 * sin (2 * t))
    (fun t => ⟨hexpn t, (hexpn t).neg.congr_deriv (by ring), (hexpn t).congr_deriv (by ring)⟩)
    (fun t => ⟨hcos 2 t, ((hsin 2 t).const_mul (-2)).congr_deriv (by ring), ((hcos 2 t).const_mul (-4)).congr_deriv (by ring)⟩)
    (fun t => ⟨hsin 2 t, ((hcos 2 t).const_mul 2).congr_deriv (by ring), ((hsin 2 t).const_mul (-4)).congr_deriv (by ring)⟩)
    hp (by simp [Matrix.det_fin_three]; norm_num) y

/-- Korak 3: ničle −1, ±2i in homogena rešitev.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#p3-korak3
besedilo: »$$\begin{aligned} u_h = {} & C_1e^{-t} \\ & + C_2\cos 2t + C_3\sin 2t. \end{aligned}$$« -/
theorem p3_korak3 : (∀ z : ℂ, z ^ 3 + z ^ 2 + 4 * z + 4 = (z + 1) * (z ^ 2 + 4) ∧ (z ^ 3 + z ^ 2 + 4 * z + 4 = 0 ↔ z = -1 ∨ z = 2 * Complex.I ∨ z = -(2 * Complex.I))) ∧
    ∀ y, Red3 univ 1 4 4 (fun _ => 0) y ↔ ∃ C₁ C₂ C₃ : ℝ, ∀ t, y t = C₁ * exp (-t) + C₂ * cos (2 * t) + C₃ * sin (2 * t) := by
  constructor
  · intro z
    have e : z ^ 3 + z ^ 2 + 4 * z + 4 = (z + 1) * (z ^ 2 + 4) := by ring
    have e2 : z ^ 2 + 4 = (z - 2 * Complex.I) * (z + 2 * Complex.I) := by linear_combination 4 * Complex.I_sq
    exact ⟨e, by rw [e, e2, mul_eq_zero, mul_eq_zero, sub_eq_zero, add_eq_zero_iff_eq_neg, add_eq_zero_iff_eq_neg]⟩
  · intro y
    have := p3_spl (f := fun _ => 0) (p := fun _ => 0) (p₁ := fun _ => 0) (p₂ := fun _ => 0)
      (fun t => ⟨hasDerivAt_const t _, hasDerivAt_const t _, (hasDerivAt_const t _).congr_deriv (by ring)⟩) y
    simpa using this

/-- Korak 4: konstanta 2 reši enačbo z desno stranjo 8.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#p3-korak4
besedilo: »Za $8$ je nastavek konstanta: $4A_0 = 8$, torej $A_0 = 2$.« -/
theorem p3_korak4 (A : ℝ) : (4 * A = 8 ↔ A = 2) ∧ Red3 univ 1 4 4 (fun _ => 8) (fun _ => 2) :=
  ⟨by constructor <;> intro h <;> linarith, (ver3 (g₁ := fun _ => 0) (g₂ := fun _ => 0) isOpen_univ fun t _ =>
    ⟨hasDerivAt_const t _, hasDerivAt_const t _, (hasDerivAt_const t _).congr_deriv (by ring)⟩).1⟩

/-- Ate^(−t) z odvodi.
pomozno -/
theorem tver (A t : ℝ) : HasDerivAt (fun t => A * t * exp (-t)) (A * (1 - t) * exp (-t)) t ∧ HasDerivAt (fun t => A * (1 - t) * exp (-t)) (A * (t - 2) * exp (-t)) t ∧
    HasDerivAt (fun t => A * (t - 2) * exp (-t)) (A * (3 - t) * exp (-t)) t :=
  ⟨(((hasDerivAt_id' t).const_mul A).mul (hexpn t)).congr_deriv (by ring), ((((hasDerivAt_id' t).const_sub 1).const_mul A).mul (hexpn t)).congr_deriv (by ring),
    ((((hasDerivAt_id' t).sub_const 2).const_mul A).mul (hexpn t)).congr_deriv (by ring)⟩

/-- Korak 5: P'(−1) = 5 in A = 2.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#p3-korak5
besedilo: »Nastavek je $Ate^{-t}$. Ker je $P'(\lambda) = 3\lambda^2 + 2\lambda + 4$, dobimo $P'(-1) = 3 - 2 + 4 = 5$ in $A = \frac{10}{5} = 2$.« -/
theorem p3_korak5 : (∀ x : ℝ, HasDerivAt (fun x => x ^ 3 + x ^ 2 + 4 * x + 4) (3 * x ^ 2 + 2 * x + 4) x) ∧ 3 * (-1 : ℝ) ^ 2 + 2 * (-1) + 4 = 3 - 2 + 4 ∧ (3 : ℝ) - 2 + 4 = 5 ∧
    (10 : ℝ) / 5 = 2 ∧ ∀ A : ℝ, Red3 univ 1 4 4 (fun t => 10 * exp (-t)) (fun t => A * t * exp (-t)) ↔ A = 2 := by
  refine ⟨fun x => ((((hasDerivAt_pow 3 x).add (hasDerivAt_pow 2 x)).add ((hasDerivAt_id' x).const_mul 4)).add_const 4).congr_deriv (by push_cast; ring), by norm_num, by norm_num,
    by norm_num, fun A => ⟨fun h => ?_, ?_⟩⟩
  · have k := (ver3 (I := univ) (a := 1) (b := 4) (c := 4) (f := fun t => 5 * A * exp (-t)) (g := fun t => A * t * exp (-t)) (g₁ := fun t => A * (1 - t) * exp (-t))
      (g₂ := fun t => A * (t - 2) * exp (-t)) isOpen_univ fun t _ => ⟨(tver A t).1, (tver A t).2.1, (tver A t).2.2.congr_deriv (by ring)⟩).1
    have := (k.2 0 (mem_univ 0)).symm.trans (h.2 0 (mem_univ 0))
    simp at this; linarith
  · rintro rfl
    exact (ver3 (g₁ := fun t => 2 * (1 - t) * exp (-t)) (g₂ := fun t => 2 * (t - 2) * exp (-t)) isOpen_univ fun t _ =>
      ⟨(tver 2 t).1, (tver 2 t).2.1, (tver 2 t).2.2.congr_deriv (by ring)⟩).1

/-- Korak 6: splošna rešitev.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#p3-korak6
besedilo: »$$\begin{aligned} u = {} & 2 + 2te^{-t} + C_1e^{-t} \\ & + C_2\cos 2t + C_3\sin 2t. \end{aligned}$$« -/
theorem p3_korak6 (y : ℝ → ℝ) : Red3 univ 1 4 4 (fun t => 8 + 10 * exp (-t)) y ↔
    ∃ C₁ C₂ C₃ : ℝ, ∀ t, y t = C₁ * exp (-t) + C₂ * cos (2 * t) + C₃ * sin (2 * t) + (2 + 2 * t * exp (-t)) := p3_spl p3_part y

/-- Koraka 7 in 8: sistem za konstante.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#p3-konstante
besedilo: »Iz prve in tretje enačbe je $C_2 = -1{,}2$ in $C_1 = -0{,}8$, iz druge $C_3 = -1{,}4$.« -/
theorem p3_konstante (A B C : ℝ) : (2 + A + B = 0 ∧ 2 - A + 2 * C = 0 ∧ -4 + A - 4 * B = 0) ↔ B = -1.2 ∧ A = -0.8 ∧ C = -1.4 := by
  constructor
  · rintro ⟨h1, h2, h3⟩; norm_num; exact ⟨by linarith, by linarith, by linarith⟩
  · rintro ⟨rfl, rfl, rfl⟩; norm_num

/-- Korak 9: edina rešitev začetnega problema.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#p3-odgovor
besedilo: »$$\begin{aligned} u = {} & 2 + (2t - 0{,}8)e^{-t} \\ & - 1{,}2\cos 2t - 1{,}4\sin 2t. \end{aligned}$$« -/
theorem p3_odgovor (y : ℝ → ℝ) : (Red3 univ 1 4 4 (fun t => 8 + 10 * exp (-t)) y ∧ y 0 = 0 ∧ deriv y 0 = 0 ∧ iteratedDeriv 2 y 0 = 0) ↔
    y = fun t => 2 + (2 * t - 0.8) * exp (-t) - 1.2 * cos (2 * t) - 1.4 * sin (2 * t) :=
  zac3 p3_ver (by norm_num) (by norm_num) (by norm_num) y

/-- Korak 9: resonančni člen zamre, ostane nihanje z amplitudo √(1,2² + 1,4²) ≈ 1,84 okoli 2.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#p3-amplituda
besedilo: »Po dolgem času ostane $2\,\mathrm{V}$ in nihanje z amplitudo $\sqrt{1{,}2^2 + 1{,}4^2} \approx 1{,}84\,\mathrm{V}$. Resonančni člen zamre, ker je $te^{-t} \to 0$« -/
theorem p3_amplituda : Tendsto (fun t : ℝ => t * exp (-t)) atTop (𝓝 0) ∧
    Tendsto (fun t => (2 + (2 * t - 0.8) * exp (-t) - 1.2 * cos (2 * t) - 1.4 * sin (2 * t)) - (2 - (1.2 * cos (2 * t) + 1.4 * sin (2 * t)))) atTop (𝓝 0) ∧
    (∃ φ, ∀ t, 1.2 * cos (2 * t) + 1.4 * sin (2 * t) = √(1.2 ^ 2 + 1.4 ^ 2) * cos (2 * t - φ)) ∧ |√(1.2 ^ 2 + 1.4 ^ 2) - 1.84| < 0.005 := by
  have h1 : Tendsto (fun t : ℝ => t * exp (-t)) atTop (𝓝 0) := by simpa using (t_na_j 1 (-1)).2 (by norm_num)
  have h2 : Tendsto (fun t : ℝ => exp (-t)) atTop (𝓝 0) := tendsto_exp_neg_atTop_nhds_zero
  refine ⟨h1, ?_, ⟨Complex.arg ⟨1.2, 1.4⟩, fun t => ?_⟩, ?_⟩
  · have := (h1.const_mul 2).sub (h2.const_mul 0.8)
    simp only [mul_zero, sub_zero] at this
    exact this.congr fun t => by ring
  · have hn : √(1.2 ^ 2 + 1.4 ^ 2) = ‖(⟨1.2, 1.4⟩ : ℂ)‖ := by rw [Complex.norm_def, Complex.normSq_mk]; congr 1; ring
    have c := Complex.norm_mul_cos_arg (⟨1.2, 1.4⟩ : ℂ)
    have s := Complex.norm_mul_sin_arg (⟨1.2, 1.4⟩ : ℂ)
    simp only at c s
    rw [hn, cos_sub, mul_add]
    linear_combination (-cos (2 * t)) * c - sin (2 * t) * s
  · refine meja ?_ ?_
    · exact lt_sqrt_of_sq_lt (by norm_num)
    · rw [sqrt_lt' (by norm_num)]; norm_num

/-! ## Primer 4 -/

/-- Zmnožek faktorjev.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#p4-produkt
besedilo: »Produkt $(\lambda^2 + 4\lambda + 4)(\lambda^2 + 9)$ je $$\lambda^4 + 4\lambda^3 + 13\lambda^2 + 36\lambda + 36,$$« -/
theorem p4_produkt (x : ℝ) : (x + 2) ^ 2 * (x ^ 2 + 9) = (x ^ 2 + 4 * x + 4) * (x ^ 2 + 9) ∧ (x ^ 2 + 4 * x + 4) * (x ^ 2 + 9) = x ^ 4 + 4 * x ^ 3 + 13 * x ^ 2 + 36 * x + 36 :=
  ⟨by ring, by ring⟩

/-- Enačba četrtega reda ima rešitvi te^(−2t) in cos 3t; nobena enačba nižjega reda z realnimi konstantnimi koeficienti nima obeh.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#p4-enacba
besedilo: »$$\begin{aligned} & y^{(4)} + 4y''' + 13y'' \\ & + 36y' + 36y = 0. \end{aligned}$$ Je četrtega reda in potrebuje štiri začetne pogoje.« -/
theorem p4_enacba : Red4 4 13 36 36 (fun t => t * exp (-2 * t)) ∧ Red4 4 13 36 36 (fun t => cos (3 * t)) ∧
    ∀ n, 0 < n → ∀ a : Fin n → ℝ, Enacba univ (fun i _ => a i) (fun _ => 0) (fun t => t * exp (-2 * t)) → Enacba univ (fun i _ => a i) (fun _ => 0) (fun t => cos (3 * t)) → 4 ≤ n := by
  refine ⟨(ver4 (g₁ := fun t => (1 - 2 * t) * exp (-2 * t)) (g₂ := fun t => (4 * t - 4) * exp (-2 * t)) (g₃ := fun t => (12 - 8 * t) * exp (-2 * t)) fun t => ⟨?_, ?_, ?_, ?_⟩).1,
    (ver4 (g₁ := fun t => -3 * sin (3 * t)) (g₂ := fun t => -9 * cos (3 * t)) (g₃ := fun t => 27 * sin (3 * t)) fun t => ⟨hcos 3 t, ?_, ?_, ?_⟩).1,
    fun n hn a h1 h2 => najnizji hn a three_ne_zero h1 (Or.inl h2)⟩
  · exact ((hasDerivAt_id' t).mul (hexp (-2) t)).congr_deriv (by ring)
  · exact ((((hasDerivAt_id' t).const_mul 2).const_sub 1).mul (hexp (-2) t)).congr_deriv (by ring)
  · exact ((((hasDerivAt_id' t).const_mul 4).sub_const 4).mul (hexp (-2) t)).congr_deriv (by ring)
  · exact ((((hasDerivAt_id' t).const_mul 8).const_sub 12).mul (hexp (-2) t)).congr_deriv (by ring)
  · exact ((hsin 3 t).const_mul (-3)).congr_deriv (by ring)
  · exact ((hcos 3 t).const_mul (-9)).congr_deriv (by ring)
  · exact ((hsin 3 t).const_mul 27).congr_deriv (by ring)

/-- Konstantni koeficienti v zapisu z vektorjem.
pomozno -/
theorem red4k {a b c d : ℝ} {y : ℝ → ℝ} : Red4 a b c d y ↔ Enacba univ (fun i _ => (![d, c, b, a] : Fin 4 → ℝ) i) (fun _ => 0) y := by
  rw [red4, show (![fun _ => d, fun _ => c, fun _ => b, fun _ => a] : Fin 4 → ℝ → ℝ) = fun i _ => (![d, c, b, a] : Fin 4 → ℝ) i by ext i t; fin_cases i <;> rfl]

example := p4_enacba.2.2 4 four_pos ![36, 36, 13, 4] (red4k.1 p4_enacba.1) (red4k.1 p4_enacba.2.1)

/-! ## Pogoste napake -/

/-- C₁e^(−t) + C₂e^(−t) + C₃e^(−t) je ena konstanta krat e^(−t) in ne izpolni y(0) = 0, y'(0) = 1.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#napaka-faktor
besedilo: »To je v resnici ena sama konstanta krat $e^{-t}$, zato treh začetnih pogojev ne more izpolniti.« -/
theorem napaka_faktor : (∀ A B C t : ℝ, A * exp (-t) + B * exp (-t) + C * exp (-t) = (A + B + C) * exp (-t)) ∧
    ¬∃ A B C : ℝ, (A * exp (-0) + B * exp (-0) + C * exp (-0) = 0 ∧ deriv (fun t => A * exp (-t) + B * exp (-t) + C * exp (-t)) 0 = 1) := by
  refine ⟨fun A B C t => by ring, ?_⟩
  rintro ⟨A, B, C, h1, h2⟩
  have d : HasDerivAt (fun t => A * exp (-t) + B * exp (-t) + C * exp (-t)) (A * -exp (-0) + B * -exp (-0) + C * -exp (-0)) 0 :=
    (((hexpn 0).const_mul A).add ((hexpn 0).const_mul B)).add ((hexpn 0).const_mul C)
  rw [d.deriv] at h2
  norm_num at h1 h2; linarith

/-- Nastavek Ae^(−t) da pri ničli −1 na levi 0, zato ne more rešiti enačbe z desno stranjo 10e^(−t).
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#napaka-nastavek
besedilo: »Pri $\mu = -1$ in ničli $-1$ nastavek $Ae^{-t}$ da na levi $0$ in protislovje $0 = 10$.« -/
theorem napaka_nastavek (A : ℝ) : Red3 univ 1 4 4 (fun _ => 0) (fun t => A * exp (-t)) ∧ ¬Red3 univ 1 4 4 (fun t => 10 * exp (-t)) (fun t => A * exp (-t)) := by
  have h : Red3 univ 1 4 4 (fun _ => 0) (fun t => A * exp (-t)) := (p3_korak3.2 _).2 ⟨A, 0, 0, fun t => by ring⟩
  refine ⟨h, fun h' => ?_⟩
  have := (h.2 0 (mem_univ 0)).symm.trans (h'.2 0 (mem_univ 0))
  norm_num at this

/-- Pozitivni koeficienti: pri prvem in drugem redu natanko oni dajo stabilnost.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#napaka-pozitivni
besedilo: »To drži pri prvem in drugem redu.« -/
theorem napaka_pozitivni : (∀ p : ℝ, (∀ z : ℂ, z + p = 0 → z.re < 0) ↔ 0 < p) ∧ ∀ p q : ℝ, (∀ z : ℂ, z ^ 2 + p * z + q = 0 → z.re < 0) ↔ 0 < p ∧ 0 < q := by
  refine ⟨fun p => ⟨fun h => ?_, fun hp z hz => ?_⟩, hurwitz2⟩
  · have := h (-(p : ℂ)) (by ring)
    simpa using this
  · rw [eq_neg_of_add_eq_zero_left hz]; simpa using hp

example := (napaka_pozitivni.2 1 1).2 ⟨one_pos, one_pos⟩

/-! ## Naloga 1 -/

/-- Korak 1: ničle 0 in ±i ter baza 1, cos t, sin t.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#n1-korak1
besedilo: »Iz $\lambda^3 + \lambda = \lambda(\lambda^2+1)$ dobimo ničle $0$ in $\pm i$. Baza je $1$, $\cos t$, $\sin t$.« -/
theorem n1_korak1 : (∀ z : ℂ, z ^ 3 + z = z * (z ^ 2 + 1) ∧ (z ^ 3 + z = 0 ↔ z = 0 ∨ z = Complex.I ∨ z = -Complex.I)) ∧
    ∀ y, Red3 univ 0 1 0 (fun _ => 0) y ↔ ∃ C₁ C₂ C₃ : ℝ, ∀ t, y t = C₁ * 1 + C₂ * cos t + C₃ * sin t := by
  constructor
  · intro z
    have e : z ^ 3 + z = z * (z ^ 2 + 1) := by ring
    have e2 : z ^ 2 + 1 = (z - Complex.I) * (z + Complex.I) := by linear_combination Complex.I_sq
    exact ⟨e, by rw [e, e2, mul_eq_zero, mul_eq_zero, sub_eq_zero, add_eq_zero_iff_eq_neg]⟩
  · intro y
    have := spl3 (a := 0) (b := 1) (c := 0) (f := fun _ => 0) (u := fun _ => 1) (u₁ := fun _ => 0) (u₂ := fun _ => 0) (v := cos) (v₁ := fun t => -sin t) (v₂ := fun t => -cos t)
      (w := sin) (w₁ := cos) (w₂ := fun t => -sin t) (p := fun _ => 0) (p₁ := fun _ => 0) (p₂ := fun _ => 0)
      (fun t => ⟨hasDerivAt_const t _, hasDerivAt_const t _, (hasDerivAt_const t _).congr_deriv (by ring)⟩)
      (fun t => ⟨hasDerivAt_cos t, (hasDerivAt_sin t).neg, (hasDerivAt_cos t).neg.congr_deriv (by ring)⟩)
      (fun t => ⟨hasDerivAt_sin t, hasDerivAt_cos t, (hasDerivAt_sin t).neg.congr_deriv (by ring)⟩)
      (fun t => ⟨hasDerivAt_const t _, hasDerivAt_const t _, (hasDerivAt_const t _).congr_deriv (by ring)⟩) (by simp [Matrix.det_fin_three]) y
    simpa using this

/-- Koraki 2–4: sistem variacije konstant ima rešitev C₁' = 1/cos t, C₂' = −1, C₃' = −tan t.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#n1-sistem
besedilo: »Oklepaj je $\frac{1}{\cos t}$, zato je $C_2' = -1$ in $C_3' = -\tan t$.« -/
theorem n1_sistem {t : ℝ} (h : cos t ≠ 0) (A B C : ℝ) : cos t + sin t ^ 2 / cos t = 1 / cos t ∧
    ((A + B * cos t + C * sin t = 0 ∧ -B * sin t + C * cos t = 0 ∧ -B * cos t - C * sin t = 1 / cos t) ↔ A = 1 / cos t ∧ B = -1 ∧ C = -tan t) := by
  have s := sin_sq_add_cos_sq t
  have e : cos t + sin t ^ 2 / cos t = 1 / cos t := by field_simp; linarith
  refine ⟨e, ?_⟩
  constructor
  · rintro ⟨h1, h2, h3⟩
    have hC : C = B * tan t := by rw [tan_eq_sin_div_cos]; field_simp; linarith
    have hB : B = -1 := by
      have : -B * (cos t + sin t ^ 2 / cos t) = 1 / cos t := by rw [← h3, hC, tan_eq_sin_div_cos]; field_simp; ring
      rw [e] at this
      field_simp at this; linarith
    exact ⟨by linarith, hB, by rw [hC, hB]; ring⟩
  · rintro ⟨rfl, rfl, rfl⟩
    refine ⟨?_, ?_, ?_⟩ <;> rw [tan_eq_sin_div_cos] <;> field_simp <;> nlinarith

example := n1_sistem (t := 0) (by simp) 1 (-1) 0

/-- Na (−π/2, π/2) je cos t > 0 in 1/cos t + tan t > 0.
pomozno -/
theorem n1_poz {t : ℝ} (ht : t ∈ Ioo (-(π / 2)) (π / 2)) : 0 < cos t ∧ 0 < 1 / cos t + tan t := by
  have hc := cos_pos_of_mem_Ioo ht
  refine ⟨hc, ?_⟩
  rw [tan_eq_sin_div_cos, ← add_div]
  refine div_pos ?_ hc
  nlinarith [sin_sq_add_cos_sq t, neg_one_le_sin t]

/-- Korak 5: primitivne funkcije C₁, C₂, C₃.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#n1-korak5
besedilo: »Dobimo $C_2 = -t$, $C_3 = \ln\cos t$ in $$C_1 = \ln\left(\frac{1}{\cos t} + \tan t\right).$$« -/
theorem n1_korak5 {t : ℝ} (ht : t ∈ Ioo (-(π / 2)) (π / 2)) : HasDerivAt (fun t => -t) (-1) t ∧ HasDerivAt (fun t => log (cos t)) (-tan t) t ∧
    HasDerivAt (fun t => log (1 / cos t + tan t)) (1 / cos t) t := by
  obtain ⟨hc, hp⟩ := n1_poz ht
  refine ⟨hasDerivAt_neg t, ((hasDerivAt_cos t).log hc.ne').congr_deriv (by rw [tan_eq_sin_div_cos]; ring), ?_⟩
  have h1 : HasDerivAt (fun t => 1 / cos t) (sin t / cos t ^ 2) t :=
    ((hasDerivAt_const t (1 : ℝ)).div (hasDerivAt_cos t) hc.ne').congr_deriv (by ring)
  refine ((h1.add (hasDerivAt_tan hc.ne')).log hp.ne').congr_deriv ?_
  simp only [Pi.add_apply]
  rw [div_eq_div_iff hp.ne' hc.ne', tan_eq_sin_div_cos]
  field_simp
  ring

example := n1_korak5 (t := 0) ⟨by linarith [pi_pos], by linarith [pi_pos]⟩

/-- Funkcija 1 + ln(1/cos t + tan t) − t cos t + sin t ln cos t reši y''' + y' = 1/cos t z začetnimi vrednostmi 1, 0, 0.
pomozno -/
theorem n1_ver : Red3 (Ioo (-(π / 2)) (π / 2)) 0 1 0 (fun t => 1 / cos t) (fun t => 1 + log (1 / cos t + tan t) - t * cos t + sin t * log (cos t)) ∧ (fun t => 1 + log (1 / cos t + tan t) - t * cos t + sin t * log (cos t)) 0 = 1 ∧ deriv (fun t => 1 + log (1 / cos t + tan t) - t * cos t + sin t * log (cos t)) 0 = 0 ∧ iteratedDeriv 2 (fun t => 1 + log (1 / cos t + tan t) - t * cos t + sin t * log (cos t)) 0 = 0 := by
  obtain ⟨v1, v2⟩ := ver3 (I := Ioo (-(π / 2)) (π / 2)) (a := 0) (b := 1) (c := 0) (f := fun t => 1 / cos t) (g := fun t => 1 + log (1 / cos t + tan t) - t * cos t + sin t * log (cos t))
    (g₁ := fun t => t * sin t + cos t * log (cos t)) (g₂ := fun t => t * cos t - sin t * log (cos t)) isOpen_Ioo fun t ht => by
      obtain ⟨-, d2, d1⟩ := n1_korak5 ht
      have hc := (n1_poz ht).1
      have s := sin_sq_add_cos_sq t
      refine ⟨(((d1.const_add 1).sub ((hasDerivAt_id' t).mul (hasDerivAt_cos t))).add ((hasDerivAt_sin t).mul d2)).congr_deriv ?_,
        (((hasDerivAt_id' t).mul (hasDerivAt_sin t)).add ((hasDerivAt_cos t).mul d2)).congr_deriv ?_,
        (((hasDerivAt_id' t).mul (hasDerivAt_cos t)).sub ((hasDerivAt_sin t).mul d2)).congr_deriv ?_⟩
      · rw [tan_eq_sin_div_cos]; field_simp; linear_combination -s
      · rw [tan_eq_sin_div_cos]; field_simp; ring
      · rw [tan_eq_sin_div_cos]; field_simp; linear_combination s
  have e := v2 0 ⟨by linarith [pi_pos], by linarith [pi_pos]⟩
  exact ⟨v1, by simp, e.1.trans (by simp), e.2.trans (by simp)⟩

/-- Koraki 6–8: zapisana funkcija reši začetni problem na (−π/2, π/2) in je tam njegova edina rešitev.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#n1-odgovor
besedilo: »$$\begin{aligned} y = {} & 1 + \ln\left(\frac{1}{\cos t} + \tan t\right) \\ & - t\cos t + \sin t\,\ln\cos t. \end{aligned}$$« -/
theorem n1_odgovor (g : ℝ → ℝ) (hg : g = fun t => 1 + log (1 / cos t + tan t) - t * cos t + sin t * log (cos t)) :
    (Red3 (Ioo (-(π / 2)) (π / 2)) 0 1 0 (fun t => 1 / cos t) g ∧ g 0 = 1 ∧ deriv g 0 = 0 ∧ iteratedDeriv 2 g 0 = 0) ∧
    ∀ y : ℝ → ℝ, Red3 (Ioo (-(π / 2)) (π / 2)) 0 1 0 (fun t => 1 / cos t) y → y 0 = 1 → deriv y 0 = 0 → iteratedDeriv 2 y 0 = 0 → ∀ t ∈ Ioo (-(π / 2)) (π / 2), y t = g t := by
  subst hg
  refine ⟨n1_ver, fun y hy h0 h1 h2 => ?_⟩
  obtain ⟨v1, e0, e1, e2⟩ := n1_ver
  refine enol (by norm_num) isOpen_Ioo isPreconnected_Ioo (fun i => by fin_cases i <;> exact continuousOn_const) (red3.1 hy) (red3.1 v1) (t₀ := 0)
    ⟨by linarith [pi_pos], by linarith [pi_pos]⟩ fun i => ?_
  fin_cases i
  · exact h0.trans e0.symm
  · show iteratedDeriv 1 y 0 = iteratedDeriv 1 _ 0
    rw [iteratedDeriv_one, iteratedDeriv_one, h1, e1]
  · exact h2.trans e2.symm

example := (n1_odgovor _ rfl).2 _ n1_ver.1 n1_ver.2.1 n1_ver.2.2.1 n1_ver.2.2.2 0 ⟨by linarith [pi_pos], by linarith [pi_pos]⟩

/-- Vrednost pri π/3.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#n1-vrednost
besedilo: »$$\begin{aligned} y = {} & 1 + \ln(2+\sqrt3) - \frac{\pi}{6} \\ & - \frac{\sqrt3}{2}\ln 2 \approx 1{,}193. \end{aligned}$$« -/
theorem n1_vrednost : 1 + log (1 / cos (π / 3) + tan (π / 3)) - π / 3 * cos (π / 3) + sin (π / 3) * log (cos (π / 3)) = 1 + log (2 + √3) - π / 6 - √3 / 2 * log 2 ∧
    |1 + log (2 + √3) - π / 6 - √3 / 2 * log 2 - 1.193| < 0.0005 := by
  constructor
  · rw [cos_pi_div_three, sin_pi_div_three, tan_pi_div_three, show (1 : ℝ) / (1 / 2) = 2 by norm_num, one_div, log_inv]; ring
  · have l : 1.7320508 < √3 := lt_sqrt_of_sq_lt (by norm_num)
    have u : √3 < 1.7320509 := (sqrt_lt' (by norm_num)).2 (by norm_num)
    have p1 := pi_gt_d6
    have p2 := pi_lt_d6
    have l1 := log_two_gt_d9
    have l2 := log_two_lt_d9
    have e : log (2 + √3) = 2 * log 2 + log (1 - (2 - √3) / 4) := by
      rw [show 2 * log 2 = log 4 by rw [show (4 : ℝ) = 2 ^ 2 by norm_num, log_pow]; norm_num, ← log_mul (by norm_num) (by linarith)]; congr 1; ring
    set x := (2 - √3) / 4 with hx
    have x1 : 0.066987275 < x := by rw [hx]; norm_num at *; linarith
    have x2 : x < 0.0669873 := by rw [hx]; norm_num at *; linarith
    have x0 : 0 < x := by linarith
    have hb := abs_log_sub_add_sum_range_le (x := x) (by rw [abs_of_pos x0]; linarith) 3
    simp only [Finset.sum_range_succ, Finset.sum_range_zero] at hb
    norm_num at hb
    rw [abs_of_pos x0] at hb
    have hs1 : (0.066987275 : ℝ) ^ 2 < x ^ 2 := by gcongr
    have hs2 : x ^ 2 < (0.0669873 : ℝ) ^ 2 := by gcongr
    have ht1 : (0.066987275 : ℝ) ^ 3 < x ^ 3 := by gcongr
    have ht2 : x ^ 3 < (0.0669873 : ℝ) ^ 3 := by gcongr
    have hq : x ^ 4 / (1 - x) ≤ 0.00003 := by
      rw [div_le_iff₀ (by linarith)]
      have : x ^ 4 < (0.0669873 : ℝ) ^ 4 := by gcongr
      norm_num at *; linarith
    have hb' := abs_le.1 (hb.trans hq)
    have m1 : √3 * log 2 < 1.7320509 * 0.6931471808 := by gcongr
    have m2 : 1.7320508 * 0.6931471803 < √3 * log 2 := by gcongr
    rw [e]
    norm_num at *
    exact meja (by linarith [hb'.1]) (by linarith [hb'.2])

/-! ## Naloga 2 -/

/-- Stabilnost zanke s štirimi členi: vse rešitve zamrejo natanko pri K < 4.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#n2-zamre
besedilo: »(c) Za $0 < K < 4$ je $\kappa < \sqrt2$, zato sta oba realna dela negativna.« -/
theorem n2_zamre {K : ℝ} (hK : 0 < K) : ((∀ z : ℂ, (z + 1) ^ 4 = -(K : ℂ) → z.re < 0) ↔ K < 4) ∧
    ((∀ y, Red4 4 6 4 (1 + K) y → Tendsto y atTop (𝓝 0)) ↔ K < 4) := by
  have h1 : (∀ z : ℂ, (z + 1) ^ 4 = -(K : ℂ) → z.re < 0) ↔ K < 4 := by
    have := clani_meja (n := 4) (by norm_num) hK
    rwa [clani_vrednosti.2.1] at this
  refine ⟨h1, ?_⟩
  simp only [red4k]
  refine (stabilnost four_pos ![1 + K, 4, 6, 4]).trans ?_
  rw [← h1]
  refine forall_congr' fun z => ?_
  have e : z ^ 4 + ∑ i : Fin 4, ((![1 + K, 4, 6, 4] : Fin 4 → ℝ) i : ℂ) * z ^ (i : ℕ) = (z + 1) ^ 4 - -(K : ℂ) := by simp [Fin.sum_univ_four]; ring
  rw [e, sub_eq_zero]

example := n2_zamre one_pos

/-- Koraka 1 in 2: ničle −1 + κ(±1 ± i)/√2, večji realni del je nič pri κ = √2, torej K = 4.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#n2-nicle
besedilo: »Realna dela sta $-1 + \frac{\kappa}{\sqrt2}$ in $-1 - \frac{\kappa}{\sqrt2}$. Večji je enak nič pri $\kappa = \sqrt2$, torej pri $K = 4$.« -/
theorem n2_nicle (κ : ℝ) : (∀ z : ℂ, (z + 1) ^ 4 = -((κ ^ 4 : ℝ) : ℂ) ↔ ∃ s r : ℝ, (s = 1 ∨ s = -1) ∧ (r = 1 ∨ r = -1) ∧ z = -1 + ((κ / √2 : ℝ) : ℂ) * (s + r * Complex.I)) ∧
    (∀ s r : ℝ, (-1 + ((κ / √2 : ℝ) : ℂ) * (s + r * Complex.I)).re = -1 + κ / √2 * s) ∧ (-1 + κ / √2 = 0 ↔ κ = √2) ∧ √2 ^ 4 = 4 := by
  have h2 : √2 ^ 2 = 2 := sq_sqrt two_pos.le
  have h0 : √2 ≠ 0 := by positivity
  refine ⟨fun z => ?_, fun s r => by simp, ?_, by rw [show √2 ^ 4 = (√2 ^ 2) ^ 2 by ring, h2]; norm_num⟩
  · set c := κ / √2 with hc
    have hk : κ ^ 4 = 4 * c ^ 4 := by rw [hc, div_pow, show √2 ^ 4 = (√2 ^ 2) ^ 2 by ring, h2]; ring
    have e : (z + 1) ^ 4 - -((κ ^ 4 : ℝ) : ℂ) = (z - (-1 + (c : ℂ) * (1 + Complex.I))) * ((z - (-1 + (c : ℂ) * (1 - Complex.I))) *
        ((z - (-1 + (c : ℂ) * (-1 + Complex.I))) * (z - (-1 + (c : ℂ) * (-1 - Complex.I))))) := by
      have hI : Complex.I ^ 4 = 1 := Complex.I_pow_four
      rw [hk]; push_cast
      linear_combination (2 * (z + 1) ^ 2 * (c : ℂ) ^ 2 + 2 * (c : ℂ) ^ 4) * Complex.I_sq - (c : ℂ) ^ 4 * hI
    rw [← sub_eq_zero, e, mul_eq_zero, mul_eq_zero, mul_eq_zero, sub_eq_zero, sub_eq_zero, sub_eq_zero, sub_eq_zero]
    constructor
    · rintro (h | h | h | h)
      · exact ⟨1, 1, Or.inl rfl, Or.inl rfl, by rw [h]; push_cast; ring⟩
      · exact ⟨1, -1, Or.inl rfl, Or.inr rfl, by rw [h]; push_cast; ring⟩
      · exact ⟨-1, 1, Or.inr rfl, Or.inl rfl, by rw [h]; push_cast; ring⟩
      · exact ⟨-1, -1, Or.inr rfl, Or.inr rfl, by rw [h]; push_cast; ring⟩
    · rintro ⟨s, r, rfl | rfl, rfl | rfl, h⟩
      · left; rw [h]; push_cast; ring
      · right; left; rw [h]; push_cast; ring
      · right; right; left; rw [h]; push_cast; ring
      · right; right; right; rw [h]; push_cast; ring
  · constructor
    · intro h; field_simp at h; linarith
    · rintro rfl; rw [div_self h0]; norm_num

/-- Korak 3: razcep pri K = 4 in ničle ±i, −2 ± i.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#n2-korak3
besedilo: »Preverimo: produkt $(\lambda^2+1)(\lambda^2+4\lambda+5)$ je $$\lambda^4 + 4\lambda^3 + 6\lambda^2 + 4\lambda + 5,$$ kar je res $(\lambda+1)^4 + 4$.« -/
theorem n2_korak3 (z : ℂ) : (z ^ 2 + 1) * (z ^ 2 + 4 * z + 5) = z ^ 4 + 4 * z ^ 3 + 6 * z ^ 2 + 4 * z + 5 ∧ z ^ 4 + 4 * z ^ 3 + 6 * z ^ 2 + 4 * z + 5 = (z + 1) ^ 4 + 4 ∧
    ((z + 1) ^ 4 + 4 = 0 ↔ (z = Complex.I ∨ z = -Complex.I) ∨ z = -2 + Complex.I ∨ z = -2 - Complex.I) := by
  refine ⟨by ring, by ring, ?_⟩
  have e : (z + 1) ^ 4 + 4 = (z - Complex.I) * (z + Complex.I) * ((z - (-2 + Complex.I)) * (z - (-2 - Complex.I))) := by
    linear_combination (z ^ 2 + 4 * z + 4 - Complex.I ^ 2 + z ^ 2 + 1) * Complex.I_sq
  rw [e, mul_eq_zero, mul_eq_zero, mul_eq_zero, sub_eq_zero, add_eq_zero_iff_eq_neg, sub_eq_zero, sub_eq_zero]

/-- Korak 4 (a): frekvenca okoli 159 Hz.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#n2-frekvenca
besedilo: »Frekvenca je $\frac{1000}{2\pi} \approx 159\,\mathrm{Hz}$.« -/
theorem n2_frekvenca : |1000 / (2 * π) - 159| < 0.5 := by
  have p1 := pi_gt_d4
  have p2 := pi_lt_d4
  refine meja ?_ ?_
  · rw [lt_div_iff₀ (by positivity)]; norm_num at *; linarith
  · rw [div_lt_iff₀ (by positivity)]; norm_num at *; linarith

/-- e^(−2t)(A cos t + B sin t) z odvodom iste oblike.
pomozno -/
theorem hec (A B t : ℝ) : HasDerivAt (fun t => exp (-2 * t) * (A * cos t + B * sin t)) (exp (-2 * t) * ((-2 * A + B) * cos t + (-A - 2 * B) * sin t)) t :=
  ((hexp (-2) t).mul (((hasDerivAt_cos t).const_mul A).add ((hasDerivAt_sin t).const_mul B))).congr_deriv (by simp only [Pi.add_apply]; ring)

/-- Korak 5 (b): splošna rešitev pri K = 4.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#n2-splosna
besedilo: »$$\begin{aligned} y = {} & C_1\cos t + C_2\sin t \\ & + C_3e^{-2t}\cos t \\ & + C_4e^{-2t}\sin t. \end{aligned}$$« -/
theorem n2_splosna (y : ℝ → ℝ) : Red4 4 6 4 5 y ↔
    ∃ C₁ C₂ C₃ C₄ : ℝ, ∀ t, y t = C₁ * cos t + C₂ * sin t + C₃ * (exp (-2 * t) * cos t) + C₄ * (exp (-2 * t) * sin t) := by
  have h := spl4 (a := 4) (b := 6) (c := 4) (d := 5) (g := ![![cos, fun t => -sin t, fun t => -cos t, sin], ![sin, cos, fun t => -sin t, fun t => -cos t],
      ![fun t => exp (-2 * t) * (1 * cos t + 0 * sin t), fun t => exp (-2 * t) * (-2 * cos t + -1 * sin t), fun t => exp (-2 * t) * (3 * cos t + 4 * sin t), fun t => exp (-2 * t) * (-2 * cos t + -11 * sin t)],
      ![fun t => exp (-2 * t) * (0 * cos t + 1 * sin t), fun t => exp (-2 * t) * (1 * cos t + -2 * sin t), fun t => exp (-2 * t) * (-4 * cos t + 3 * sin t), fun t => exp (-2 * t) * (11 * cos t + -2 * sin t)]])
    (fun j t => by
      fin_cases j
      · exact ⟨hasDerivAt_cos t, (hasDerivAt_sin t).neg, (hasDerivAt_cos t).neg.congr_deriv (by simp), (hasDerivAt_sin t).congr_deriv (by simp; ring)⟩
      · exact ⟨hasDerivAt_sin t, hasDerivAt_cos t, (hasDerivAt_sin t).neg, (hasDerivAt_cos t).neg.congr_deriv (by simp; ring)⟩
      · exact ⟨(hec _ _ t).congr_deriv (by simp), (hec _ _ t).congr_deriv (by simp; ring), (hec _ _ t).congr_deriv (by simp; ring), (hec _ _ t).congr_deriv (by simp; ring)⟩
      · exact ⟨(hec _ _ t).congr_deriv (by simp), (hec _ _ t).congr_deriv (by simp; ring), (hec _ _ t).congr_deriv (by simp; ring), (hec _ _ t).congr_deriv (by simp; ring)⟩)
    (by
      simp [Matrix.det_succ_row_zero, Fin.sum_univ_succ, Fin.succAbove]; norm_num) y
  rw [h]
  simp

/-- |e^(αt)cos βt|, |e^(αt)sin βt| ≤ e^(αt) → 0 pri α < 0.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#n2-ocena
besedilo: »Vsak je po absolutni vrednosti največ $e^{\alpha t}$, ta pa gre proti $0$. Zato gre proti $0$ tudi vsaka rešitev.« -/
theorem n2_ocena (α β : ℝ) : (∀ t, |exp (α * t) * cos (β * t)| ≤ exp (α * t) ∧ |exp (α * t) * sin (β * t)| ≤ exp (α * t)) ∧ (α < 0 → Tendsto (fun t => exp (α * t)) atTop (𝓝 0)) :=
  ⟨fun t => ⟨by rw [abs_mul, abs_of_pos (exp_pos _)]; exact mul_le_of_le_one_right (exp_pos _).le (abs_cos_le_one _),
    by rw [abs_mul, abs_of_pos (exp_pos _)]; exact mul_le_of_le_one_right (exp_pos _).le (abs_sin_le_one _)⟩, fun h => by simpa using (t_na_j 0 α).2 h⟩

example := (n2_ocena (-1) 1).2 (by norm_num)

/-! ## Naloga 3 (c) in dodatki -/

/-- y⁗ + y'' = 0 ima rešitvi t in sin t, nižji red s konstantnimi koeficienti ne zadošča.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#n3-c
besedilo: »(c) Rešitev $t$ zahteva dvojno ničlo $0$, rešitev $\sin t$ pa par $\pm i$. Polinom je $\lambda^2(\lambda^2+1) = \lambda^4 + \lambda^2$.« -/
theorem n3_c : (∀ x : ℝ, x ^ 2 * (x ^ 2 + 1) = x ^ 4 + x ^ 2) ∧ Red4 0 1 0 0 (fun t => t) ∧ Red4 0 1 0 0 sin ∧
    ∀ n, 0 < n → ∀ a : Fin n → ℝ, Enacba univ (fun i _ => a i) (fun _ => 0) (fun t => t) → Enacba univ (fun i _ => a i) (fun _ => 0) sin → 4 ≤ n :=
  ⟨fun x => by ring, (ver4 (g₁ := fun _ => 1) (g₂ := fun _ => 0) (g₃ := fun _ => 0) fun t => ⟨hasDerivAt_id' t, hasDerivAt_const t _, hasDerivAt_const t _,
      (hasDerivAt_const t _).congr_deriv (by ring)⟩).1,
    (ver4 (g₁ := cos) (g₂ := fun t => -sin t) (g₃ := fun t => -cos t) fun t => ⟨hasDerivAt_sin t, hasDerivAt_cos t, (hasDerivAt_sin t).neg, (hasDerivAt_cos t).neg.congr_deriv (by ring)⟩).1,
    fun n hn a h1 h2 => najnizji (μ := 0) (β := 1) hn a one_ne_zero (by simpa using h1) (Or.inr (by simpa using h2))⟩

example := n3_c.2.2.2 4 four_pos ![0, 0, 1, 0] (red4k.1 n3_c.2.1) (red4k.1 n3_c.2.2.1)

/-- Butterworthov polinom: razcep; ničle so e^(iπ), e^(±2πi/3), torej na enotski krožnici v levi polravnini v razmikih po 60°.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#butterworth
besedilo: »Butterworthov nizkoprepustni filter tretjega reda ima normiran polinom $\lambda^3 + 2\lambda^2 + 2\lambda + 1 = (\lambda+1)(\lambda^2+\lambda+1)$. Vse ničle ležijo v levi polravnini na krožnici s polmerom $1$ v razmikih po $60^\circ$« -/
theorem butterworth (z : ℂ) : z ^ 3 + 2 * z ^ 2 + 2 * z + 1 = (z + 1) * (z ^ 2 + z + 1) ∧ (z ^ 3 + 2 * z ^ 2 + 2 * z + 1 = 0 ↔ ∃ θ : ℝ, (θ = π - π / 3 ∨ θ = π ∨ θ = π + π / 3) ∧ z = Complex.exp (θ * Complex.I)) ∧
    (z ^ 3 + 2 * z ^ 2 + 2 * z + 1 = 0 → z.re < 0 ∧ ‖z‖ = 1) := by
  have h3 : ((√3 : ℝ) : ℂ) ^ 2 = 3 := by exact_mod_cast sq_sqrt (show (0 : ℝ) ≤ 3 by norm_num)
  have e1 : Complex.exp (((π - π / 3 : ℝ) : ℂ) * Complex.I) = -(1 / 2) + (√3 : ℝ) / 2 * Complex.I := by
    rw [Complex.exp_mul_I, ← Complex.ofReal_cos, ← Complex.ofReal_sin, cos_pi_sub, sin_pi_sub, cos_pi_div_three, sin_pi_div_three]; push_cast; ring
  have e2 : Complex.exp (((π + π / 3 : ℝ) : ℂ) * Complex.I) = -(1 / 2) - (√3 : ℝ) / 2 * Complex.I := by
    rw [Complex.exp_mul_I, ← Complex.ofReal_cos, ← Complex.ofReal_sin, add_comm π, cos_add_pi, sin_add_pi, cos_pi_div_three, sin_pi_div_three]; push_cast; ring
  have f : z ^ 3 + 2 * z ^ 2 + 2 * z + 1 = (z + 1) * (z ^ 2 + z + 1) := by ring
  have g : z ^ 2 + z + 1 = (z - (-(1 / 2) + (√3 : ℝ) / 2 * Complex.I)) * (z - (-(1 / 2) - (√3 : ℝ) / 2 * Complex.I)) := by
    linear_combination ((√3 : ℝ) : ℂ) ^ 2 / 4 * Complex.I_sq - h3 / 4
  have k : z ^ 3 + 2 * z ^ 2 + 2 * z + 1 = 0 ↔ z = -1 ∨ z = -(1 / 2) + (√3 : ℝ) / 2 * Complex.I ∨ z = -(1 / 2) - (√3 : ℝ) / 2 * Complex.I := by
    rw [f, g, mul_eq_zero, mul_eq_zero, add_eq_zero_iff_eq_neg, sub_eq_zero, sub_eq_zero]
  have k2 : z ^ 3 + 2 * z ^ 2 + 2 * z + 1 = 0 ↔ ∃ θ : ℝ, (θ = π - π / 3 ∨ θ = π ∨ θ = π + π / 3) ∧ z = Complex.exp (θ * Complex.I) := by
    rw [k]
    constructor
    · rintro (h | h | h)
      · exact ⟨π, Or.inr (Or.inl rfl), by rw [h, Complex.exp_pi_mul_I]⟩
      · exact ⟨_, Or.inl rfl, by rw [h, e1]⟩
      · exact ⟨_, Or.inr (Or.inr rfl), by rw [h, e2]⟩
    · rintro ⟨θ, rfl | rfl | rfl, h⟩
      · right; left; rw [h, e1]
      · left; rw [h, Complex.exp_pi_mul_I]
      · right; right; rw [h, e2]
  refine ⟨f, k2, fun h => ⟨?_, ?_⟩⟩
  · rcases k.1 h with rfl | rfl | rfl <;> simp
  · obtain ⟨θ, -, rfl⟩ := k2.1 h
    exact Complex.norm_exp_ofReal_mul_I θ

example := (butterworth (-1)).2.2 (by norm_num)

/-- Impulzni odziv treh členov RC je g = t²/2·e^(−t).
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#impulzni-odziv
besedilo: »Pri treh RC-členih je $g = \frac{t^2}{2}e^{-t}$.« -/
theorem impulzni_odziv (y : ℝ → ℝ) : (Red3 univ 3 3 1 (fun _ => 0) y ∧ y 0 = 0 ∧ deriv y 0 = 0 ∧ iteratedDeriv 2 y 0 = 1) ↔ y = fun t => t ^ 2 / 2 * exp (-t) :=
  zac3 (g := fun t => t ^ 2 / 2 * exp (-t)) (g₁ := fun t => (t - t ^ 2 / 2) * exp (-t)) (g₂ := fun t => (1 - 2 * t + t ^ 2 / 2) * exp (-t))
    (fun t => ⟨(((hasDerivAt_pow 2 t).div_const 2).mul (hexpn t)).congr_deriv (by push_cast; ring),
      (((hasDerivAt_id' t).sub ((hasDerivAt_pow 2 t).div_const 2)).mul (hexpn t)).congr_deriv (by simp only [Pi.sub_apply]; push_cast; ring),
      ((((hasDerivAt_id' t).const_mul 2).const_sub 1 |>.add ((hasDerivAt_pow 2 t).div_const 2)).mul (hexpn t)).congr_deriv (by simp only [Pi.add_apply]; push_cast; ring)⟩)
    (by norm_num) (by norm_num) (by norm_num) y

/-! ## Preveri se -/

/-- A = 3,5.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#kviz-a
besedilo: »$P(-1) = 0$, zato je potreben faktor $t$. $P'(\lambda) = 3\lambda^2 + 12\lambda + 11$, $P'(-1) = 2$ in $A = \frac{7}{2} = 3{,}5$.« -/
theorem kviz_a : (-1 : ℝ) ^ 3 + 6 * (-1) ^ 2 + 11 * (-1) + 6 = 0 ∧ (∀ x : ℝ, HasDerivAt (fun x => x ^ 3 + 6 * x ^ 2 + 11 * x + 6) (3 * x ^ 2 + 12 * x + 11) x) ∧
    3 * (-1 : ℝ) ^ 2 + 12 * (-1) + 11 = 2 ∧ (7 : ℝ) / 2 = 3.5 ∧ ∀ A : ℝ, Red3 univ 6 11 6 (fun t => 7 * exp (-t)) (fun t => A * t * exp (-t)) ↔ A = 3.5 := by
  have k : ∀ A : ℝ, Red3 univ 6 11 6 (fun t => 2 * A * exp (-t)) (fun t => A * t * exp (-t)) := fun A =>
    (ver3 (g₁ := fun t => A * (1 - t) * exp (-t)) (g₂ := fun t => A * (t - 2) * exp (-t)) isOpen_univ fun t _ => ⟨(tver A t).1, (tver A t).2.1, (tver A t).2.2.congr_deriv (by ring)⟩).1
  refine ⟨by norm_num, fun x => ((((hasDerivAt_pow 3 x).add ((hasDerivAt_pow 2 x).const_mul 6)).add ((hasDerivAt_id' x).const_mul 11)).add_const 6).congr_deriv (by push_cast; ring),
    by norm_num, by norm_num, fun A => ⟨fun h => ?_, ?_⟩⟩
  · have := ((k A).2 0 (mem_univ 0)).symm.trans (h.2 0 (mem_univ 0))
    norm_num at this ⊢; linarith
  · rintro rfl
    have := k 3.5
    norm_num at this ⊢; exact this

/-- Dvojni par ±2i.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#kviz-dvojni
besedilo: »Enačba četrtega reda potrebuje štiri konstante: $y = (C_1 + C_3t)\cos 2t + (C_2 + C_4t)\sin 2t$.« -/
theorem kviz_dvojni : (∀ x : ℝ, (x ^ 2 + 4) ^ 2 = x ^ 4 + 8 * x ^ 2 + 16) ∧
    ∀ y, Red4 0 8 0 16 y ↔ ∃ C₁ C₂ C₃ C₄ : ℝ, ∀ t, y t = (C₁ + C₃ * t) * cos (2 * t) + (C₂ + C₄ * t) * sin (2 * t) := by
  refine ⟨fun x => by ring, fun y => ?_⟩
  have hd : ∀ A B C E t : ℝ, HasDerivAt (fun t => (A + B * t) * cos (2 * t) + (C + E * t) * sin (2 * t)) ((B + 2 * C + 2 * E * t) * cos (2 * t) + (E - 2 * A + -2 * B * t) * sin (2 * t)) t :=
    fun A B C E t => (((((hasDerivAt_id' t).const_mul B).const_add A).mul (hcos 2 t)).add ((((hasDerivAt_id' t).const_mul E).const_add C).mul (hsin 2 t))).congr_deriv (by ring)
  let G : ℝ → ℝ → ℝ → ℝ → ℝ → ℝ := fun A B C E t => (A + B * t) * cos (2 * t) + (C + E * t) * sin (2 * t)
  have h := spl4 (a := 0) (b := 8) (c := 0) (d := 16) (g := ![![G 1 0 0 0, G 0 0 (-2) 0, G (-4) 0 0 0, G 0 0 8 0], ![G 0 0 1 0, G 2 0 0 0, G 0 0 (-4) 0, G (-8) 0 0 0],
      ![G 0 1 0 0, G 1 0 0 (-2), G 0 (-4) (-4) 0, G (-12) 0 0 8], ![G 0 0 0 1, G 0 2 1 0, G 4 0 0 (-4), G 0 (-8) (-12) 0]])
    (fun j t => by
      fin_cases j <;> exact ⟨(hd _ _ _ _ t).congr_deriv (by show _ = G _ _ _ _ t; simp only [G]; ring), (hd _ _ _ _ t).congr_deriv (by show _ = G _ _ _ _ t; simp only [G]; ring), (hd _ _ _ _ t).congr_deriv (by show _ = G _ _ _ _ t; simp only [G]; ring), (hd _ _ _ _ t).congr_deriv (by
        show _ = -(0 * G _ _ _ _ t) - 8 * G _ _ _ _ t - 0 * G _ _ _ _ t - 16 * G _ _ _ _ t; simp only [G]; ring)⟩)
    (by
      simp [G, Matrix.det_succ_row_zero, Fin.sum_univ_succ, Fin.succAbove]; norm_num) y
  rw [h]
  refine exists_congr fun A => exists_congr fun B => exists_congr fun C => exists_congr fun E => forall_congr' fun t => ?_
  rw [show A * _ + B * _ + C * _ + E * _ = (A + C * t) * cos (2 * t) + (B + E * t) * sin (2 * t) by simp [G]; ring]

/-- A je te^(−t) z vrhom pri 1, B je t²/2·e^(−t), ki ima za t ≥ 0 vrh pri 2; A reši (D+1)²y = 0, B reši (D+1)³y = 0, nobene homogene enačbe
drugega reda z zveznimi koeficienti pa ne reši na vsej osi.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#kviz-krivulji
besedilo: »A je $te^{-t}$ z vrhom pri $t = 1$, B je $\frac{t^2}{2}e^{-t}$ z vrhom pri $t = 2$. Če bi B rešila enačbo drugega reda, bi bila zaradi $y(0) = y'(0) = 0$ ves čas nič.« -/
theorem kviz_krivulji : (∀ t : ℝ, t * exp (-t) ≤ 1 * exp (-1)) ∧ (∀ t : ℝ, 0 ≤ t → t ^ 2 / 2 * exp (-t) ≤ 2 ^ 2 / 2 * exp (-2)) ∧
    Red3 univ 3 3 1 (fun _ => 0) (fun t => t ^ 2 / 2 * exp (-t)) ∧ Enacba univ (fun i _ => (![1, 2] : Fin 2 → ℝ) i) (fun _ => 0) (fun t => t * exp (-t)) ∧
    ∀ a : Fin 2 → ℝ → ℝ, (∀ i, Continuous (a i)) → ¬Enacba univ a (fun _ => 0) (fun t => t ^ 2 / 2 * exp (-t)) := by
  have h1 : ∀ t : ℝ, t * exp (-t) ≤ 1 * exp (-1) := fun t => by
    have := add_one_le_exp (t - 1)
    have e : exp (-1) = exp (t - 1) * exp (-t) := by rw [← exp_add]; congr 1; ring
    rw [e, one_mul]; gcongr; linarith
  refine ⟨h1, fun t ht => ?_, ((impulzni_odziv _).2 rfl).1, ?_, fun a ha h => ?_⟩
  · have k := h1 (t / 2)
    have k0 : 0 ≤ t / 2 * exp (-(t / 2)) := by positivity
    have e1 : t ^ 2 / 2 * exp (-t) = 2 * (t / 2 * exp (-(t / 2))) ^ 2 := by rw [mul_pow, ← exp_nat_mul, show ((2 : ℕ) : ℝ) * -(t / 2) = -t by push_cast; ring]; ring
    have e2 : (2 : ℝ) ^ 2 / 2 * exp (-2) = 2 * (1 * exp (-1)) ^ 2 := by rw [mul_pow, ← exp_nat_mul, show ((2 : ℕ) : ℝ) * -1 = -2 by norm_num]; ring
    rw [e1, e2]; gcongr
  · have hs : Sis univ (fun i _ => (![1, 2] : Fin 2 → ℝ) i) (fun _ => 0) (fun t => ![1 * t * exp (-t), 1 * (1 - t) * exp (-t)]) := fun t _ => by
      rw [hasDerivAt_pi]; intro i; fin_cases i
      · exact (tver 1 t).1
      · refine (tver 1 t).2.1.congr_deriv ?_
        simp [Fin.sum_univ_two]; ring
    simpa using (of_sis two_pos isOpen_univ hs).2
  · have v := (impulzni_odziv _).2 rfl
    have := samo_nic two_pos isOpen_univ isPreconnected_univ (fun i => (ha i).continuousOn) (mem_univ 0) h (fun i => by
      fin_cases i
      · simp
      · simpa using v.2.2.1) 1 (mem_univ 1)
    norm_num at this

example := kviz_krivulji.2.1 0 le_rfl
example := kviz_krivulji.2.2.2.2 (fun _ _ => 1) (fun _ => continuous_const)

/-- K = 5 je pod mejo 8: vsak odmik zamre; pri K = 10 in 20 ne.
trditev: UNI-ULFE-MAT3/linearne-diferencialne-enacbe-visjega-reda#kviz-ukrep
besedilo: »Zanka s tremi enakimi členi je stabilna natanko za $K < 8$. Pri $K = 5$ vse ničle ležijo v levi polravnini in odmik zamre.« -/
theorem kviz_ukrep : (∀ y, Red3 univ 3 3 (1 + 5) (fun _ => 0) y → Tendsto y atTop (𝓝 0)) ∧ (∀ z : ℂ, z ^ 3 + 3 * z ^ 2 + 3 * z + 6 = 0 → z.re < 0) ∧
    ¬(∀ y, Red3 univ 3 3 (1 + 10) (fun _ => 0) y → Tendsto y atTop (𝓝 0)) ∧ ¬(∀ y, Red3 univ 3 3 (1 + 20) (fun _ => 0) y → Tendsto y atTop (𝓝 0)) := by
  refine ⟨(stab3 _ _ _).2 (by norm_num), ?_, by rw [stab3]; norm_num, by rw [stab3]; norm_num⟩
  have := (hurwitz 3 3 6).2 (by norm_num)
  exact_mod_cast this

example := kviz_ukrep.1 (fun _ => 0) (red3.2 (enacba_nic _ _))

end Evklid.Lekcije.UNI_ULFE_MAT3.LinearneDiferencialneEnacbeVisjegaReda
