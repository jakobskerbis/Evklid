/-
vir: content/lessons/UNI-ULFKKT-STATVAR/statisticno-sklepanje.md
sha256: f6b47397d3d45bccef5e1bf93ecbcc16c9abd6e233b326c4cb3c7f0ae0996b97
Model: `Zvezna P X f` je zvezna slučajna spremenljivka z gostoto f; X̄ ~ N(μ, σ/√n) je `Zvezna P M (fnor μ (σ/√n))` (kratko
`Povp P M μ σ n`), Φ je `Fi`. `Vzorec P X μ v` so neodvisne X_i z E = μ, D = v. Meritve so vektorji, `pov` je povprečje, `SK` vsota
kvadratov odmikov, s² = SK/(n − 1). Kvantil z je število s Φ(z) = 1 − α/2; vrednost z₀,₉₇₅ = 1,960 je dokazana z mejo, kvantili
Studentove porazdelitve so dani podatki. Enote so izpuščene, odstotki so deleži. Približki imajo mejo polovice zadnjega mesta
(ali manjšo), razen kjer izrek pove drugače; pri korakih z zaokroženimi vmesnimi vrednostmi sta dokazana korak in natančni rezultat.
Ni v Leanu: zgodovina, risbe, analogije, razlage pomena in navodila; da je povprečje normalnih meritev normalno (dokazano v
`UNI_ULFKKT_MAT.VerjetnostInStatistika`, `naloga1_normalnost`; tu je predpostavka `Povp`), centralni limitni izrek; da je 99 % interval
širši od 95 % (primerjava kvantilov t); Gossetov izrek in Studentova porazdelitev (tabela kvantilov, simetrija, limita n → ∞, interval kot izjava o verjetnosti
pri neznanem σ); približni interval za delež; definicije domnev, napak, p-vrednosti in moči; p-vrednost pri t-testu (p < 0,01);
trditev, da manjši α poveča β; parni test je boljši od primerjave neodvisnih vzorcev.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFKKT_STATVAR.StatisticnoSklepanje

open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped Nat NNReal

/-- Vzorec: neodvisne X₁, …, X_n z E(X_i) = μ in D(X_i) = v (= σ²). -/
structure Vzorec {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) {n : ℕ} (X : Fin n → Ω → ℝ) (μ v : ℝ) : Prop where
  neodvisne : iIndepFun X P
  kvadrat : ∀ i, MemLp (X i) 2 P
  pricakovana : ∀ i, ∫ ω, X i ω ∂P = μ
  disperzija : ∀ i, Var[X i; P] = v

/-- Povprečje n števil. -/
noncomputable def pov {n : ℕ} (x : Fin n → ℝ) : ℝ := (∑ i, x i) / n

/-- Vsota kvadratov odmikov od povprečja. -/
noncomputable def SK {n : ℕ} (x : Fin n → ℝ) : ℝ := ∑ i, (x i - pov x) ^ 2

/-- Pomožno: vsota je n-krat povprečje.
pomozno -/
theorem vsota_pov {n : ℕ} (hn : 0 < n) (x : Fin n → ℝ) : ∑ i, x i = n * pov x := by
  have : (n : ℝ) ≠ 0 := by positivity
  rw [pov]; field_simp

/-- Pomožno: razcep vsote kvadratov odmikov od c.
pomozno -/
theorem razcep {n : ℕ} (hn : 0 < n) (x : Fin n → ℝ) (c : ℝ) :
    SK x = ∑ i, (x i - c) ^ 2 - n * (pov x - c) ^ 2 := by
  have h := vsota_pov hn x
  have h1 : ∀ d : ℝ, ∑ i, (x i - d) ^ 2 = ∑ i, x i ^ 2 - 2 * d * ∑ i, x i + n * d ^ 2 := by
    intro d
    simp_rw [sub_sq]
    rw [Finset.sum_add_distrib, Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
      nsmul_eq_mul, Finset.mul_sum]
    congr 2
    exact Finset.sum_congr rfl fun i _ => by ring
  rw [SK, h1, h1, h]; ring

/-- Pomožno: E(X̄) = μ (brez neodvisnosti).
pomozno -/
theorem E_pov {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) {n : ℕ} (hn : 0 < n) (X : Fin n → Ω → ℝ) (μ : ℝ)
    (hi : ∀ i, Integrable (X i) P) (hE : ∀ i, ∫ ω, X i ω ∂P = μ) : ∫ ω, pov (fun i => X i ω) ∂P = μ := by
  have : (n : ℝ) ≠ 0 := by positivity
  simp_rw [pov]
  rw [integral_div, integral_finsetSum _ fun i _ => hi i, Finset.sum_congr rfl fun i _ => hE i]
  simp [this]

/-- Pomožno: D(X̄) = σ²/n.
pomozno -/
theorem Vzorec.D_pov {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {n : ℕ} (hn : 0 < n)
    {X : Fin n → Ω → ℝ} {μ v : ℝ} (h : Vzorec P X μ v) : Var[fun ω => pov (fun i => X i ω); P] = v / n := by
  have : (n : ℝ) ≠ 0 := by positivity
  have e : (fun ω => pov (fun i => X i ω)) = fun ω => (1 / (n : ℝ)) * (∑ i, X i) ω := by
    ext ω; rw [pov, Finset.sum_apply]; ring
  rw [e, variance_const_mul, IndepFun.variance_sum (fun i _ => h.kvadrat i) fun i _ j _ hij => h.neodvisne.indepFun hij,
    Finset.sum_congr rfl fun i _ => h.disperzija i]
  simp; field_simp

/-- Pomožno: E((T − E T)²) = D(T).
pomozno -/
theorem E_odmik {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {T : Ω → ℝ} (hT : MemLp T 2 P) {m : ℝ}
    (hm : ∫ ω, T ω ∂P = m) : ∫ ω, (T ω - m) ^ 2 ∂P = Var[T; P] := by
  rw [variance_eq_integral hT.aemeasurable, hm]

/-- Pomožno: X̄ ima končen drugi moment.
pomozno -/
theorem pov_L2 {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {n : ℕ} {X : Fin n → Ω → ℝ}
    (h : ∀ i, MemLp (X i) 2 P) : MemLp (fun ω => pov (fun i => X i ω)) 2 P := by
  have h1 := (memLp_finsetSum Finset.univ fun i _ => h i).const_mul ((n : ℝ)⁻¹)
  refine h1.ae_eq (Filter.Eventually.of_forall fun ω => ?_)
  simp only [pov]; ring

/-- Pomožno: pričakovane vrednosti v dokazu izreka o s².
pomozno -/
theorem Vzorec.E_SK {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {n : ℕ} (hn : 0 < n)
    {X : Fin n → Ω → ℝ} {μ v : ℝ} (h : Vzorec P X μ v) : ∫ ω, ∑ i, (X i ω - μ) ^ 2 ∂P = n * v ∧
    ∫ ω, n * (pov (fun i => X i ω) - μ) ^ 2 ∂P = v ∧ ∫ ω, SK (fun i => X i ω) ∂P = (n - 1) * v := by
  have h0 : (n : ℝ) ≠ 0 := by positivity
  have i1 : ∀ i, Integrable (fun ω => (X i ω - μ) ^ 2) P := fun i => ((h.kvadrat i).sub (memLp_const μ)).integrable_sq
  have i2 : Integrable (fun ω => n * (pov (fun i => X i ω) - μ) ^ 2) P :=
    (((pov_L2 h.kvadrat).sub (memLp_const μ)).integrable_sq).const_mul _
  have h1 : ∫ ω, ∑ i, (X i ω - μ) ^ 2 ∂P = n * v := by
    rw [integral_finsetSum _ fun i _ => i1 i,
      Finset.sum_congr rfl fun i _ => (E_odmik (h.kvadrat i) (h.pricakovana i)).trans (h.disperzija i)]
    simp
  have h2 : ∫ ω, n * (pov (fun i => X i ω) - μ) ^ 2 ∂P = v := by
    rw [integral_const_mul, E_odmik (pov_L2 h.kvadrat) (E_pov P hn X μ (fun i => (h.kvadrat i).integrable one_le_two)
      h.pricakovana), h.D_pov hn]
    field_simp
  refine ⟨h1, h2, ?_⟩
  simp_rw [fun ω => razcep hn (fun i => X i ω) μ]
  rw [integral_sub (integrable_finsetSum _ fun i _ => i1 i) i2, h1, h2]; ring

/-- Mera n neodvisnih standardnih normalnih spremenljivk, za zglede izpolnljivosti. -/
noncomputable def mP (n : ℕ) : Measure (Fin n → ℝ) := Measure.pi fun _ => gaussianReal 0 1
instance (n : ℕ) : IsProbabilityMeasure (mP n) := by unfold mP; infer_instance

/-- Pomožno: priča za vzorec.
pomozno -/
theorem vP (n : ℕ) : Vzorec (mP n) (fun i ω => ω i) 0 1 := by
  have hp : ∀ i : Fin n, MeasurePreserving (fun ω : Fin n → ℝ => ω i) (mP n) (gaussianReal 0 1) :=
    fun i => measurePreserving_eval (fun _ => gaussianReal 0 1) i
  refine ⟨iIndepFun_pi (X := fun _ x => x) fun _ => aemeasurable_id, fun i => ?_, fun i => ?_, fun i => ?_⟩
  · exact (memLp_id_gaussianReal' 2 (by norm_num)).comp_measurePreserving (hp i)
  · have := integral_map (hp i).measurable.aemeasurable (f := fun x : ℝ => x) (by rw [(hp i).map_eq]; fun_prop)
    rw [(hp i).map_eq, integral_id_gaussianReal] at this
    exact this.symm
  · have := (hp i).variance_fun_comp (f := fun x : ℝ => x) aemeasurable_id
    rw [variance_fun_id_gaussianReal] at this
    exact this

/-- Pomožno: posamezna vrednost ima verjetnost 0 (za zgled izpolnljivosti).
pomozno -/
theorem mP_tocka (n : ℕ) (i : Fin n) (x : ℝ) : (mP n).real {ω | ω i = x} = 0 := by
  have hp : MeasurePreserving (fun ω : Fin n → ℝ => ω i) (mP n) (gaussianReal 0 1) :=
    measurePreserving_eval (fun _ => gaussianReal 0 1) i
  have := nullSingletonClass_gaussianReal (μ := 0) (v := 1) one_ne_zero
  have h := hp.measure_preimage (measurableSet_singleton x).nullMeasurableSet
  rw [measure_singleton] at h
  exact (measureReal_eq_zero_iff).mpr h

/-- Gostota normalne porazdelitve N(μ, σ). -/
noncomputable def fnor (μ σ x : ℝ) : ℝ := 1 / (σ * √(2 * Real.pi)) * Real.exp (-(x - μ) ^ 2 / (2 * σ ^ 2))

/-- Porazdelitvena funkcija Φ standardne normalne porazdelitve. -/
noncomputable def Fi (z : ℝ) : ℝ := ∫ u in Iic z, fnor 0 1 u

/-- Varianca σ² kot nenegativno število. -/
def va (σ : ℝ) : NNReal := ⟨σ ^ 2, sq_nonneg σ⟩

/-- Pomožno: gostota se ujema z Mathlibovo.
pomozno -/
theorem fnor_gauss (μ σ : ℝ) (hσ : 0 < σ) : fnor μ σ = gaussianPDFReal μ (va σ) := by
  ext x
  have h : √(2 * Real.pi * σ ^ 2) = σ * √(2 * Real.pi) := by
    rw [Real.sqrt_mul (by positivity), Real.sqrt_sq hσ.le, mul_comm]
  have e : ((va σ : NNReal) : ℝ) = σ ^ 2 := rfl
  rw [fnor, gaussianPDFReal, e, h, one_div]

/-- Pomožno: varianca ni nič.
pomozno -/
theorem va_ne (σ : ℝ) (hσ : 0 < σ) : va σ ≠ 0 := by
  intro h
  have : σ ^ 2 = 0 := congrArg NNReal.toReal h
  exact (pow_pos hσ 2).ne' this

/-- Pomožno: Mathlibova mera je integral gostote.
pomozno -/
theorem gauss_real (μ σ : ℝ) (hσ : 0 < σ) (s : Set ℝ) :
    (gaussianReal μ (va σ)).real s = ∫ x in s, fnor μ σ x := by
  rw [Measure.real, gaussianReal_apply_eq_integral μ (va_ne σ hσ), ENNReal.toReal_ofReal, fnor_gauss μ σ hσ]
  exact setIntegral_nonneg_of_ae (Filter.Eventually.of_forall (gaussianPDFReal_nonneg _ _))

/-- Pomožno: gostota je integrabilna.
pomozno -/
theorem fnor_int (μ σ : ℝ) (hσ : 0 < σ) : Integrable (fnor μ σ) := by
  rw [fnor_gauss μ σ hσ]; exact integrable_gaussianPDFReal _ _

/-- Pomožno: integral gostote je 1.
pomozno -/
theorem fnor_vsota (μ σ : ℝ) (hσ : 0 < σ) : ∫ x, fnor μ σ x = 1 := by
  rw [fnor_gauss μ σ hσ]; exact integral_gaussianPDFReal_eq_one μ (va_ne σ hσ)

/-- Pomožno: uvedba nove spremenljivke u = (x − μ)/σ.
pomozno -/
theorem uvedba (μ σ : ℝ) (hσ : 0 < σ) (x : ℝ) : ∫ t in Iic x, fnor μ σ t = Fi ((x - μ) / σ) := by
  rw [Fi, ← gauss_real μ σ hσ, ← gauss_real 0 1 one_pos]
  have h1 : (gaussianReal 0 (va 1)).map (fun u => σ * u + μ) = gaussianReal μ (va σ) := by
    have e : (fun u : ℝ => σ * u + μ) = (fun u => u + μ) ∘ (fun u => σ * u) := rfl
    rw [e, ← Measure.map_map (by fun_prop) (by fun_prop), gaussianReal_map_const_mul, gaussianReal_map_add_const]
    congr 1
    · ring
    · ext; change σ ^ 2 * 1 ^ 2 = σ ^ 2; ring
  rw [← h1, map_measureReal_apply (by fun_prop) measurableSet_Iic]
  congr 1
  ext u
  simp only [mem_preimage, mem_Iic]
  rw [le_div_iff₀ hσ]
  constructor <;> intro h <;> linarith

/-- Pomožno: Φ(−z) = 1 − Φ(z).
pomozno -/
theorem Fi_sim (z : ℝ) : Fi (-z) = 1 - Fi z := by
  rw [Fi, Fi, ← gauss_real 0 1 one_pos, ← gauss_real 0 1 one_pos]
  have := nullSingletonClass_gaussianReal (μ := 0) (va_ne 1 one_pos)
  have h1 : (gaussianReal 0 (va 1)).real (Iic (-z)) = (gaussianReal 0 (va 1)).real (Ici z) := by
    conv_lhs => rw [← neg_zero, ← gaussianReal_map_neg]
    rw [map_measureReal_apply (by fun_prop) measurableSet_Iic]
    congr 1; ext u; simp
  rw [h1, ← probReal_compl_eq_one_sub measurableSet_Iic, compl_Iic]
  exact measureReal_congr Ioi_ae_eq_Ici.symm

/-- Pomožno: delne vsote vrste izmenično omejujejo e^(−y).
pomozno -/
theorem taylor (n : ℕ) : ∀ y : ℝ, 0 ≤ y →
    0 ≤ (-1) ^ n * (Real.exp (-y) - ∑ k ∈ Finset.range n, (-y) ^ k / (k ! : ℝ)) := by
  induction n with
  | zero => intro y _; simpa using (Real.exp_pos (-y)).le
  | succ n ih =>
    have hd : ∀ y : ℝ, HasDerivAt
        (fun y : ℝ => (-1) ^ (n + 1) * (Real.exp (-y) - ∑ k ∈ Finset.range (n + 1), (-y) ^ k / (k ! : ℝ)))
        ((-1) ^ n * (Real.exp (-y) - ∑ k ∈ Finset.range n, (-y) ^ k / (k ! : ℝ))) y := by
      intro y
      have h2 : HasDerivAt (fun y : ℝ => ∑ k ∈ Finset.range (n + 1), (-y) ^ k / (k ! : ℝ))
          (-∑ k ∈ Finset.range n, (-y) ^ k / (k ! : ℝ)) y := by
        simp_rw [Finset.sum_range_succ']
        rw [← Finset.sum_neg_distrib]
        simp only [pow_zero]
        refine HasDerivAt.add_const _ (HasDerivAt.fun_sum fun k _ => ?_)
        have h3 := ((hasDerivAt_neg y).fun_pow (k + 1)).div_const ((k + 1)! : ℝ)
        convert h3 using 1
        rw [Nat.factorial_succ]; push_cast
        have : (k ! : ℝ) ≠ 0 := by positivity
        field_simp
      have h4 := ((((hasDerivAt_neg y).exp).sub h2).const_mul ((-1 : ℝ) ^ (n + 1)))
      convert h4 using 1
      ring
    intro y hy
    have hm : MonotoneOn (fun y : ℝ => (-1) ^ (n + 1) *
        (Real.exp (-y) - ∑ k ∈ Finset.range (n + 1), (-y) ^ k / (k ! : ℝ))) (Ici 0) := by
      refine monotoneOn_of_deriv_nonneg (convex_Ici 0) (fun x _ => (hd x).continuousAt.continuousWithinAt)
        (fun x _ => (hd x).differentiableAt.differentiableWithinAt) fun x hx => ?_
      rw [(hd x).deriv]
      rw [interior_Ici] at hx
      exact ih x hx.le
    have h0 := hm self_mem_Ici hy hy
    simpa [Finset.sum_range_succ'] using h0

/-- Pomožno: spodnja in zgornja meja za e^(−y).
pomozno -/
theorem exp_meje (m : ℕ) (y : ℝ) (hy : 0 ≤ y) :
    ∑ k ∈ Finset.range (2 * m), (-y) ^ k / (k ! : ℝ) ≤ Real.exp (-y) ∧
    Real.exp (-y) ≤ ∑ k ∈ Finset.range (2 * m + 1), (-y) ^ k / (k ! : ℝ) := by
  have h1 := taylor (2 * m) y hy
  have h2 := taylor (2 * m + 1) y hy
  rw [pow_succ, pow_mul] at h2
  rw [pow_mul] at h1
  norm_num at h1 h2
  exact ⟨h1, h2⟩

/-- Delna vsota vrste za ∫ e^(−u²/2) od 0 do z. -/
noncomputable def Av (n : ℕ) (z : ℝ) : ℝ := ∑ k ∈ Finset.range n, (-1) ^ k * z ^ (2 * k + 1) / (2 ^ k * (k ! : ℝ) * (2 * k + 1))

/-- Pomožno: integral delne vsote.
pomozno -/
theorem Av_int (n : ℕ) (z : ℝ) :
    ∫ u in (0 : ℝ)..z, ∑ k ∈ Finset.range n, (-(u ^ 2 / 2)) ^ k / (k ! : ℝ) = Av n z := by
  rw [intervalIntegral.integral_finsetSum fun k _ => Continuous.intervalIntegrable (by fun_prop) _ _, Av]
  refine Finset.sum_congr rfl fun k _ => ?_
  have e : ∀ u : ℝ, (-(u ^ 2 / 2)) ^ k / (k ! : ℝ) = ((-1) ^ k / (2 ^ k * (k ! : ℝ))) * u ^ (2 * k) := by
    intro u; rw [neg_pow, div_pow, ← pow_mul]; ring
  simp_rw [e]
  rw [intervalIntegral.integral_const_mul, integral_pow]
  push_cast
  field_simp
  simp

/-- Pomožno: Φ z določenim integralom.
pomozno -/
theorem Fi_int (z : ℝ) : Fi z = 1 / 2 + (√(2 * Real.pi))⁻¹ * ∫ u in (0 : ℝ)..z, Real.exp (-(u ^ 2 / 2)) := by
  have h0 : Fi 0 = 1 / 2 := by have := Fi_sim 0; rw [neg_zero] at this; linarith
  have h1 : Fi z - Fi 0 = ∫ u in (0 : ℝ)..z, fnor 0 1 u :=
    intervalIntegral.integral_Iic_sub_Iic (fnor_int 0 1 one_pos).integrableOn (fnor_int 0 1 one_pos).integrableOn
  have h2 : ∀ u, fnor 0 1 u = (√(2 * Real.pi))⁻¹ * Real.exp (-(u ^ 2 / 2)) := by
    intro u; rw [fnor]; congr 1
    · rw [one_mul, one_div]
    · congr 1; ring
  simp_rw [h2, intervalIntegral.integral_const_mul] at h1
  linarith

/-- Pomožno: meje za Φ(z) iz delnih vsot.
pomozno -/
theorem Fi_meje (m : ℕ) (z lo hi : ℝ) (hz : 0 ≤ z) (hlo : 1 / 2 ≤ lo) (h1 : (lo - 1 / 2) * 2.50662828 < Av (2 * m) z)
    (h2 : Av (2 * m + 1) z < (hi - 1 / 2) * 2.50662827) : lo < Fi z ∧ Fi z < hi := by
  have p1 := Real.pi_gt_d20
  have p2 := Real.pi_lt_d20
  have s1 : 2.50662827 < √(2 * Real.pi) := Real.lt_sqrt_of_sq_lt (by norm_num; linarith)
  have s2 : √(2 * Real.pi) < 2.50662828 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num; linarith
  have c : ∀ n, IntervalIntegrable (fun u : ℝ => ∑ k ∈ Finset.range n, (-(u ^ 2 / 2)) ^ k / (k ! : ℝ)) volume 0 z :=
    fun n => Continuous.intervalIntegrable (by fun_prop) _ _
  have ce : IntervalIntegrable (fun u : ℝ => Real.exp (-(u ^ 2 / 2))) volume 0 z :=
    Continuous.intervalIntegrable (by fun_prop) _ _
  have i1 := intervalIntegral.integral_mono_on hz (c (2 * m)) ce fun u _ => (exp_meje m (u ^ 2 / 2) (by positivity)).1
  have i2 := intervalIntegral.integral_mono_on hz ce (c (2 * m + 1)) fun u _ => (exp_meje m (u ^ 2 / 2) (by positivity)).2
  rw [Av_int] at i1 i2
  rw [Fi_int, inv_mul_eq_div]
  have p : 0 < √(2 * Real.pi) := by linarith
  constructor
  · rw [← sub_lt_iff_lt_add', lt_div_iff₀ p]; nlinarith
  · rw [← lt_sub_iff_add_lt', div_lt_iff₀ p]
    have : 0 ≤ (hi - 1 / 2) := by
      by_contra hc
      have h5 : 0 ≤ Av (2 * m) z := le_trans (by nlinarith) h1.le
      nlinarith
    nlinarith


/-- Pomožno: Φ je naraščajoča.
pomozno -/
theorem Fi_mono (a b : ℝ) (h : a ≤ b) : Fi a ≤ Fi b := by
  rw [Fi, Fi, ← gauss_real 0 1 one_pos, ← gauss_real 0 1 one_pos]
  exact measureReal_mono (Iic_subset_Iic.mpr h)

/-- Pomožno: iz Φ(y) = v in tabeliranih mej sledi lega y.
pomozno -/
theorem Fi_obrat (y v lo hi : ℝ) (h : Fi y = v) (h1 : Fi lo < v) (h2 : v < Fi hi) : lo < y ∧ y < hi := by
  constructor
  · by_contra hc; have := Fi_mono y lo (not_lt.mp hc); linarith
  · by_contra hc; have := Fi_mono hi y (not_lt.mp hc); linarith

/-- Porazdelitvena funkcija F(x) = P(X ≤ x). -/
noncomputable def F {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ) (x : ℝ) : ℝ := P.real {ω | X ω ≤ x}

/-- Pogojna verjetnost P(A | B). -/
noncomputable def pog {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (A B : Set Ω) : ℝ := (cond P B).real A

/-- X je zvezna slučajna spremenljivka z gostoto f (definicija iz lekcije). -/
structure Zvezna {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ) (f : ℝ → ℝ) : Prop where
  merljiva : Measurable X
  nenegativna : ∀ x, 0 ≤ f x
  vsota : ∫ x, f x = 1
  porazdelitvena : ∀ x, F P X x = ∫ t in Iic x, f t

/-- Mera z gostoto f, za zglede izpolnljivosti. -/
noncomputable def mera (f : ℝ → ℝ) : Measure ℝ := volume.withDensity fun x => ENNReal.ofReal (f x)

/-- Pomožno: P(A | B) = P(A ∩ B)/P(B).
pomozno -/
theorem pog_def {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (A B : Set Ω) (hB : MeasurableSet B) :
    pog P A B = P.real (A ∩ B) / P.real B := by
  rw [pog, Measure.real, cond_apply hB, ENNReal.toReal_mul, ENNReal.toReal_inv, inter_comm, div_eq_inv_mul]
  rfl

/-- Pomožno: gostota je integrabilna.
pomozno -/
theorem Zvezna.int {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X : Ω → ℝ} {f : ℝ → ℝ} (h : Zvezna P X f) :
    Integrable f := by
  by_contra hc
  have := h.vsota
  rw [integral_undef hc] at this
  exact zero_ne_one this

/-- Pomožno: vsaka gostota je gostota kakšne spremenljivke.
pomozno -/
theorem mera_verj (f : ℝ → ℝ) (h0 : ∀ x, 0 ≤ f x) (h1 : ∫ x, f x = 1) : IsProbabilityMeasure (mera f) := by
  have hi : Integrable f := by
    by_contra hc; rw [integral_undef hc] at h1; exact zero_ne_one h1
  constructor
  rw [mera, withDensity_apply _ MeasurableSet.univ, Measure.restrict_univ,
    ← ofReal_integral_eq_lintegral_ofReal hi (Filter.Eventually.of_forall h0), h1, ENNReal.ofReal_one]

/-- Pomožno: identiteta na meri z gostoto f je zvezna spremenljivka z gostoto f.
pomozno -/
theorem mera_zvezna (f : ℝ → ℝ) (h0 : ∀ x, 0 ≤ f x) (h1 : ∫ x, f x = 1) : Zvezna (mera f) (fun x => x) f := by
  have hi : Integrable f := by
    by_contra hc; rw [integral_undef hc] at h1; exact zero_ne_one h1
  refine ⟨measurable_id, h0, h1, fun x => ?_⟩
  have e : {ω : ℝ | ω ≤ x} = Iic x := rfl
  rw [F, e, Measure.real, mera, withDensity_apply _ measurableSet_Iic,
    ← ofReal_integral_eq_lintegral_ofReal hi.integrableOn (Filter.Eventually.of_forall h0),
    ENNReal.toReal_ofReal (setIntegral_nonneg measurableSet_Iic fun t _ => h0 t)]

/-- Pomožno: P(a < X ≤ b) = F(b) − F(a).
pomozno -/
theorem F_razlika {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : Ω → ℝ)
    (hX : Measurable X) (a b : ℝ) (hab : a ≤ b) : P.real {ω | a < X ω ∧ X ω ≤ b} = F P X b - F P X a := by
  have h1 : {ω | X ω ≤ b} = {ω | X ω ≤ a} ∪ {ω | a < X ω ∧ X ω ≤ b} := by
    ext ω; simp only [mem_ofPred_eq, mem_union]; constructor
    · intro h; rcases le_or_gt (X ω) a with h2 | h2
      · exact Or.inl h2
      · exact Or.inr ⟨h2, h⟩
    · rintro (h | h)
      · exact h.trans hab
      · exact h.2
  have h2 : Disjoint {ω | X ω ≤ a} {ω | a < X ω ∧ X ω ≤ b} :=
    disjoint_left.mpr fun ω h3 h4 => absurd h4.1 (not_lt.mpr h3)
  rw [F, F, h1, measureReal_union h2 ((measurableSet_lt measurable_const hX).inter (measurableSet_le hX measurable_const))]
  ring

/-- Pomožno: P(a < X ≤ b) je integral gostote.
pomozno -/
theorem Zvezna.interval {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {X : Ω → ℝ}
    {f : ℝ → ℝ} (h : Zvezna P X f) (a b : ℝ) (hab : a ≤ b) :
    P.real {ω | a < X ω ∧ X ω ≤ b} = ∫ x in a..b, f x := by
  rw [F_razlika P X h.merljiva a b hab, h.porazdelitvena, h.porazdelitvena]
  exact intervalIntegral.integral_Iic_sub_Iic h.int.integrableOn h.int.integrableOn

/-- Pomožno: F je kot integral zvezna.
pomozno -/
theorem Zvezna.F_eq {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {X : Ω → ℝ}
    {f : ℝ → ℝ} (h : Zvezna P X f) : F P X = fun x => F P X 0 + ∫ t in (0 : ℝ)..x, f t := by
  ext x
  rw [← intervalIntegral.integral_Iic_sub_Iic h.int.integrableOn h.int.integrableOn, h.porazdelitvena, h.porazdelitvena]
  ring

/-- Pomožno: F je kot integral zvezna.
pomozno -/
theorem Zvezna.F_zvezna {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {X : Ω → ℝ}
    {f : ℝ → ℝ} (h : Zvezna P X f) : Continuous (F P X) := by
  rw [h.F_eq]
  exact continuous_const.add (intervalIntegral.continuous_primitive (fun _ _ => h.int.intervalIntegrable) 0)

/-- Pomožno: koraki dokaza, da je P(X = a) = 0.
pomozno -/
theorem Zvezna.tocka {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {X : Ω → ℝ}
    {f : ℝ → ℝ} (h : Zvezna P X f) (a : ℝ) : (∀ d > 0, {ω | X ω = a} ⊆ {ω | a - d < X ω ∧ X ω ≤ a} ∧
      0 ≤ P.real {ω | X ω = a} ∧ P.real {ω | X ω = a} ≤ F P X a - F P X (a - d)) ∧
    Tendsto (fun d => F P X a - F P X (a - d)) (𝓝[>] 0) (𝓝 0) ∧ P.real {ω | X ω = a} = 0 := by
  have h1 : ∀ d > 0, {ω | X ω = a} ⊆ {ω | a - d < X ω ∧ X ω ≤ a} ∧
      0 ≤ P.real {ω | X ω = a} ∧ P.real {ω | X ω = a} ≤ F P X a - F P X (a - d) := by
    intro d hd
    have h2 : {ω | X ω = a} ⊆ {ω | a - d < X ω ∧ X ω ≤ a} := by
      intro ω hω; simp only [mem_ofPred_eq] at *; constructor <;> linarith
    exact ⟨h2, measureReal_nonneg, by
      rw [← F_razlika P X h.merljiva (a - d) a (by linarith)]; exact measureReal_mono h2⟩
  have h2 : Tendsto (fun d => F P X a - F P X (a - d)) (𝓝[>] 0) (𝓝 0) := by
    have h3 : Continuous fun d => F P X a - F P X (a - d) :=
      continuous_const.sub (h.F_zvezna.comp (continuous_const.sub continuous_id))
    have h4 := h3.tendsto 0
    simp only [sub_zero, sub_self] at h4
    exact h4.mono_left nhdsWithin_le_nhds
  refine ⟨h1, h2, le_antisymm (ge_of_tendsto h2 ?_) measureReal_nonneg⟩
  filter_upwards [self_mem_nhdsWithin] with d hd using (h1 d hd).2.2

/-- Pomožno: P(X > a) je integral gostote desno od a.
pomozno -/
theorem Zvezna.rep {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {X : Ω → ℝ}
    {f : ℝ → ℝ} (h : Zvezna P X f) (a : ℝ) : P.real {ω | a < X ω} = 1 - F P X a ∧
    P.real {ω | a < X ω} = ∫ x in Ioi a, f x := by
  have e : {ω | a < X ω} = {ω | X ω ≤ a}ᶜ := by ext ω; simp
  have h1 : P.real {ω | a < X ω} = 1 - F P X a := by
    rw [e, probReal_compl_eq_one_sub (measurableSet_le h.merljiva measurable_const)]; rfl
  refine ⟨h1, ?_⟩
  have h2 := integral_add_compl (μ := volume) (measurableSet_Iic (a := a)) h.int
  rw [compl_Iic, h.vsota, ← h.porazdelitvena] at h2
  rw [h1]; linarith

/-- Pomožno: < in ≤ data isto verjetnost.
pomozno -/
theorem Zvezna.strogo {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {X : Ω → ℝ}
    {f : ℝ → ℝ} (h : Zvezna P X f) (b : ℝ) : P.real {ω | X ω < b} = P.real {ω | X ω ≤ b} := by
  have e : {ω | X ω ≤ b} = {ω | X ω < b} ∪ {ω | X ω = b} := by ext ω; simp [le_iff_lt_or_eq]
  have d : Disjoint {ω | X ω < b} {ω | X ω = b} := disjoint_left.mpr fun ω h3 h4 => absurd h4 (ne_of_lt h3)
  rw [e, measureReal_union d (measurableSet_eq_fun h.merljiva measurable_const), (h.tocka b).2.2, add_zero]

/-- Pomožno: P(a ≤ X ≤ b) je integral gostote.
pomozno -/
theorem Zvezna.zaprt {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {X : Ω → ℝ}
    {f : ℝ → ℝ} (h : Zvezna P X f) (a b : ℝ) (hab : a ≤ b) :
    P.real {ω | a ≤ X ω ∧ X ω ≤ b} = ∫ x in a..b, f x := by
  have e : {ω | a ≤ X ω ∧ X ω ≤ b} = {ω | a < X ω ∧ X ω ≤ b} ∪ {ω | X ω = a} := by
    ext ω; simp only [mem_ofPred_eq, mem_union]; constructor
    · rintro ⟨h1, h2⟩; rcases h1.lt_or_eq with h3 | h3
      · exact Or.inl ⟨h3, h2⟩
      · exact Or.inr h3.symm
    · rintro (h1 | h1)
      · exact ⟨h1.1.le, h1.2⟩
      · exact ⟨h1.ge, h1.le.trans hab⟩
  have d : Disjoint {ω | a < X ω ∧ X ω ≤ b} {ω | X ω = a} :=
    disjoint_left.mpr fun ω h3 h4 => absurd h4 (ne_of_gt h3.1)
  rw [e, measureReal_union d (measurableSet_eq_fun h.merljiva measurable_const), (h.tocka a).2.2, add_zero,
    h.interval a b hab]

/-- Pomožno: gostota normalne je pozitivna.
pomozno -/
theorem fnor_poz (μ σ : ℝ) (hσ : 0 < σ) (x : ℝ) : 0 < fnor μ σ x := by unfold fnor; positivity

/-- Pomožno: standardizacija porazdelitvene funkcije.
pomozno -/
theorem nor_F {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X : Ω → ℝ} {μ σ : ℝ} (hσ : 0 < σ)
    (h : Zvezna P X (fnor μ σ)) (x : ℝ) : P.real {ω | X ω ≤ x} = Fi ((x - μ) / σ) :=
  (h.porazdelitvena x).trans (uvedba μ σ hσ x)

/-- Pomožno: porazdelitvena funkcija Z = (X − μ)/σ.
pomozno -/
theorem nor_Z {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X : Ω → ℝ} {μ σ : ℝ} (hσ : 0 < σ)
    (h : Zvezna P X (fnor μ σ)) (z : ℝ) : P.real {ω | (X ω - μ) / σ ≤ z} = P.real {ω | X ω ≤ μ + σ * z} ∧
    P.real {ω | (X ω - μ) / σ ≤ z} = Fi z := by
  have e : {ω | (X ω - μ) / σ ≤ z} = {ω | X ω ≤ μ + σ * z} := by
    ext ω; simp only [mem_ofPred_eq]; rw [div_le_iff₀ hσ]; constructor <;> intro h <;> linarith
  refine ⟨by rw [e], ?_⟩
  rw [e, nor_F hσ h, add_sub_cancel_left, mul_div_cancel_left₀ _ hσ.ne']

/-- Pomožno: Z ~ N(0, 1).
pomozno -/
theorem nor_std {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X : Ω → ℝ} {μ σ : ℝ} (hσ : 0 < σ)
    (h : Zvezna P X (fnor μ σ)) : Zvezna P (fun ω => (X ω - μ) / σ) (fnor 0 1) :=
  ⟨(h.merljiva.sub_const μ).div_const σ, fun x => (fnor_poz 0 1 one_pos x).le, fnor_vsota 0 1 one_pos, fun z => (nor_Z hσ h z).2⟩

/-- Pomožno: verjetnost pasu μ ± kσ.
pomozno -/
theorem nor_pas {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {X : Ω → ℝ} {μ σ : ℝ}
    (hσ : 0 < σ) (h : Zvezna P X (fnor μ σ)) (k : ℝ) (hk : 0 ≤ k) :
    P.real {ω | μ - k * σ ≤ X ω ∧ X ω ≤ μ + k * σ} = 2 * Fi k - 1 := by
  rw [h.zaprt _ _ (by nlinarith), ← intervalIntegral.integral_Iic_sub_Iic h.int.integrableOn h.int.integrableOn,
    uvedba μ σ hσ, uvedba μ σ hσ, show (μ + k * σ - μ) / σ = k by rw [add_sub_cancel_left, mul_div_cancel_right₀ _ hσ.ne'],
    show (μ - k * σ - μ) / σ = -k by field_simp; ring, Fi_sim]
  ring

/-- Pomožno: približek za e^(−y) z delnimi vsotami.
pomozno -/
theorem exp_pribl (m : ℕ) (y lo hi : ℝ) (hy : 0 ≤ y) (h1 : lo < ∑ k ∈ Finset.range (2 * m), (-y) ^ k / (k ! : ℝ))
    (h2 : ∑ k ∈ Finset.range (2 * m + 1), (-y) ^ k / (k ! : ℝ) < hi) : lo < Real.exp (-y) ∧ Real.exp (-y) < hi :=
  ⟨h1.trans_le (exp_meje m y hy).1, (exp_meje m y hy).2.trans_lt h2⟩

/-- Vzorčno povprečje M n normalnih meritev: M ~ N(μ, σ/√n). -/
def Povp {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (M : Ω → ℝ) (μ σ : ℝ) (n : ℕ) : Prop := Zvezna P M (fnor μ (σ / √n))

/-- Mera, na kateri je identiteta porazdeljena po N(9,79; 0,05/√25). -/
noncomputable def mM : Measure ℝ := mera (fnor 9.79 (0.05 / √(25 : ℕ)))
/-- Pomožno: standardna napaka je pozitivna.
pomozno -/
theorem se_poz (σ : ℝ) (hσ : 0 < σ) (n : ℕ) (hn : 0 < n) : 0 < σ / √n := by
  have : (0 : ℝ) < n := by exact_mod_cast hn
  positivity
instance : IsProbabilityMeasure mM :=
  mera_verj _ (fun x => (fnor_poz _ _ (se_poz _ (by norm_num) 25 (by norm_num)) x).le) (fnor_vsota _ _ (se_poz _ (by norm_num) 25 (by norm_num)))
/-- Pomožno: priča za povprečje 25 meritev.
pomozno -/
theorem zM : Povp mM (fun x => x) 9.79 0.05 25 :=
  mera_zvezna _ (fun x => (fnor_poz _ _ (se_poz _ (by norm_num) 25 (by norm_num)) x).le) (fnor_vsota _ _ (se_poz _ (by norm_num) 25 (by norm_num)))

/-- Standardna normalna mera. -/
noncomputable def mS : Measure ℝ := mera (fnor 0 1)
instance : IsProbabilityMeasure mS := mera_verj _ (fun x => (fnor_poz 0 1 one_pos x).le) (fnor_vsota 0 1 one_pos)
/-- Pomožno: priča za standardno normalno spremenljivko.
pomozno -/
theorem zS : Zvezna mS (fun x => x) (fnor 0 1) := mera_zvezna _ (fun x => (fnor_poz 0 1 one_pos x).le) (fnor_vsota 0 1 one_pos)

/-- Pomožno: Φ(1,96).
pomozno -/
theorem Fi_196 : 0.975 < Fi 1.96 ∧ Fi 1.96 < 0.97501 := by
  refine Fi_meje 8 _ _ _ ?_ ?_ ?_ ?_ <;> norm_num [Av, Finset.sum_range_succ, Nat.factorial]

/-- Pomožno: |x̄ − μ₀| ≤ h je isto kot μ₀ v intervalu x̄ ± h.
pomozno -/
theorem v_intervalu (m a h : ℝ) : |m - a| ≤ h ↔ m - h ≤ a ∧ a ≤ m + h := by
  rw [abs_le]; constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith

/-- Pomožno: verjetnost, da interval zajame μ.
pomozno -/
theorem zajame {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {M : Ω → ℝ} {μ σ : ℝ} {n : ℕ}
    (hσ : 0 < σ) (hn : 0 < n) (h : Povp P M μ σ n) (z : ℝ) (hz : 0 ≤ z) :
    P.real {ω | M ω - z * (σ / √n) ≤ μ ∧ μ ≤ M ω + z * (σ / √n)} = 2 * Fi z - 1 ∧
    P.real {ω | μ - z * (σ / √n) ≤ M ω ∧ M ω ≤ μ + z * (σ / √n)} = 2 * Fi z - 1 := by
  have h2 := nor_pas (se_poz σ hσ n hn) h z hz
  refine ⟨?_, h2⟩
  rw [← h2]; congr 1; ext ω; simp only [mem_ofPred_eq]
  constructor <;> rintro ⟨h3, h4⟩ <;> constructor <;> linarith

/-- Pomožno: |M − μ₀|/s.n. ≤ t je isto kot μ₀ v intervalu.
pomozno -/
theorem dual (m a e t : ℝ) (he : 0 < e) : |(m - a) / e| ≤ t ↔ m - t * e ≤ a ∧ a ≤ m + t * e := by
  rw [abs_div, abs_of_pos he, div_le_iff₀ he]; exact v_intervalu m a (t * e)

/-! ## Vzorčno povprečje -/

/-- Pričakovana vrednost in disperzija povprečja.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#povprecje
besedilo: »za neodvisne meritve $E(\bar X) = \mu$ in $D(\bar X) = \sigma^2/n$« -/
theorem povprecje {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (n : ℕ) (hn : 0 < n)
    (X : Fin n → Ω → ℝ) (μ σ : ℝ) (h : Vzorec P X μ (σ ^ 2)) : ∫ ω, pov (fun i => X i ω) ∂P = μ ∧
    Var[fun ω => pov (fun i => X i ω); P] = σ ^ 2 / n :=
  ⟨E_pov P hn X μ (fun i => (h.kvadrat i).integrable one_le_two) h.pricakovana, h.D_pov hn⟩
example := povprecje (mP 5) 5 (by norm_num) _ 0 1 (by rw [one_pow]; exact vP 5)

/-- Standardna napaka je koren disperzije povprečja.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#standardna-napaka
besedilo: »$$\sigma_{\bar X} = \frac{\sigma}{\sqrt n},$$« -/
theorem standardna_napaka {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (n : ℕ) (hn : 0 < n)
    (X : Fin n → Ω → ℝ) (μ σ : ℝ) (hσ : 0 ≤ σ) (h : Vzorec P X μ (σ ^ 2)) :
    √(Var[fun ω => pov (fun i => X i ω); P]) = σ / √n := by
  rw [h.D_pov hn, Real.sqrt_div (sq_nonneg σ), Real.sqrt_sq hσ]
example := standardna_napaka (mP 5) 5 (by norm_num) _ 0 1 zero_le_one (by rw [one_pow]; exact vP 5)

/-- Med mejama L in U pade 95 % povprečij.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#med-mejama
besedilo: »Med mejama $L$ in $U$ na skici, $\mu - 1{,}96\,\sigma/\sqrt n$ in $\mu + 1{,}96\,\sigma/\sqrt n$, pade $95\,\%$ povprečij.« -/
theorem med_mejama {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (M : Ω → ℝ) (μ σ : ℝ) (n : ℕ)
    (hσ : 0 < σ) (hn : 0 < n) (h : Povp P M μ σ n) :
    |P.real {ω | μ - 1.96 * (σ / √n) ≤ M ω ∧ M ω ≤ μ + 1.96 * (σ / √n)} - 0.95| < 0.0001 := by
  have := Fi_196
  rw [(zajame hσ hn h 1.96 (by norm_num)).2, abs_lt]; constructor <;> linarith
example := med_mejama mM _ 9.79 0.05 25 (by norm_num) (by norm_num) zM

/-- Obrnjen pogled: interval okoli povprečja v 95 % zajame μ.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#obrnjen-pogled
besedilo: »Če je $\bar x$ manj kot $1{,}96\,\sigma/\sqrt n$ od $\mu$, je tudi $\mu$ manj kot $1{,}96\,\sigma/\sqrt n$ od $\bar x$. Interval okoli **izmerjenega** povprečja zato v $95\,\%$ ponovitev zajame pravo vrednost.« -/
theorem obrnjen_pogled {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (M : Ω → ℝ) (μ σ : ℝ) (n : ℕ)
    (hσ : 0 < σ) (hn : 0 < n) (h : Povp P M μ σ n) :
    (∀ m : ℝ, |m - μ| < 1.96 * (σ / √n) ↔ |μ - m| < 1.96 * (σ / √n)) ∧
    |P.real {ω | M ω - 1.96 * (σ / √n) ≤ μ ∧ μ ≤ M ω + 1.96 * (σ / √n)} - 0.95| < 0.0001 := by
  have := Fi_196
  refine ⟨fun m => by rw [abs_sub_comm], ?_⟩
  rw [(zajame hσ hn h 1.96 (by norm_num)).1, abs_lt]; constructor <;> linarith
example := obrnjen_pogled mM _ 9.79 0.05 25 (by norm_num) (by norm_num) zM

/-! ## Intervali zaupanja -/

/-- Pivot je standardno normalen.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#pivot
besedilo: »$$Z = \frac{\bar X - \mu}{\sigma/\sqrt n} \sim N(0, 1).$$« -/
theorem pivot {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (M : Ω → ℝ) (μ σ : ℝ) (n : ℕ)
    (hσ : 0 < σ) (hn : 0 < n) (h : Povp P M μ σ n) : Zvezna P (fun ω => (M ω - μ) / (σ / √n)) (fnor 0 1) :=
  nor_std (se_poz σ hσ n hn) h
example := pivot mM _ 9.79 0.05 25 (by norm_num) (by norm_num) zM

/-- Pomožno: Φ je zvezna.
pomozno -/
theorem Fi_zv : Continuous Fi := by
  have e : F mS (fun x => x) = Fi := funext fun z => zS.porazdelitvena z
  exact e ▸ zS.F_zvezna

/-- Pomožno: Φ je injektivna (gostota je pozitivna).
pomozno -/
theorem Fi_inj : Function.Injective Fi := by
  have k : ∀ a b, a < b → Fi a < Fi b := fun a b h => by
    have h1 : Fi b - Fi a = ∫ u in a..b, fnor 0 1 u :=
      intervalIntegral.integral_Iic_sub_Iic (fnor_int 0 1 one_pos).integrableOn (fnor_int 0 1 one_pos).integrableOn
    have h2 := intervalIntegral.intervalIntegral_pos_of_pos ((fnor_int 0 1 one_pos).intervalIntegrable (a := a) (b := b))
      (fnor_poz 0 1 one_pos) h
    linarith
  exact StrictMono.injective fun a b h => k a b h

/-- Pomožno: kvantil 0,975 je natanko eden in na tri decimalke 1,960.
pomozno -/
theorem kvantil_0975 : ∃ q, |q - 1.960| < 0.0005 ∧ ∀ y, Fi y = 0.975 ↔ y = q := by
  have h1 : 0.97 < Fi 1.9595 ∧ Fi 1.9595 < 0.975 := by
    refine Fi_meje 9 _ _ _ ?_ ?_ ?_ ?_ <;> norm_num [Av, Finset.sum_range_succ, Nat.factorial]
  have h2 : 0.975 < Fi 1.9605 ∧ Fi 1.9605 < 0.98 := by
    refine Fi_meje 9 _ _ _ ?_ ?_ ?_ ?_ <;> norm_num [Av, Finset.sum_range_succ, Nat.factorial]
  obtain ⟨z, _, hz⟩ := intermediate_value_Icc (by norm_num : (1.9595 : ℝ) ≤ 1.9605) Fi_zv.continuousOn ⟨h1.2.le, h2.1.le⟩
  obtain ⟨a, b⟩ := Fi_obrat z 0.975 _ _ hz h1.2 h2.1
  exact ⟨z, by rw [abs_lt]; constructor <;> linarith, fun y => by rw [← hz]; exact Fi_inj.eq_iff⟩

/-- Kvantil: P(−z ≤ Z ≤ z) = 1 − α; edina rešitev enačbe Φ(q) = 0,975 je na tri decimalke z₀,₉₇₅ = 1,960.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#kvantil
besedilo: »kvantil standardne normalne porazdelitve ($\Phi(z_{1-\alpha/2}) = 1 - \alpha/2$; pri $\alpha = 0{,}05$ je $z_{0{,}975} = 1{,}960$). Potem $P(-z_{1-\alpha/2} \leq Z \leq z_{1-\alpha/2}) = 1 - \alpha$« -/
theorem kvantil {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (Z : Ω → ℝ) (h : Zvezna P Z (fnor 0 1))
    (α z : ℝ) (hz : 0 ≤ z) (hq : Fi z = 1 - α / 2) : P.real {ω | -z ≤ Z ω ∧ Z ω ≤ z} = 1 - α ∧ (1 - 0.05 / 2 : ℝ) = 0.975 ∧
    |Fi 1.960 - 0.975| < 0.00005 ∧ ∃ q, |q - 1.960| < 0.0005 ∧ ∀ y, Fi y = 0.975 ↔ y = q := by
  have h1 := nor_pas one_pos h z hz
  have := Fi_196
  rw [mul_one, zero_sub, zero_add] at h1
  exact ⟨by rw [h1, hq]; ring, by norm_num, by rw [show (1.960 : ℝ) = 1.96 by norm_num, abs_lt]; constructor <;> linarith, kvantil_0975⟩
example := kvantil mS (fun x => x) zS
  (2 * (1 - Fi 1.96)) 1.96 (by norm_num) (by ring)

/-- Interval zaupanja pri znanem σ.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#interval-z
besedilo: »$$\bar X - z_{1-\alpha/2}\frac{\sigma}{\sqrt n} \leq \mu \leq \bar X + z_{1-\alpha/2}\frac{\sigma}{\sqrt n}.$$« -/
theorem interval_z {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (M : Ω → ℝ) (μ σ : ℝ) (n : ℕ)
    (hσ : 0 < σ) (hn : 0 < n) (h : Povp P M μ σ n) (α z : ℝ) (hz : 0 ≤ z) (hq : Fi z = 1 - α / 2) :
    (∀ ω, (-z ≤ (M ω - μ) / (σ / √n) ∧ (M ω - μ) / (σ / √n) ≤ z) ↔ (M ω - z * (σ / √n) ≤ μ ∧ μ ≤ M ω + z * (σ / √n))) ∧
    P.real {ω | M ω - z * (σ / √n) ≤ μ ∧ μ ≤ M ω + z * (σ / √n)} = 1 - α := by
  refine ⟨fun ω => ?_, by rw [(zajame hσ hn h z hz).1, hq]; ring⟩
  rw [← abs_le]; exact dual _ _ _ _ (se_poz σ hσ n hn)
example := interval_z mM _ 9.79 0.05 25 (by norm_num) (by norm_num) zM (2 * (1 - Fi 0)) 0 le_rfl (by ring)

/-- Tabela: vrstica ∞ je normalni kvantil 1,960 (Φ(1,960) = 0,975 na štiri decimalke; obrat je v `kvantil`).
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#tabela-neskoncno
besedilo: »| $\infty$ | $1{,}960$ |« -/
theorem tabela_neskoncno : |Fi 1.960 - 0.975| < 0.00005 := by
  have := Fi_196
  rw [show (1.960 : ℝ) = 1.96 by norm_num, abs_lt]; constructor <;> linarith

/-- Gossetov popravek pri šestih meritvah.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#gosset-popravek
besedilo: »Pri šestih meritvah ($n - 1 = 5$) je interval zaradi $t$ za okoli $31\,\%$ širši, kot bi bil z $z$« -/
theorem gosset_popravek : |(2.571 / 1.960 : ℝ) - 1.31| < 0.005 ∧
    ∀ e : ℝ, 0 < e → 2 * (2.571 * e) / (2 * (1.960 * e)) = 2.571 / 1.960 := by
  refine ⟨by rw [abs_lt]; norm_num, fun e he => by field_simp⟩
example := gosset_popravek.2 1 one_pos

/-- Pomožno: velikost vzorca.
pomozno -/
theorem velikost (z σ E : ℝ) (hz : 0 < z) (hσ : 0 < σ) (hE : 0 < E) (n : ℕ) (hn : 0 < n) :
    z * σ / √n ≤ E ↔ (z * σ / E) ^ 2 ≤ n := by
  have h0 : (0 : ℝ) < n := by exact_mod_cast hn
  rw [div_le_iff₀ (Real.sqrt_pos.mpr h0), ← Real.le_sqrt' (by positivity), div_le_iff₀ hE, mul_comm E]

/-- Velikost vzorca: pogoj za n; za dvakrat ožji interval potrebujemo štirikrat več meritev.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#velikost-vzorca
besedilo: »**Velikost vzorca.** Če želimo, da je polovična širina intervala za $\mu$ največ $E$, mora biti $z_{1-\alpha/2}\sigma/\sqrt n \leq E$, torej $n \geq \left(z_{1-\alpha/2}\,\sigma/E\right)^2$. Natančnost raste le s korenom: za dvakrat ožji interval potrebujemo štirikrat več meritev.« -/
theorem velikost_vzorca (z σ E : ℝ) (hz : 0 < z) (hσ : 0 < σ) (hE : 0 < E) (n : ℕ) (hn : 0 < n) :
    (z * σ / √n ≤ E ↔ (z * σ / E) ^ 2 ≤ n) ∧ z * σ / √(4 * n) = z * σ / √n / 2 ∧
    (z * σ / (E / 2)) ^ 2 = 4 * (z * σ / E) ^ 2 := by
  refine ⟨velikost z σ E hz hσ hE n hn, ?_, by field_simp; norm_num⟩
  rw [Real.sqrt_mul (by norm_num), show √(4 : ℝ) = 2 by rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]]
  ring
example := velikost_vzorca 1.96 0.05 0.02 (by norm_num) (by norm_num) (by norm_num) 25 (by norm_num)

/-! ## Dualnost -/

/-- Izrek o dualnosti; t je kvantil, s > 0.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#dualnost
besedilo: »**Izrek (dualnost).** Dvostranski test stopnje značilnosti $\alpha$ zavrne $H_0\colon \mu = \mu_0$ natanko tedaj, ko $\mu_0$ ne leži v intervalu zaupanja s stopnjo $1 - \alpha$.« -/
theorem dualnost (m μ0 s t : ℝ) (n : ℕ) (hn : 0 < n) (hs : 0 < s) :
    t < |(m - μ0) / (s / √n)| ↔ ¬(m - t * (s / √n) ≤ μ0 ∧ μ0 ≤ m + t * (s / √n)) := by
  rw [← dual m μ0 _ t (se_poz s hs n hn), not_le]
example := dualnost 9.79 9.81 0.05 2.064 25 (by norm_num) (by norm_num)

/-- Dokaz dualnosti.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#dualnost-dokaz
besedilo: »**Dokaz.** Test ne zavrne $H_0$, kadar je $|\bar x - \mu_0| \leq t_{n-1,\,1-\alpha/2}\,s/\sqrt n$. To je natanko pogoj $\bar x - t_{n-1,\,1-\alpha/2}\,s/\sqrt n \leq \mu_0 \leq \bar x + t_{n-1,\,1-\alpha/2}\,s/\sqrt n$, torej $\mu_0$ leži v intervalu. $\square$« -/
theorem dualnost_dokaz (m μ0 s t : ℝ) (n : ℕ) (hn : 0 < n) (hs : 0 < s) :
    (¬t < |(m - μ0) / (s / √n)| ↔ |m - μ0| ≤ t * (s / √n)) ∧
    (|m - μ0| ≤ t * (s / √n) ↔ m - t * (s / √n) ≤ μ0 ∧ μ0 ≤ m + t * (s / √n)) := by
  have he := se_poz s hs n hn
  exact ⟨by rw [not_lt, abs_div, abs_of_pos he, div_le_iff₀ he], v_intervalu m μ0 _⟩
example := dualnost_dokaz 9.79 9.81 0.05 2.064 25 (by norm_num) (by norm_num)

/-- Ista p-vrednost, različni α: 0,03 zavrne pri 0,05, pri 0,01 pa ne.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#ista-p
besedilo: »Pri $\alpha = 0{,}01$ je $p = 0{,}03 > 0{,}01$, zato $H_0$ ne bi zavrnil.« -/
theorem ista_p : (0.03 : ℝ) > 0.01 ∧ (0.03 : ℝ) < 0.05 := by norm_num

/-! ## Primer 1 -/

/-- Formula primera 1: x̄ ± zσ/√n zajame μ z verjetnostjo 1 − α.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#primer1-formula
besedilo: »$\bar x \pm z_{1-\alpha/2}\,\dfrac{\sigma}{\sqrt n}$« -/
theorem primer1_formula {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (M : Ω → ℝ) (μ σ : ℝ) (n : ℕ)
    (hσ : 0 < σ) (hn : 0 < n) (h : Povp P M μ σ n) (α z : ℝ) (hz : 0 ≤ z) (hq : Fi z = 1 - α / 2) :
    P.real {ω | M ω - z * (σ / √n) ≤ μ ∧ μ ≤ M ω + z * (σ / √n)} = 1 - α := (interval_z P M μ σ n hσ hn h α z hz hq).2
example := primer1_formula mM _ 9.79 0.05 25 (by norm_num) (by norm_num) zM (2 * (1 - Fi 0)) 0 le_rfl (by ring)

/-- Pomožno: √25 = 5.
pomozno -/
theorem koren25 : √(25 : ℝ) = 5 := by rw [show (25 : ℝ) = 5 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

/-- Primer 1: standardna napaka.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#primer1-napaka
besedilo: »Standardna napaka: $\sigma/\sqrt n = 0{,}050/5\,\mathrm{m/s^2} = 0{,}010\,\mathrm{m/s^2}$.« -/
theorem primer1_napaka : (0.050 / √25 : ℝ) = 0.050 / 5 ∧ (0.050 / 5 : ℝ) = 0.010 := by rw [koren25]; norm_num

/-- Primer 1: polovična širina.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#primer1-sirina
besedilo: »Polovična širina: $1{,}960 \cdot 0{,}010\,\mathrm{m/s^2} \approx 0{,}020\,\mathrm{m/s^2}$.« -/
theorem primer1_sirina : |(1.960 * 0.010 : ℝ) - 0.020| < 0.0005 := by rw [abs_lt]; norm_num

/-- Primer 1: interval.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#primer1-interval
besedilo: »Interval: $9{,}790 \pm 0{,}020$, torej $[9{,}770; 9{,}810]\,\mathrm{m/s^2}$.« -/
theorem primer1_interval : (9.790 - 0.020 : ℝ) = 9.770 ∧ (9.790 + 0.020 : ℝ) = 9.810 := by norm_num

/-- Primer 1: tabelna vrednost je tik nad nezaokroženo mejo.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#primer1-odgovor
besedilo: »Tabelna vrednost $9{,}81\,\mathrm{m/s^2}$ je tik nad zgornjo mejo (nezaokroženo $9{,}8096\,\mathrm{m/s^2}$), zato bi jo dvostranski test pri $\alpha = 0{,}05$ ravno še zavrnil ($z = -2{,}0$).« -/
theorem primer1_odgovor : (9.790 + 1.960 * 0.010 : ℝ) = 9.8096 ∧ (9.8096 : ℝ) < 9.81 ∧ ((9.790 - 9.81) / (0.050 / √25) : ℝ) = -2.0 ∧
    (1.960 : ℝ) < |(9.790 - 9.81) / (0.050 / √25)| := by
  have h : ((9.790 - 9.81) / (0.050 / √25) : ℝ) = -2.0 := by rw [koren25]; norm_num
  refine ⟨by norm_num, by norm_num, h, ?_⟩
  rw [h]; norm_num

/-! ## Primer 2 -/

/-- Meritve konstante vzmeti. -/
noncomputable def vzmet : Fin 8 → ℝ := ![24.8, 25.3, 25.1, 24.6, 25.4, 25.0, 24.9, 25.2]

/-- Pomožno: povprečje in vsota kvadratov.
pomozno -/
theorem vzmet_racun : ∑ i, vzmet i = 200.3 ∧ pov vzmet = 200.3 / 8 ∧ SK vzmet = 0.49875 := by
  have h1 : ∑ i, vzmet i = 200.3 := by norm_num [vzmet, Fin.sum_univ_succ]
  have h2 : pov vzmet = 200.3 / 8 := by rw [pov, h1]; norm_num
  refine ⟨h1, h2, ?_⟩
  rw [SK, h2]; norm_num [vzmet, Fin.sum_univ_succ]

/-- Pomožno: meje za s in standardno napako.
pomozno -/
theorem vzmet_s : (0.2669 < √(SK vzmet / 7) ∧ √(SK vzmet / 7) < 0.2670) ∧ 0.09435 < √(SK vzmet / 7) / √8 ∧
    √(SK vzmet / 7) / √8 < 0.09440 := by
  rw [vzmet_racun.2.2]
  have h1 : 0.2669 < √(0.49875 / 7) := Real.lt_sqrt_of_sq_lt (by norm_num)
  have h2 : √(0.49875 / 7) < 0.2670 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  refine ⟨⟨h1, h2⟩, ?_⟩
  rw [← Real.sqrt_div (by norm_num)]
  exact ⟨Real.lt_sqrt_of_sq_lt (by norm_num), by rw [Real.sqrt_lt' (by norm_num)]; norm_num⟩

/-- Primer 2: povprečje.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#primer2-povprecje
besedilo: »Povprečje: vsota je $200{,}3\,\mathrm{N/m}$, zato $\bar x = 200{,}3/8 \approx 25{,}04\,\mathrm{N/m}$.« -/
theorem primer2_povprecje : ∑ i, vzmet i = 200.3 ∧ pov vzmet = 200.3 / 8 ∧ |(200.3 / 8 : ℝ) - 25.04| < 0.005 :=
  ⟨vzmet_racun.1, vzmet_racun.2.1, by rw [abs_lt]; norm_num⟩

/-- Primer 2: s² in s.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#primer2-s
besedilo: »Vsota kvadratov odmikov je približno $0{,}499\,\mathrm{(N/m)^2}$, zato $s^2 \approx 0{,}499/7 \approx 0{,}0713$ in $s \approx 0{,}267\,\mathrm{N/m}$.« -/
theorem primer2_s : |SK vzmet - 0.499| < 0.0005 ∧ |(0.499 / 7 : ℝ) - 0.0713| < 0.00005 ∧ |SK vzmet / 7 - 0.0713| < 0.0001 ∧
    |√(SK vzmet / 7) - 0.267| < 0.0005 := by
  have h := vzmet_s
  refine ⟨by rw [vzmet_racun.2.2, abs_lt]; norm_num, by rw [abs_lt]; norm_num, by rw [vzmet_racun.2.2, abs_lt]; norm_num, ?_⟩
  rw [abs_lt]; constructor <;> linarith [h.1.1, h.1.2]

/-- Primer 2: standardna napaka.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#primer2-napaka
besedilo: »Standardna napaka: $s/\sqrt 8 \approx 0{,}0944\,\mathrm{N/m}$.« -/
theorem primer2_napaka : |√(SK vzmet / 7) / √8 - 0.0944| < 0.00005 := by
  have h := vzmet_s
  rw [abs_lt]; constructor <;> linarith [h.2.1, h.2.2]

/-- Primer 2: polovična širina.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#primer2-sirina
besedilo: »Polovična širina: $2{,}365 \cdot 0{,}0944 \approx 0{,}223\,\mathrm{N/m}$.« -/
theorem primer2_sirina : |(2.365 * 0.0944 : ℝ) - 0.223| < 0.0005 ∧ |2.365 * (√(SK vzmet / 7) / √8) - 0.223| < 0.0005 := by
  have h := vzmet_s
  refine ⟨by rw [abs_lt]; norm_num, ?_⟩
  rw [abs_lt]; constructor <;> linarith [h.2.1, h.2.2]

/-- Primer 2: interval (meji nezaokroženega intervala na dve decimalki).
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#primer2-interval
besedilo: »Interval: $25{,}04 \pm 0{,}22$, torej $[24{,}81; 25{,}26]\,\mathrm{N/m}$.« -/
theorem primer2_interval : |pov vzmet - 25.04| < 0.005 ∧ |2.365 * (√(SK vzmet / 7) / √8) - 0.22| < 0.005 ∧
    |pov vzmet - 2.365 * (√(SK vzmet / 7) / √8) - 24.81| < 0.005 ∧ |pov vzmet + 2.365 * (√(SK vzmet / 7) / √8) - 25.26| < 0.005 := by
  have h := vzmet_s
  rw [vzmet_racun.2.1]
  refine ⟨by rw [abs_lt]; norm_num, ?_, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith [h.2.1, h.2.2]

/-- Primer 2: z namesto t zoži interval za okoli 17 %.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#primer2-preozek
besedilo: »Z $z = 1{,}96$ namesto $t$ bi bil interval preozek za okoli $17\,\%$.« -/
theorem primer2_preozek : |(1 - 1.96 / 2.365 : ℝ) - 0.17| < 0.005 := by rw [abs_lt]; norm_num

/-! ## Primer 3 -/

/-- Meritve težnega pospeška. -/
noncomputable def g : Fin 12 → ℝ := ![9.78, 9.83, 9.76, 9.80, 9.79, 9.75, 9.82, 9.77, 9.78, 9.81, 9.76, 9.79]

/-- Pomožno: povprečje in vsota kvadratov.
pomozno -/
theorem g_racun : ∑ i, g i = 117.44 ∧ pov g = 117.44 / 12 ∧ SK g = 0.0206 / 3 := by
  have h1 : ∑ i, g i = 117.44 := by norm_num [g, Fin.sum_univ_succ]
  have h2 : pov g = 117.44 / 12 := by rw [pov, h1]; norm_num
  refine ⟨h1, h2, ?_⟩
  rw [SK, h2]; norm_num [g, Fin.sum_univ_succ]

/-- Standardna napaka v primeru 3. -/
noncomputable def se3 : ℝ := √(SK g / 11) / √12

/-- Pomožno: meje standardne napake.
pomozno -/
theorem se3_meje : 0.0072125 < se3 ∧ se3 < 0.0072126 := by
  rw [se3, g_racun.2.2, ← Real.sqrt_div (by norm_num)]
  exact ⟨Real.lt_sqrt_of_sq_lt (by norm_num), by rw [Real.sqrt_lt' (by norm_num)]; norm_num⟩

/-- Formula primera 3: zavrnitev je isto kot μ₀ zunaj intervala.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#primer3-formula
besedilo: »$H_0\colon \mu = \mu_0$, $H_1\colon \mu \neq \mu_0$; $t = \dfrac{\bar x - \mu_0}{s/\sqrt n}$; zavrni, če $|t| > t_{n-1,\,1-\alpha/2}$; interval $\bar x \pm t_{n-1,\,1-\alpha/2}\,s/\sqrt n$« -/
theorem primer3_formula (m μ0 s t : ℝ) (n : ℕ) (hn : 0 < n) (hs : 0 < s) :
    t < |(m - μ0) / (s / √n)| ↔ ¬(m - t * (s / √n) ≤ μ0 ∧ μ0 ≤ m + t * (s / √n)) := dualnost m μ0 s t n hn hs
example := primer3_formula 9.79 9.81 0.025 2.201 12 (by norm_num) (by norm_num)

/-- Primer 3: povprečje.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#primer3-povprecje
besedilo: »Povprečje: vsota je $117{,}44$, zato $\bar x = 117{,}44/12 \approx 9{,}7867\,\mathrm{m/s^2}$.« -/
theorem primer3_povprecje : ∑ i, g i = 117.44 ∧ pov g = 117.44 / 12 ∧ |(117.44 / 12 : ℝ) - 9.7867| < 0.00005 :=
  ⟨g_racun.1, g_racun.2.1, by rw [abs_lt]; norm_num⟩

/-- Primer 3: standardni odklon.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#primer3-s
besedilo: »Vsota kvadratov odmikov je približno $0{,}006867$, zato $s = \sqrt{0{,}006867/11} \approx 0{,}0250\,\mathrm{m/s^2}$.« -/
theorem primer3_s : |SK g - 0.006867| < 0.0000005 ∧ |√(0.006867 / 11) - 0.0250| < 0.00005 ∧ |√(SK g / 11) - 0.0250| < 0.00005 := by
  have h1 : 0.02498 < √(0.006867 / 11) := Real.lt_sqrt_of_sq_lt (by norm_num)
  have h2 : √(0.006867 / 11) < 0.02499 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  have h3 : 0.02498 < √(0.0206 / 3 / 11) := Real.lt_sqrt_of_sq_lt (by norm_num)
  have h4 : √(0.0206 / 3 / 11) < 0.02499 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  rw [g_racun.2.2]
  refine ⟨by rw [abs_lt]; norm_num, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith

/-- Primer 3: standardna napaka (iz zaokroženega s = 0,0250 je količnik 0,007217).
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#primer3-napaka
besedilo: »Standardna napaka: $s/\sqrt{12} \approx 0{,}0250/3{,}464 \approx 0{,}00721\,\mathrm{m/s^2}$.« -/
theorem primer3_napaka : |√12 - 3.464| < 0.0005 ∧ |(0.0250 / 3.464 : ℝ) - 0.00721| < 0.00001 ∧ |se3 - 0.00721| < 0.000005 := by
  have h1 : 3.4641 < √12 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have h2 : √12 < 3.4642 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  have h := se3_meje
  refine ⟨?_, by rw [abs_lt]; norm_num, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith

/-- Pomožno: meje testne statistike.
pomozno -/
theorem t3_meje : -3.2352 < (pov g - 9.81) / se3 ∧ (pov g - 9.81) / se3 < -3.235 := by
  have h := se3_meje
  have h0 : 0 < se3 := by linarith
  rw [g_racun.2.1, lt_div_iff₀ h0, div_lt_iff₀ h0]
  constructor <;> linarith

/-- Primer 3: testna statistika. Natančni t = −3,2351… se zaokroži na −3,24; količnik zaokroženih vrednosti je
−3,2316 ≈ −3,23.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#primer3-t
besedilo: »Testna statistika: $t = (\bar x - 9{,}81)/(s/\sqrt{12}) \approx -3{,}24$ (z nezaokroženima $\bar x$ in $s$; z zaokroženima $9{,}7867$ in $0{,}00721$ bi dobili $-3{,}23$).« -/
theorem primer3_t : |((9.7867 - 9.81) / 0.00721 : ℝ) - -3.23| < 0.005 ∧ |(pov g - 9.81) / se3 - -3.24| < 0.005 := by
  have h := t3_meje
  refine ⟨by rw [abs_lt]; norm_num, ?_⟩
  rw [abs_lt]; constructor <;> linarith

/-- Primer 3: zavrnitev.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#primer3-zavrnitev
besedilo: »Ker je $|t| = 3{,}24 > 2{,}201$, $H_0$ zavrnemo. Ker je celo $3{,}24 > 3{,}106$« -/
theorem primer3_zavrnitev : (3.24 : ℝ) > 2.201 ∧ 2.201 < |(pov g - 9.81) / se3| ∧ (3.24 : ℝ) > 3.106 ∧ 3.106 < |(pov g - 9.81) / se3| := by
  have h := t3_meje
  rw [abs_of_neg (by linarith)]
  refine ⟨by norm_num, by linarith, by norm_num, by linarith⟩

/-- Primer 3: interval zaupanja.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#primer3-interval
besedilo: »Interval zaupanja: $9{,}7867 \pm 2{,}201 \cdot 0{,}00721$, torej $9{,}7867 \pm 0{,}0159$ ali $[9{,}771; 9{,}803]\,\mathrm{m/s^2}$.« -/
theorem primer3_interval : |(2.201 * 0.00721 : ℝ) - 0.0159| < 0.00005 ∧ |2.201 * se3 - 0.0159| < 0.00005 ∧
    |pov g - 2.201 * se3 - 9.771| < 0.0005 ∧ |pov g + 2.201 * se3 - 9.803| < 0.0005 := by
  have h := se3_meje
  rw [g_racun.2.1]
  refine ⟨by rw [abs_lt]; norm_num, ?_, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith

/-- Primer 3: dualnost.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#primer3-dualnost
besedilo: »$9{,}81$ leži zunaj intervala, kar se ujema z zavrnitvijo« -/
theorem primer3_dualnost : ¬(pov g - 2.201 * se3 ≤ 9.81 ∧ 9.81 ≤ pov g + 2.201 * se3) ∧ 2.201 < |(pov g - 9.81) / se3| := by
  have h := se3_meje
  refine ⟨fun h2 => ?_, primer3_zavrnitev.2.1⟩
  have h3 := h2.2
  rw [g_racun.2.1] at h3; linarith

/-! ## Primer 4 -/

/-- Pomožno: meje standardne napake deleža.
pomozno -/
theorem se4 : 0.013416 < √(0.90 * 0.10 / 500) ∧ √(0.90 * 0.10 / 500) < 0.013417 :=
  ⟨Real.lt_sqrt_of_sq_lt (by norm_num), by rw [Real.sqrt_lt' (by norm_num)]; norm_num⟩

/-- Pomožno: meje testne statistike za delež.
pomozno -/
theorem z4 : -2.2362 < (435 / 500 - 0.90) / √(0.90 * 0.10 / 500) ∧ (435 / 500 - 0.90) / √(0.90 * 0.10 / 500) < -2.2359 := by
  have h := se4
  have h0 : 0 < √(0.90 * 0.10 / 500 : ℝ) := by linarith
  rw [lt_div_iff₀ h0, div_lt_iff₀ h0]; constructor <;> linarith

/-- Primer 4: ocena.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#primer4-ocena
besedilo: »Ocena: $\hat p = 435/500 = 0{,}87$.« -/
theorem primer4_ocena : (435 / 500 : ℝ) = 0.87 := by norm_num

/-- Primer 4: standardna napaka ob H₀.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#primer4-napaka
besedilo: »Standardna napaka ob $H_0$: $\sqrt{0{,}90 \cdot 0{,}10/500} \approx 0{,}0134$« -/
theorem primer4_napaka : |√(0.90 * 0.10 / 500) - 0.0134| < 0.00005 := by
  have h := se4
  rw [abs_lt]; constructor <;> linarith

/-- Primer 4: statistika, odločitev in p-vrednost.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#primer4-z
besedilo: »$z = (0{,}87 - 0{,}90)/0{,}0134 \approx -2{,}24$. Ker je $|z| > 1{,}960$, $H_0$ zavrnemo; $p \approx 2(1 - \Phi(2{,}24)) \approx 0{,}025$« -/
theorem primer4_z : |((0.87 - 0.90) / 0.0134 : ℝ) - -2.24| < 0.005 ∧ |(435 / 500 - 0.90) / √(0.90 * 0.10 / 500) - -2.24| < 0.005 ∧
    1.960 < |(435 / 500 - 0.90) / √(0.90 * 0.10 / 500)| ∧ |2 * (1 - Fi 2.24) - 0.025| < 0.0005 := by
  have h := z4
  have h2 : 0.98745 < Fi 2.24 ∧ Fi 2.24 < 0.98746 := by
    refine Fi_meje 10 _ _ _ ?_ ?_ ?_ ?_ <;> norm_num [Av, Finset.sum_range_succ, Nat.factorial]
  refine ⟨by rw [abs_lt]; norm_num, ?_, by rw [abs_of_neg (by linarith)]; linarith, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith

/-! ## Povzetek -/

/-- Povzetek: standardna napaka.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#povzetek-napaka
besedilo: »Standardna napaka povprečja je $\sigma/\sqrt n$« -/
theorem povzetek_napaka {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (n : ℕ) (hn : 0 < n)
    (X : Fin n → Ω → ℝ) (μ σ : ℝ) (hσ : 0 ≤ σ) (h : Vzorec P X μ (σ ^ 2)) :
    √(Var[fun ω => pov (fun i => X i ω); P]) = σ / √n := standardna_napaka P n hn X μ σ hσ h
example := povzetek_napaka (mP 5) 5 (by norm_num) _ 0 1 zero_le_one (by rw [one_pow]; exact vP 5)

/-- Povzetek: velikost vzorca.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#povzetek-velikost
besedilo: »velikost vzorca $n \geq (z\sigma/E)^2$.« -/
theorem povzetek_velikost (z σ E : ℝ) (hz : 0 < z) (hσ : 0 < σ) (hE : 0 < E) (n : ℕ) (hn : 0 < n) :
    z * σ / √n ≤ E ↔ n ≥ (z * σ / E) ^ 2 := velikost z σ E hz hσ hE n hn
example := povzetek_velikost 1.96 0.05 0.02 (by norm_num) (by norm_num) (by norm_num) 25 (by norm_num)

/-- Povzetek: dualnost.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#povzetek-dualnost
besedilo: »Dualnost: dvostranski test zavrne $\mu_0$ natanko tedaj, ko je $\mu_0$ zunaj intervala zaupanja.« -/
theorem povzetek_dualnost (m μ0 s t : ℝ) (n : ℕ) (hn : 0 < n) (hs : 0 < s) :
    t < |(m - μ0) / (s / √n)| ↔ ¬(m - t * (s / √n) ≤ μ0 ∧ μ0 ≤ m + t * (s / √n)) := dualnost m μ0 s t n hn hs
example := povzetek_dualnost 9.79 9.81 0.05 2.064 25 (by norm_num) (by norm_num)

/-! ## Naloga 1: moč -/

/-- Pomožno: verjetnosti repov testne statistike pri pravi vrednosti μ.
pomozno -/
theorem moc {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {M : Ω → ℝ} {μ σ : ℝ} {n : ℕ}
    (hσ : 0 < σ) (hn : 0 < n) (h : Povp P M μ σ n) (μ0 z : ℝ) :
    P.real {ω | (M ω - μ0) / (σ / √n) < -z} = Fi (-z + (μ0 - μ) / (σ / √n)) ∧
    P.real {ω | z < (M ω - μ0) / (σ / √n)} = Fi (-z - (μ0 - μ) / (σ / √n)) := by
  have he := se_poz σ hσ n hn
  have e1 : {ω | (M ω - μ0) / (σ / √n) < -z} = {ω | M ω < μ0 - z * (σ / √n)} := by
    ext ω; simp only [mem_ofPred_eq]; rw [div_lt_iff₀ he]; constructor <;> intro h <;> linarith
  have e2 : {ω | z < (M ω - μ0) / (σ / √n)} = {ω | μ0 + z * (σ / √n) < M ω} := by
    ext ω; simp only [mem_ofPred_eq]; rw [lt_div_iff₀ he]; constructor <;> intro h <;> linarith
  constructor
  · rw [e1, Zvezna.strogo h, nor_F he h]; congr 1; field_simp; ring
  · rw [e2, (Zvezna.rep h _).1, F, nor_F he h, ← Fi_sim]; congr 1; field_simp; ring

/-- Naloga 1: porazdelitev Z pri pravi vrednosti μ je N(−Δ, 1).
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#naloga1-porazdelitev
besedilo: »Če je prava vrednost $\mu = 9{,}79$, ima $Z$ porazdelitev $N(-\Delta, 1)$ z $\Delta = \delta\sqrt n/\sigma$.« -/
theorem naloga1_porazdelitev {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (M : Ω → ℝ) (σ : ℝ) (n : ℕ)
    (hσ : 0 < σ) (hn : 0 < n) (h : Povp P M 9.79 σ n) : (9.81 - 9.79 : ℝ) = 0.020 ∧ 0.020 / (σ / √n) = 0.020 * √n / σ ∧
    ∀ z, P.real {ω | (M ω - 9.81) / (σ / √n) ≤ z} = ∫ x in Iic z, fnor (-(0.020 * √n / σ)) 1 x := by
  have he := se_poz σ hσ n hn
  have e0 : 0.020 / (σ / √n) = 0.020 * √n / σ := by rw [div_div_eq_mul_div]
  refine ⟨by norm_num, e0, fun z => ?_⟩
  rw [uvedba _ 1 one_pos, ← e0]
  have e1 : {ω | (M ω - 9.81) / (σ / √n) ≤ z} = {ω | M ω ≤ 9.81 + z * (σ / √n)} := by
    ext ω; simp only [mem_ofPred_eq]; rw [div_le_iff₀ he]; constructor <;> intro h <;> linarith
  rw [e1, nor_F he h]; congr 1; field_simp; ring
example := naloga1_porazdelitev mM _ 0.05 25 (by norm_num) (by norm_num) zM

/-- Naloga 1 (a): Δ.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#naloga1-delta
besedilo: »(a) Pri $n = 25$: $\Delta = 0{,}020 \cdot 5/0{,}050 = 2{,}0$.« -/
theorem naloga1_delta : (0.020 * √25 / 0.050 : ℝ) = 0.020 * 5 / 0.050 ∧ (0.020 * 5 / 0.050 : ℝ) = 2.0 := by rw [koren25]; norm_num

/-- Pomožno: Φ(0,04) in Φ(−3,96).
pomozno -/
theorem Fi_moc : (0.51595 < Fi 0.04 ∧ Fi 0.04 < 0.51596) ∧ 0.00003 < Fi (-3.96) ∧ Fi (-3.96) < 0.00004 := by
  have h1 : 0.51595 < Fi 0.04 ∧ Fi 0.04 < 0.51596 := by
    refine Fi_meje 2 _ _ _ ?_ ?_ ?_ ?_ <;> norm_num [Av, Finset.sum_range_succ, Nat.factorial]
  have h2 : 0.99996 < Fi 3.96 ∧ Fi 3.96 < 0.99997 := by
    refine Fi_meje 18 _ _ _ ?_ ?_ ?_ ?_ <;> norm_num [Av, Finset.sum_range_succ, Nat.factorial]
  rw [Fi_sim]; exact ⟨h1, by linarith, by linarith⟩

/-- Naloga 1 (a): moč testa.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#naloga1-moc
besedilo: »Moč: $P(Z < -1{,}960) + P(Z > 1{,}960) = \Phi(-1{,}960 + 2{,}0) + \Phi(-1{,}960 - 2{,}0) \approx \Phi(0{,}04) + \Phi(-3{,}96) \approx 0{,}516 + 0{,}00004 \approx 0{,}516$.« -/
theorem naloga1_moc {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (M : Ω → ℝ)
    (h : Povp P M 9.79 0.05 25) : P.real {ω | (M ω - 9.81) / (0.05 / √(25 : ℕ)) < -1.960} +
      P.real {ω | 1.960 < (M ω - 9.81) / (0.05 / √(25 : ℕ))} = Fi (-1.960 + 2.0) + Fi (-1.960 - 2.0) ∧
    Fi (-1.960 + 2.0) + Fi (-1.960 - 2.0) = Fi 0.04 + Fi (-3.96) ∧ |Fi 0.04 - 0.516| < 0.0005 ∧
    |Fi (-3.96) - 0.00004| < 0.00001 ∧ |Fi 0.04 + Fi (-3.96) - 0.516| < 0.0005 := by
  obtain ⟨h1, h2⟩ := moc (by norm_num) (by norm_num) h 9.81 1.960
  have e : ((9.81 - 9.79) / (0.05 / √(25 : ℕ)) : ℝ) = 2.0 := by
    rw [show ((25 : ℕ) : ℝ) = 25 by norm_num, koren25]; norm_num
  rw [e] at h1 h2
  have h3 := Fi_moc
  refine ⟨by rw [h1, h2], by norm_num, ?_, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith [h3.1.1, h3.1.2, h3.2.1, h3.2.2]
example := naloga1_moc mM _ zM

/-- Pomožno: kvantil 0,90.
pomozno -/
theorem kvantil90 : Fi 1.28155 < 0.9 ∧ 0.9 < Fi 1.28165 := by
  have h1 : 0.89 < Fi 1.28155 ∧ Fi 1.28155 < 0.9 := by
    refine Fi_meje 7 _ _ _ ?_ ?_ ?_ ?_ <;> norm_num [Av, Finset.sum_range_succ, Nat.factorial]
  have h2 : 0.9 < Fi 1.28165 ∧ Fi 1.28165 < 0.91 := by
    refine Fi_meje 7 _ _ _ ?_ ?_ ?_ ?_ <;> norm_num [Av, Finset.sum_range_succ, Nat.factorial]
  exact ⟨h1.2, h2.1⟩

/-- Naloga 1 (b): zahteva za Δ (kvantil na štiri decimalke).
izpolnljivo: ročno – D − 1,96 je natančni kvantil 0,90; obstaja, ker je Φ zvezna.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#naloga1-zahteva
besedilo: »$\Phi(\Delta - 1{,}960) = 0{,}90$, torej $\Delta - 1{,}960 = 1{,}2816$ in $\Delta = 3{,}2416$« -/
theorem naloga1_zahteva (D : ℝ) (h : Fi (D - 1.960) = 0.90) : |D - 1.960 - 1.2816| < 0.00005 ∧ (1.960 + 1.2816 : ℝ) = 3.2416 ∧
    |D - 3.2416| < 0.00005 := by
  obtain ⟨h1, h2⟩ := Fi_obrat _ 0.9 1.28155 1.28165 (by rw [h]; norm_num) kvantil90.1 kvantil90.2
  refine ⟨?_, by norm_num, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith

/-- Naloga 1 (b): velikost vzorca.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#naloga1-n
besedilo: »Iz $\Delta = \delta\sqrt n/\sigma$: $n = (\Delta\sigma/\delta)^2 = (3{,}2416 \cdot 0{,}050/0{,}020)^2 \approx 8{,}104^2 \approx 65{,}7$.« -/
theorem naloga1_n (D d σ : ℝ) (hd : 0 < d) (hσ : 0 < σ) (n : ℕ) (h : D = d * √n / σ) : (n : ℝ) = (D * σ / d) ^ 2 ∧
    |(3.2416 * 0.050 / 0.020 : ℝ) - 8.104| < 0.0005 ∧ |(8.104 ^ 2 : ℝ) - 65.7| < 0.05 := by
  refine ⟨?_, by rw [abs_lt]; norm_num, by rw [abs_lt]; norm_num⟩
  rw [h, show d * √n / σ * σ / d = √n by field_simp, Real.sq_sqrt n.cast_nonneg]
example := naloga1_n (0.02 * √(25 : ℕ) / 0.05) 0.02 0.05 (by norm_num) (by norm_num) 25 rfl

/-- Naloga 1: odgovor in splošna formula.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#naloga1-odgovor
besedilo: »Odgovor: (a) moč je okoli $0{,}52$; (b) potrebujemo vsaj $66$ meritev. Formula $n = \left((z_{1-\alpha/2} + z_{1-\beta})\,\sigma/\delta\right)^2$ velja splošno.« -/
theorem naloga1_odgovor : |Fi 0.04 + Fi (-3.96) - 0.52| < 0.005 ∧
    (∀ n : ℕ, ((1.960 + 1.2816) * 0.050 / 0.020 : ℝ) ^ 2 ≤ n ↔ 66 ≤ n) ∧
    ∀ (z1 z2 d σ : ℝ) (n : ℕ), 0 < d → 0 < σ → 0 ≤ z1 + z2 → (z1 + z2 ≤ d * √n / σ ↔ ((z1 + z2) * σ / d) ^ 2 ≤ n) := by
  have h3 := Fi_moc
  refine ⟨by rw [abs_lt]; constructor <;> linarith [h3.1.1, h3.1.2, h3.2.1, h3.2.2], fun n => ⟨fun h => ?_, fun h => ?_⟩,
    fun z1 z2 d σ n hd hσ hz => ?_⟩
  · by_contra hc
    have : (n : ℝ) ≤ 65 := by exact_mod_cast (by omega : n ≤ 65)
    norm_num at h; linarith
  · have : (66 : ℝ) ≤ n := by exact_mod_cast h
    norm_num; linarith
  · have h0 : 0 ≤ (z1 + z2) * σ / d := by positivity
    rw [← Real.sqrt_le_sqrt_iff n.cast_nonneg, Real.sqrt_sq h0, le_div_iff₀ hσ, div_le_iff₀ hd, mul_comm d]
example := naloga1_odgovor.2.2 1.96 1.2816 0.02 0.05 66 (by norm_num) (by norm_num) (by norm_num)

/-! ## Naloga 2 -/

/-- Naloga 2: razrešitev neenakosti na μ.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#naloga2-razresitev
besedilo: »veljata hkrati $\bar X - t_{n-1,\,1-\alpha/2}\,S/\sqrt n \leq \mu$ in $\mu \leq \bar X + t_{n-1,\,1-\alpha/2}\,S/\sqrt n$.« -/
theorem naloga2_razresitev (m μ s t : ℝ) (n : ℕ) (hn : 0 < n) (hs : 0 < s) :
    (-t ≤ (m - μ) / (s / √n) ∧ (m - μ) / (s / √n) ≤ t) ↔ (m - t * (s / √n) ≤ μ ∧ μ ≤ m + t * (s / √n)) := by
  rw [← abs_le]; exact dual m μ _ t (se_poz s hs n hn)
example := naloga2_razresitev 9.79 9.81 0.05 2.064 25 (by norm_num) (by norm_num)

/-- Naloga 2: dualnost.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#naloga2-dualnost
besedilo: »Dualnost: $H_0$ ne zavrnemo, ko $|\bar x - \mu_0|/(s/\sqrt n) \leq t_{n-1,\,1-\alpha/2}$; to je enakovredno $\mu_0 \in [\bar x - t\,s/\sqrt n,\ \bar x + t\,s/\sqrt n]$.« -/
theorem naloga2_dualnost (m μ0 s t : ℝ) (n : ℕ) (hn : 0 < n) (hs : 0 < s) :
    |m - μ0| / (s / √n) ≤ t ↔ μ0 ∈ Icc (m - t * (s / √n)) (m + t * (s / √n)) := by
  have he := se_poz s hs n hn
  rw [mem_Icc, ← dual m μ0 _ t he, abs_div, abs_of_pos he]
example := naloga2_dualnost 9.79 9.81 0.05 2.064 25 (by norm_num) (by norm_num)

/-! ## Naloga 3: parni test -/

/-- Razlike termometrov. -/
noncomputable def razl : Fin 6 → ℝ := ![0.3, 0.1, 0.4, 0.2, 0.5, 0.3]

/-- Naloga 3: povprečje razlik.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#naloga3-povprecje
besedilo: »$\bar d = 1{,}8/6 = 0{,}30\,\mathrm{K}$.« -/
theorem naloga3_povprecje : pov razl = 1.8 / 6 ∧ (1.8 / 6 : ℝ) = 0.30 := by norm_num [pov, razl, Fin.sum_univ_succ]

/-- Pomožno: vsota kvadratov in standardna napaka razlik.
pomozno -/
theorem razl_racun : SK razl = 0.10 ∧ (0.0577 < √(0.10 / 5) / √6 ∧ √(0.10 / 5) / √6 < 0.05774) := by
  refine ⟨by rw [SK, naloga3_povprecje.1]; norm_num [razl, Fin.sum_univ_succ], ?_⟩
  rw [← Real.sqrt_div (by norm_num)]
  exact ⟨Real.lt_sqrt_of_sq_lt (by norm_num), by rw [Real.sqrt_lt' (by norm_num)]; norm_num⟩

/-- Naloga 3: standardni odklon razlik.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#naloga3-s
besedilo: »Kvadrati odmikov: $0$; $0{,}04$; $0{,}01$; $0{,}01$; $0{,}04$; $0$, vsota $0{,}10$; $s_d = \sqrt{0{,}10/5} \approx 0{,}141\,\mathrm{K}$.« -/
theorem naloga3_s : (razl 0 - 0.30) ^ 2 = 0 ∧ (razl 1 - 0.30) ^ 2 = 0.04 ∧ (razl 2 - 0.30) ^ 2 = 0.01 ∧ (razl 3 - 0.30) ^ 2 = 0.01 ∧
    (razl 4 - 0.30) ^ 2 = 0.04 ∧ (razl 5 - 0.30) ^ 2 = 0 ∧ SK razl = 0.10 ∧ |√(SK razl / 5) - 0.141| < 0.0005 := by
  have h1 : 0.1414 < √(0.10 / 5) := Real.lt_sqrt_of_sq_lt (by norm_num)
  have h2 : √(0.10 / 5) < 0.1415 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  rw [razl_racun.1]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, rfl, by rw [abs_lt]; constructor <;> linarith⟩ <;> norm_num [razl]

/-- Pomožno: meje testne statistike razlik.
pomozno -/
theorem t_razl : 5.195 < 0.30 / (√(0.10 / 5) / √6) ∧ 0.30 / (√(0.10 / 5) / √6) < 5.2 := by
  have h := razl_racun.2
  have h0 : 0 < √(0.10 / 5) / √(6 : ℝ) := by linarith
  rw [lt_div_iff₀ h0, div_lt_iff₀ h0]; constructor <;> linarith

/-- Naloga 3: testna statistika.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#naloga3-t
besedilo: »$t = 0{,}30/(0{,}141/\sqrt 6) \approx 0{,}30/0{,}0577 \approx 5{,}20$.« -/
theorem naloga3_t : |√(0.10 / 5) / √6 - 0.0577| < 0.00005 ∧ |(0.30 / 0.0577 : ℝ) - 5.20| < 0.005 ∧
    |0.30 / (√(0.10 / 5) / √6) - 5.20| < 0.005 := by
  have h := razl_racun.2
  have h2 := t_razl
  refine ⟨?_, by rw [abs_lt]; norm_num, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith

/-- Naloga 3: odločitev in interval.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#naloga3-odlocitev
besedilo: »$|t| = 5{,}20 > 2{,}571$: $H_0$ zavrnemo. $95\,\%$ interval za $\mu_d$ je $0{,}30 \pm 2{,}571 \cdot 0{,}0577 \approx 0{,}30 \pm 0{,}15$, torej $[0{,}15; 0{,}45]\,\mathrm{K}$.« -/
theorem naloga3_odlocitev : (5.20 : ℝ) > 2.571 ∧ 2.571 < |0.30 / (√(0.10 / 5) / √6)| ∧ |(2.571 * 0.0577 : ℝ) - 0.15| < 0.005 ∧
    |0.30 - 2.571 * (√(0.10 / 5) / √6) - 0.15| < 0.005 ∧ |0.30 + 2.571 * (√(0.10 / 5) / √6) - 0.45| < 0.005 := by
  have h := razl_racun.2
  have h2 := t_razl
  refine ⟨by norm_num, by rw [abs_of_pos (by linarith)]; linarith, by rw [abs_lt]; norm_num, ?_, ?_⟩ <;> rw [abs_lt] <;>
    constructor <;> linarith

/-! ## Drugače -/

/-- Pet standardnih odklonov (enostranski rep).
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#pet-sigma
besedilo: »pet standardnih odklonov ($p \approx 3 \cdot 10^{-7}$« -/
theorem pet_sigma : |(1 - Fi 5) - 3 * 10⁻¹ ^ 7| < 0.5 * 10⁻¹ ^ 7 := by
  have h : 1 - 0.00000029 < Fi 5 ∧ Fi 5 < 1 - 0.00000028 := by
    refine Fi_meje 25 _ _ _ ?_ ?_ ?_ ?_ <;> norm_num [Av, Finset.sum_range_succ, Nat.factorial]
  rw [abs_lt]; constructor <;> norm_num <;> linarith

/-- Meritve upora. -/
noncomputable def upor : Fin 5 → ℝ := ![99.6, 100.4, 100.1, 99.8, 100.6]

/-- Upor: povprečje.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#upor-povprecje
besedilo: »**Povprečje:** vsota je $500{,}5\,\Omega$, $\bar x = 500{,}5/5 = 100{,}1\,\Omega$.« -/
theorem upor_povprecje : ∑ i, upor i = 500.5 ∧ pov upor = 500.5 / 5 ∧ (500.5 / 5 : ℝ) = 100.1 := by
  have h1 : ∑ i, upor i = 500.5 := by norm_num [upor, Fin.sum_univ_succ]
  exact ⟨h1, by rw [pov, h1]; norm_num, by norm_num⟩

/-- Upor: odmiki.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#upor-odmiki
besedilo: »**Odmiki od povprečja:** $-0{,}5$; $0{,}3$; $0$; $-0{,}3$; $0{,}5$; kvadrati $0{,}25$; $0{,}09$; $0$; $0{,}09$; $0{,}25$, vsota $0{,}68$.« -/
theorem upor_odmiki : upor 0 - 100.1 = -0.5 ∧ upor 1 - 100.1 = 0.3 ∧ upor 2 - 100.1 = 0 ∧ upor 3 - 100.1 = -0.3 ∧
    upor 4 - 100.1 = 0.5 ∧ ((-0.5) ^ 2 : ℝ) = 0.25 ∧ (0.3 ^ 2 : ℝ) = 0.09 ∧ (0 ^ 2 : ℝ) = 0 ∧ ((-0.3) ^ 2 : ℝ) = 0.09 ∧
    (0.5 ^ 2 : ℝ) = 0.25 ∧ SK upor = 0.68 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, ?_⟩
  all_goals first | (rw [SK, upor_povprecje.2.1]; norm_num [upor, Fin.sum_univ_succ]) | norm_num [upor]

/-- Pomožno: meje za s in standardno napako.
pomozno -/
theorem upor_s : (0.4123 < √0.17 ∧ √0.17 < 0.4124) ∧ 0.18439 < √0.17 / √5 ∧ √0.17 / √5 < 0.1844 := by
  refine ⟨⟨Real.lt_sqrt_of_sq_lt (by norm_num), by rw [Real.sqrt_lt' (by norm_num)]; norm_num⟩, ?_⟩
  rw [← Real.sqrt_div (by norm_num)]
  exact ⟨Real.lt_sqrt_of_sq_lt (by norm_num), by rw [Real.sqrt_lt' (by norm_num)]; norm_num⟩

/-- Upor: standardni odklon.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#upor-odklon
besedilo: »**Standardni odklon:** $s = \sqrt{0{,}68/4} = \sqrt{0{,}17} \approx 0{,}412\,\Omega$.« -/
theorem upor_odklon : √(SK upor / 4) = √(0.68 / 4) ∧ √(0.68 / 4) = √0.17 ∧ |√0.17 - 0.412| < 0.0005 := by
  have h := upor_s
  refine ⟨by rw [upor_odmiki.2.2.2.2.2.2.2.2.2.2], by norm_num, by rw [abs_lt]; constructor <;> linarith [h.1.1, h.1.2]⟩

/-- Upor: standardna napaka.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#upor-napaka
besedilo: »**Standardna napaka:** $s/\sqrt 5 \approx 0{,}412/2{,}236 \approx 0{,}184\,\Omega$.« -/
theorem upor_napaka : |√5 - 2.236| < 0.0005 ∧ |(0.412 / 2.236 : ℝ) - 0.184| < 0.0005 ∧ |√0.17 / √5 - 0.184| < 0.0005 := by
  have h := upor_s
  have h1 : 2.236 < √5 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have h2 : √5 < 2.2361 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  refine ⟨?_, by rw [abs_lt]; norm_num, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith [h.2.1, h.2.2]

/-- Upor: testna statistika.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#upor-t
besedilo: »**Testna statistika:** $t = (100{,}1 - 100{,}0)/0{,}184 \approx 0{,}54$.« -/
theorem upor_t : |((100.1 - 100.0) / 0.184 : ℝ) - 0.54| < 0.005 ∧ |(pov upor - 100.0) / (√0.17 / √5) - 0.54| < 0.005 := by
  have h := upor_s.2
  have h0 : 0 < √0.17 / √(5 : ℝ) := by linarith
  refine ⟨by rw [abs_lt]; norm_num, ?_⟩
  rw [upor_povprecje.2.1, abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ h0, div_lt_iff₀ h0]
  constructor <;> linarith

/-- Upor: odločitev.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#upor-odlocitev
besedilo: »**Odločitev:** $|t| = 0{,}54 < 2{,}776$, $H_0$ ne zavrnemo.« -/
theorem upor_odlocitev : (0.54 : ℝ) < 2.776 ∧ ¬2.776 < |(pov upor - 100.0) / (√0.17 / √5)| := by
  have h := abs_lt.mp upor_t.2
  refine ⟨by norm_num, ?_⟩
  rw [not_lt, abs_le]; constructor <;> linarith [h.1, h.2]

/-- Upor: interval.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#upor-interval
besedilo: »**Interval:** $100{,}1 \pm 2{,}776 \cdot 0{,}184 \approx 100{,}1 \pm 0{,}51$, torej $[99{,}59; 100{,}61]\,\Omega$; vsebuje $100{,}0$, kar se ujema z odločitvijo.« -/
theorem upor_interval : |(2.776 * 0.184 : ℝ) - 0.51| < 0.005 ∧ |pov upor - 2.776 * (√0.17 / √5) - 99.59| < 0.005 ∧
    |pov upor + 2.776 * (√0.17 / √5) - 100.61| < 0.005 ∧
    pov upor - 2.776 * (√0.17 / √5) ≤ 100.0 ∧ 100.0 ≤ pov upor + 2.776 * (√0.17 / √5) := by
  have h := upor_s.2
  rw [upor_povprecje.2.1]
  refine ⟨by rw [abs_lt]; norm_num, by rw [abs_lt]; constructor <;> linarith, by rw [abs_lt]; constructor <;> linarith,
    by linarith, by linarith⟩

/-- Upor: odstopanje 0,4 Ω je okoli 2,2 standardne napake.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#upor-pomen
besedilo: »to je le okoli $2{,}2$ standardne napake, manj od kritične vrednosti $2{,}776$« -/
theorem upor_pomen : |0.4 / (√0.17 / √5) - 2.2| < 0.05 ∧ 0.4 / (√0.17 / √5) < 2.776 := by
  have h := upor_s.2
  have h0 : 0 < √0.17 / √(5 : ℝ) := by linarith
  have h1 : 2.16 < 0.4 / (√0.17 / √5) := by rw [lt_div_iff₀ h0]; linarith
  have h2 : 0.4 / (√0.17 / √5) < 2.18 := by rw [div_lt_iff₀ h0]; linarith
  exact ⟨by rw [abs_lt]; constructor <;> linarith, by linarith⟩

/-! ## Preveri se -/

/-- Kviz 2: standardna napaka namesto deljenja z n.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#kviz-deljenje
besedilo: »standardna napaka je $4{,}0/4 = 1{,}0$, ne $0{,}25$.« -/
theorem kviz_deljenje : (4.0 / √16 : ℝ) = 4.0 / 4 ∧ (4.0 / 4 : ℝ) = 1.0 ∧ (4.0 / 16 : ℝ) = 0.25 ∧ (4.0 / √16 : ℝ) ≠ 0.25 := by
  rw [show √(16 : ℝ) = 4 by rw [show (16 : ℝ) = 4 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]]; norm_num

/-- Kviz 2: interval.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#kviz-interval
besedilo: »$\sigma/\sqrt n = 4{,}0/4 = 1{,}0$; $1{,}96 \cdot 1{,}0 = 1{,}96$; interval $50{,}0 \pm 1{,}96$.« -/
theorem kviz_interval : (4.0 / √16 : ℝ) = 4.0 / 4 ∧ (4.0 / 4 : ℝ) = 1.0 ∧ (1.96 * 1.0 : ℝ) = 1.96 ∧ (50.0 - 1.96 : ℝ) = 48.04 ∧
    (50.0 + 1.96 : ℝ) = 51.96 := by
  rw [show √(16 : ℝ) = 4 by rw [show (16 : ℝ) = 4 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]]; norm_num

/-- Pomožno: štirikrat več meritev razpolovi standardno napako.
pomozno -/
theorem polovica (σ : ℝ) (n : ℕ) : σ / √((4 * n : ℕ) : ℝ) = σ / √n / 2 := by
  push_cast
  rw [Real.sqrt_mul (by norm_num), show √(4 : ℝ) = 2 by rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]]
  ring

/-- Kviz 3: širina je sorazmerna z 1/√n.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#kviz-sirina
besedilo: »Širina je sorazmerna z $1/\sqrt n$; štirikrat več meritev da dvakrat ožji interval.« -/
theorem kviz_sirina (z σ : ℝ) (n : ℕ) : 2 * (z * (σ / √n)) = 2 * z * σ * (1 / √n) ∧
    2 * (z * (σ / √((4 * n : ℕ) : ℝ))) = 2 * (z * (σ / √n)) / 2 := ⟨by ring, by rw [polovica]; ring⟩

/-- Kviz 3: standardna napaka se razpolovi.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#kviz-polovica
besedilo: »Standardna napaka $\sigma/\sqrt n$ se razpolovi, zato je interval pol ožji« -/
theorem kviz_polovica (z σ : ℝ) : σ / √(100 : ℕ) = σ / √(25 : ℕ) / 2 ∧ 2 * (z * (σ / √(100 : ℕ))) = 2 * (z * (σ / √(25 : ℕ))) / 2 := by
  have h : σ / √(100 : ℕ) = σ / √(25 : ℕ) / 2 := polovica σ 25
  exact ⟨h, by rw [h]; ring⟩

/-- Kviz 4: korak 1 je pravilen.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#kviz-korak1
besedilo: »$s/\sqrt n = 0{,}267/2{,}828 \approx 0{,}0944$ je pravilno.« -/
theorem kviz_korak1 : |√8 - 2.828| < 0.0005 ∧ |(0.267 / 2.828 : ℝ) - 0.0944| < 0.00005 ∧ |0.267 / √8 - 0.0944| < 0.00005 := by
  have h1 : 2.8284 < √8 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have h2 : √8 < 2.8285 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  have h0 : 0 < √(8 : ℝ) := by linarith
  refine ⟨by rw [abs_lt]; constructor <;> linarith, by rw [abs_lt]; norm_num, ?_⟩
  rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ h0, div_lt_iff₀ h0]; constructor <;> linarith

/-- Kviz 4: pravilni interval in preozki interval.
trditev: UNI-ULFKKT-STATVAR/statisticno-sklepanje#kviz-pravilni
besedilo: »Pravilni interval je $25{,}04 \pm 0{,}223$; z $z$ je preozek.« -/
theorem kviz_pravilni : |2.365 * (0.267 / √8) - 0.223| < 0.0005 ∧ 1.96 * (0.267 / √8) < 2.365 * (0.267 / √8) := by
  have h := abs_lt.mp kviz_korak1.2.2
  exact ⟨by rw [abs_lt]; constructor <;> linarith [h.1, h.2], by linarith [h.1]⟩

end Evklid.Lekcije.UNI_ULFKKT_STATVAR.StatisticnoSklepanje
