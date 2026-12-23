/-
vir: content/lessons/UNI-ULFKKT-MAT/verjetnost-in-statistika.md
sha256: 0ba44522ec10e8cd8d552b4a9fb929c98dc5fbf68a641c23d094be3170e552ec
Model: `P` je verjetnostna mera, dogodki so merljive množice, `pog P A B` je P(A | B). Pričakovana vrednost je integral `∫ X dP`,
varianca Mathlibova `Var[X; P]`. `Zvezna P X f` je zvezna slučajna spremenljivka z gostoto f, `fnor μ σ` gostota normalne
porazdelitve, Φ je `Fi` (integral gostote). Pri binomski je izid zaporedje n poskusov `Fin n → Bool` z verjetnostjo, ki je produkt
verjetnosti posameznih poskusov; `Pbin n p k` = P(X = k), `Pvsaj n p m` = P(X ≥ m). Poissonova je Mathlibova `poissonMeasure`.
`Vzorec P X μ v` so neodvisne X_i z E = μ, D = v. Podatki so vektorji, `pov` je povprečje, `SK` vsota kvadratov odmikov, `Sxy`
mešana vsota, `koef` naklon, `zac` začetna vrednost, `rr` korelacijski koeficient. Enote so izpuščene, odstotki so deleži.
Približki imajo mejo polovice zadnjega mesta (ali manjšo), razen kjer izrek pove drugače.
Stolpci: »nagnjena v levo« pomeni negativen tretji centralni moment. »Pri r ≈ 0 linearne povezave ni« je dokazano za r = 0.
Ni v Leanu: definicije pojmov, zgledi iz vsakdana, risbe in navodila; pogoji uporabe porazdelitev; mediana in razpon; formula
E(X) = ∫ x f(x) dx za zvezno spremenljivko ter E(Z) = 0 in D(Z) = 1 za standardizirano Z; splošni Moivre-Laplaceov približek in pravilo
np(1 − p) > 9; Studentova porazdelitev in t₄ = 2,78; »korelacija ni vzročnost«; aksiomi Kolmogorova so vgrajeni v pojem mere.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFKKT_MAT.VerjetnostInStatistika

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

/-- Pomožno: tabelirane vrednosti Φ, dokazane z mejami.
pomozno -/
theorem Fi_1 : 0.8413 < Fi 1 ∧ Fi 1 < 0.8414 := by
  refine Fi_meje 5 _ _ _ ?_ ?_ ?_ ?_ <;> norm_num [Av, Finset.sum_range_succ, Nat.factorial]

/-- Pomožno: Φ(2).
pomozno -/
theorem Fi_2 : 0.97724 < Fi 2 ∧ Fi 2 < 0.97726 := by
  refine Fi_meje 8 _ _ _ ?_ ?_ ?_ ?_ <;> norm_num [Av, Finset.sum_range_succ, Nat.factorial]

/-- Pomožno: Φ(3).
pomozno -/
theorem Fi_3 : 0.99864 < Fi 3 ∧ Fi 3 < 0.99866 := by
  refine Fi_meje 13 _ _ _ ?_ ?_ ?_ ?_ <;> norm_num [Av, Finset.sum_range_succ, Nat.factorial]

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

/-- Pomožno: P(a < X < b) = P(a < X ≤ b).
pomozno -/
theorem Zvezna.strogo2 {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {X : Ω → ℝ}
    {f : ℝ → ℝ} (h : Zvezna P X f) (a b : ℝ) : P.real {ω | a < X ω ∧ X ω < b} = P.real {ω | a < X ω ∧ X ω ≤ b} := by
  refine le_antisymm (measureReal_mono fun ω hω => ⟨hω.1, hω.2.le⟩) ?_
  have s : {ω | a < X ω ∧ X ω ≤ b} ⊆ {ω | a < X ω ∧ X ω < b} ∪ {ω | X ω = b} := fun ω hω =>
    (lt_or_eq_of_le hω.2).imp (fun k => ⟨hω.1, k⟩) id
  have := (measureReal_mono s).trans (measureReal_union_le (μ := P) _ _)
  rwa [(h.tocka b).2.2, add_zero] at this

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

/-- Verjetnost izida ω v n neodvisnih poskusih: uspeh (true) ima verjetnost p, neuspeh 1 − p. -/
def utez (n : ℕ) (p : ℝ) (ω : Fin n → Bool) : ℝ := ∏ i, if ω i then p else 1 - p

/-- Število uspehov. -/
def uspehi {n : ℕ} (ω : Fin n → Bool) : ℕ := (Finset.univ.filter fun i => ω i = true).card

/-- Verjetnost dogodka A v Bernoullijevem zaporedju. -/
noncomputable def Pz (n : ℕ) (p : ℝ) (A : Finset (Fin n → Bool)) : ℝ := ∑ ω ∈ A, utez n p ω

/-- P(X = k) za X ~ Bin(n, p), število uspehov. -/
noncomputable def Pbin (n : ℕ) (p : ℝ) (k : ℕ) : ℝ := Pz n p (Finset.univ.filter fun ω => uspehi ω = k)

/-- P(X ≥ m) za X ~ Bin(n, p). -/
noncomputable def Pvsaj (n : ℕ) (p : ℝ) (m : ℕ) : ℝ := Pz n p (Finset.univ.filter fun ω => m ≤ uspehi ω)

/-- Pomožno: vrstni red s k uspehi ima verjetnost p^k (1 − p)^(n − k).
pomozno -/
theorem utez_eq (n : ℕ) (p : ℝ) (ω : Fin n → Bool) : utez n p ω = p ^ uspehi ω * (1 - p) ^ (n - uspehi ω) := by
  rw [utez, Finset.prod_ite, Finset.prod_const, Finset.prod_const, uspehi]
  congr 2
  have := Finset.card_filter_add_card_filter_not (s := (Finset.univ : Finset (Fin n))) (p := fun i => ω i = true)
  rw [Finset.card_univ, Fintype.card_fin] at this
  omega

/-- Pomožno: vrstnih redov s k uspehi je C(n, k).
pomozno -/
theorem st_vrstnih (n k : ℕ) : (Finset.univ.filter fun ω : Fin n → Bool => uspehi ω = k).card = n.choose k := by
  have h : (Finset.powersetCard k (Finset.univ : Finset (Fin n))).card = n.choose k := by
    rw [Finset.card_powersetCard, Finset.card_univ, Fintype.card_fin]
  rw [← h]
  refine Finset.card_bij' (fun ω _ => Finset.univ.filter fun i => ω i = true) (fun s _ i => decide (i ∈ s)) ?_ ?_ ?_ ?_
  · intro ω hω; exact Finset.mem_powersetCard.mpr ⟨Finset.subset_univ _, (Finset.mem_filter.mp hω).2⟩
  · intro s hs; exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, by simpa [uspehi] using (Finset.mem_powersetCard.mp hs).2⟩
  · intro ω _; ext i; simp
  · intro s _; ext i; simp

/-- Pomožno: binomska formula.
pomozno -/
theorem bin (n k : ℕ) (p : ℝ) : Pbin n p k = n.choose k * p ^ k * (1 - p) ^ (n - k) := by
  rw [Pbin, Pz, Finset.sum_congr rfl (g := fun _ => p ^ k * (1 - p) ^ (n - k)), Finset.sum_const, st_vrstnih,
    nsmul_eq_mul, mul_assoc]
  intro ω hω
  rw [utez_eq, (Finset.mem_filter.mp hω).2]

/-- Pomožno: vsota po številu uspehov.
pomozno -/
theorem uspehi_le {n : ℕ} (ω : Fin n → Bool) : uspehi ω ≤ n := by
  have := Finset.card_filter_le (Finset.univ : Finset (Fin n)) (fun i => ω i = true)
  rwa [Finset.card_univ, Fintype.card_fin] at this

/-- Pomožno: P(X ≥ m) je vsota verjetnosti od m do n.
pomozno -/
theorem vsaj (n m : ℕ) (p : ℝ) : Pvsaj n p m = ∑ k ∈ Finset.Icc m n, Pbin n p k := by
  rw [Pvsaj, Pz, ← Finset.sum_fiberwise_of_maps_to (t := Finset.Icc m n) (g := uspehi)]
  · refine Finset.sum_congr rfl fun k hk => ?_
    rw [Pbin, Pz, Finset.filter_filter]
    refine Finset.sum_congr ?_ fun _ _ => rfl
    ext ω
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_Icc] at hk ⊢
    omega
  · intro ω hω
    exact Finset.mem_Icc.mpr ⟨(Finset.mem_filter.mp hω).2, uspehi_le ω⟩

/-- Pomožno: vse verjetnosti dajo 1.
pomozno -/
theorem bin_vsota (n : ℕ) (p : ℝ) : ∑ k ∈ Finset.range (n + 1), (n.choose k : ℝ) * p ^ k * (1 - p) ^ (n - k) =
    (p + (1 - p)) ^ n ∧ (p + (1 - p)) ^ n = 1 := by
  constructor
  · rw [add_pow]; exact Finset.sum_congr rfl fun k _ => by ring
  · rw [add_sub_cancel, one_pow]

/-- Pomožno: komplement, P(X ≥ m) = 1 − vsota manjših.
pomozno -/
theorem vsaj_kompl (n m : ℕ) (p : ℝ) (hm : m ≤ n + 1) : Pvsaj n p m = 1 - ∑ k ∈ Finset.range m, Pbin n p k := by
  have h := (bin_vsota n p).1.trans (bin_vsota n p).2
  simp_rw [← bin] at h
  rw [vsaj, ← h, ← Finset.sum_range_add_sum_Ico _ hm]
  have : Finset.Icc m n = Finset.Ico m (n + 1) := by
    ext x; rw [Finset.mem_Icc, Finset.mem_Ico, Nat.lt_succ_iff]
  rw [this, add_sub_cancel_left]

/-- Pomožno: E(X) = np in D(X) = np(1 − p) za Bin(n, p).
pomozno -/
theorem bin_ED (n : ℕ) (p : ℝ) : ∑ k ∈ Finset.range (n + 1), (k : ℝ) * Pbin n p k = n * p ∧
    ∑ k ∈ Finset.range (n + 1), ((k : ℝ) - n * p) ^ 2 * Pbin n p k = n * p * (1 - p) := by
  have h1 := congrArg (Polynomial.eval p) (bernsteinPolynomial.sum_smul ℝ n)
  have h2 := congrArg (Polynomial.eval p) (bernsteinPolynomial.variance ℝ n)
  simp only [Polynomial.eval_finsetSum, bernsteinPolynomial, nsmul_eq_mul, Polynomial.eval_mul, Polynomial.eval_pow,
    Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_one, Polynomial.eval_natCast] at h1 h2
  simp_rw [bin]
  refine ⟨h1, Eq.trans (Finset.sum_congr rfl fun k _ => ?_) h2⟩
  ring

/-- Mera, na kateri je identiteta standardno normalna, za zglede. -/
noncomputable def mS : Measure ℝ := mera (fnor 0 1)
instance : IsProbabilityMeasure mS := mera_verj _ (fun x => (fnor_poz 0 1 one_pos x).le) (fnor_vsota 0 1 one_pos)
/-- Pomožno: priča za standardno normalno spremenljivko.
pomozno -/
theorem zS : Zvezna mS (fun x => x) (fnor 0 1) := mera_zvezna _ (fun x => (fnor_poz 0 1 one_pos x).le) (fnor_vsota 0 1 one_pos)

/-- Pomožno: iz standardne normalne dobimo vsako normalno.
pomozno -/
theorem zN (μ σ : ℝ) (hσ : 0 < σ) : Zvezna mS (fun x => μ + σ * x) (fnor μ σ) := by
  refine ⟨by fun_prop, fun x => (fnor_poz μ σ hσ x).le, fnor_vsota μ σ hσ, fun x => ?_⟩
  have e : {ω : ℝ | μ + σ * ω ≤ x} = {ω | ω ≤ (x - μ) / σ} := by
    ext ω; simp only [mem_ofPred_eq]; rw [le_div_iff₀ hσ]; constructor <;> intro h <;> linarith
  rw [uvedba μ σ hσ, F, e]; exact zS.porazdelitvena _

/-- Pomožno: vzorec s poljubnima μ in σ.
pomozno -/
theorem vPs (n : ℕ) (μ σ : ℝ) : Vzorec (mP n) (fun i ω => μ + σ * ω i) μ (σ ^ 2) := by
  have h := vP n
  have hi : ∀ i : Fin n, Integrable (fun ω : Fin n → ℝ => ω i) (mP n) := fun i => (h.kvadrat i).integrable one_le_two
  refine ⟨h.neodvisne.comp (fun _ x => μ + σ * x) fun _ => by fun_prop, fun i => (memLp_const μ).add ((h.kvadrat i).const_mul σ),
    fun i => ?_, fun i => ?_⟩
  · rw [integral_add (integrable_const μ) ((hi i).const_mul σ), integral_const_mul, h.pricakovana i]; simp
  · have e : (fun ω : Fin n → ℝ => μ + σ * ω i) = fun ω => σ * ω i + μ := by ext ω; ring
    rw [e, variance_add_const ((h.kvadrat i).const_mul σ).aestronglyMeasurable, variance_const_mul, h.disperzija i, mul_one]

/-! ## Verjetnost -/

/-- Nasprotni dogodek.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#nasprotni
besedilo: »Iz tega sledi $P(\bar A) = 1 - P(A)$ za nasprotni dogodek (ker sta $A$ in $\bar A$ nezdružljiva in $A \cup \bar A = \Omega$)« -/
theorem nasprotni {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (A : Set Ω) (hA : MeasurableSet A) :
    P.real Aᶜ = 1 - P.real A ∧ Disjoint A Aᶜ ∧ A ∪ Aᶜ = univ :=
  ⟨probReal_compl_eq_one_sub hA, disjoint_compl_right, union_compl_self A⟩
example := nasprotni mS (Iic 0) measurableSet_Iic

/-- Pomožno: razčlenitev unije.
pomozno -/
theorem unija_dokaz {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (A B : Set Ω)
    (hA : MeasurableSet A) (hB : MeasurableSet B) : P.real (A ∪ B) = P.real A + P.real (B \ A) ∧
    P.real B = P.real (A ∩ B) + P.real (B \ A) := by
  constructor
  · rw [← measureReal_union disjoint_sdiff_right (hB.diff hA), union_sdiff_self]
  · rw [← measureReal_union (disjoint_sdiff_right.mono_left inter_subset_left) (hB.diff hA)]
    congr 1; ext x; simp only [mem_union, mem_inter_iff, Set.mem_sdiff]; tauto

/-- Verjetnost unije.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#unija
besedilo: »$$P(A \cup B) = P(A) + P(B) - P(A \cap B).$$« -/
theorem unija {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (A B : Set Ω)
    (hA : MeasurableSet A) (hB : MeasurableSet B) : P.real (A ∪ B) = P.real A + P.real B - P.real (A ∩ B) := by
  have h := unija_dokaz P A B hA hB; linarith [h.1, h.2]
example := unija mS (Iic 0) (Iic 1) measurableSet_Iic measurableSet_Iic

/-- Dokaz formule za unijo.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#unija-dokaz
besedilo: »*Dokaz:* $A \cup B$ je unija nezdružljivih dogodkov $A$ in $B \setminus A$, dogodek $B$ pa unija nezdružljivih $A \cap B$ in $B \setminus A$; zato je $P(A \cup B) = P(A) + P(B \setminus A) = P(A) + P(B) - P(A \cap B)$.« -/
theorem unija_koraki {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (A B : Set Ω)
    (hA : MeasurableSet A) (hB : MeasurableSet B) : A ∪ B = A ∪ (B \ A) ∧ Disjoint A (B \ A) ∧ B = (A ∩ B) ∪ (B \ A) ∧
    Disjoint (A ∩ B) (B \ A) ∧ P.real (A ∪ B) = P.real A + P.real (B \ A) ∧
    P.real A + P.real (B \ A) = P.real A + P.real B - P.real (A ∩ B) := by
  have h := unija_dokaz P A B hA hB
  refine ⟨union_sdiff_self.symm, disjoint_sdiff_right, ?_, disjoint_sdiff_right.mono_left inter_subset_left, h.1, by linarith [h.2]⟩
  ext x; simp only [mem_union, mem_inter_iff, Set.mem_sdiff]; tauto
example := unija_koraki mS (Iic 0) (Iic 1) measurableSet_Iic measurableSet_Iic

/-- Neodvisnost in pogojna verjetnost.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#neodvisnost
besedilo: »Če je $P(B) > 0$, je **pogojna verjetnost** $P(A \mid B) = \frac{P(A \cap B)}{P(B)}$. Dogodka sta **neodvisna**, če je $P(A \cap B) = P(A)\,P(B)$; pri $P(B) > 0$ je to isto kot $P(A \mid B) = P(A)$« -/
theorem neodvisnost {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (A B : Set Ω)
    (hB : MeasurableSet B) (h : 0 < P.real B) : pog P A B = P.real (A ∩ B) / P.real B ∧
    (P.real (A ∩ B) = P.real A * P.real B ↔ pog P A B = P.real A) := by
  have h1 := pog_def P A B hB
  exact ⟨h1, by rw [h1, div_eq_iff h.ne']⟩
example := neodvisnost mS (Iic 0) univ MeasurableSet.univ (by rw [probReal_univ]; exact one_pos)

/-! ## Slučajne spremenljivke -/

/-- Verjetnost intervala je ploščina pod gostoto.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#zvezna-interval
besedilo: »Je **zvezna**, če jo opiše **gostota** $f(x) \ge 0$ z $\int_{-\infty}^{\infty} f(x)\,dx = 1$; tedaj je $P(a \le X \le b) = \int_a^b f(x)\,dx$« -/
theorem zvezna_interval {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : Ω → ℝ) (f : ℝ → ℝ)
    (h : Zvezna P X f) (a b : ℝ) (hab : a ≤ b) : (∀ x, 0 ≤ f x) ∧ ∫ x, f x = 1 ∧
    P.real {ω | a ≤ X ω ∧ X ω ≤ b} = ∫ x in a..b, f x := ⟨h.nenegativna, h.vsota, h.zaprt a b hab⟩
example := zvezna_interval mS (fun x => x) (fnor 0 1) zS 0 1 zero_le_one

/-- Pomožno: varianca je E(X²) − μ².
pomozno -/
theorem D_formula {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {X : Ω → ℝ} (hX : MemLp X 2 P) :
    ∫ ω, (X ω - ∫ w, X w ∂P) ^ 2 ∂P = Var[X; P] ∧ Var[X; P] = ∫ ω, X ω ^ 2 ∂P - (∫ ω, X ω ∂P) ^ 2 :=
  ⟨E_odmik hX rfl, variance_eq_sub hX⟩

/-- Varianca.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#varianca
besedilo: »$$D(X) = \sigma^2 = E\big((X - \mu)^2\big) = E(X^2) - \mu^2, \qquad \sigma = \sqrt{D(X)}.$$« -/
theorem varianca {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : Ω → ℝ) (hX : MemLp X 2 P) (μ : ℝ)
    (hμ : ∫ ω, X ω ∂P = μ) : Var[X; P] = ∫ ω, (X ω - μ) ^ 2 ∂P ∧ ∫ ω, (X ω - μ) ^ 2 ∂P = ∫ ω, X ω ^ 2 ∂P - μ ^ 2 := by
  have h := D_formula hX
  rw [hμ] at h; exact ⟨h.1.symm, h.1.trans h.2⟩
example := varianca (mP 1) (fun ω => ω 0) ((vP 1).kvadrat 0) 0 ((vP 1).pricakovana 0)

/-- Pomožno: varianca linearne preslikave.
pomozno -/
theorem D_lin {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {X : Ω → ℝ} (hX : MemLp X 2 P) (a b : ℝ) :
    Var[fun ω => a * X ω + b; P] = a ^ 2 * Var[X; P] := by
  rw [variance_add_const (hX.const_mul a).aestronglyMeasurable, variance_const_mul]

/-- Linearnost, formula za varianco, D(aX + b) in vsota neodvisnih.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#linearnost
besedilo: »Pričakovana vrednost je linearna, $E(aX + b) = aE(X) + b$, zato je $E\big((X - \mu)^2\big) = E(X^2) - 2\mu E(X) + \mu^2 = E(X^2) - \mu^2$. Podobno sledi $D(aX + b) = a^2 D(X)$; za **neodvisni** $X$ in $Y$ velja še $D(X + Y) = D(X) + D(Y)$« -/
theorem linearnost {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X Y : Ω → ℝ) (hX : MemLp X 2 P)
    (hY : MemLp Y 2 P) (μ : ℝ) (hμ : ∫ ω, X ω ∂P = μ) (a b : ℝ) : ∫ ω, (a * X ω + b) ∂P = a * ∫ ω, X ω ∂P + b ∧
    ∫ ω, (X ω - μ) ^ 2 ∂P = ∫ ω, X ω ^ 2 ∂P - 2 * μ * ∫ ω, X ω ∂P + μ ^ 2 ∧
    ∫ ω, X ω ^ 2 ∂P - 2 * μ * ∫ ω, X ω ∂P + μ ^ 2 = ∫ ω, X ω ^ 2 ∂P - μ ^ 2 ∧
    Var[fun ω => a * X ω + b; P] = a ^ 2 * Var[X; P] ∧ (IndepFun X Y P → Var[X + Y; P] = Var[X; P] + Var[Y; P]) := by
  have h := (varianca P X hX μ hμ).2
  refine ⟨?_, by rw [h, hμ]; ring, by rw [hμ]; ring, D_lin hX a b, fun hi => IndepFun.variance_add hX hY hi⟩
  rw [integral_add ((hX.integrable one_le_two).const_mul a) (integrable_const b), integral_const_mul]; simp
example := linearnost (mP 2) (fun ω => ω 0) (fun ω => ω 1) ((vP 2).kvadrat 0) ((vP 2).kvadrat 1) 0 ((vP 2).pricakovana 0) 3 4

/-- Temperatura: σ(aX + b) = |a| σ.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#temperatura
besedilo: »Iz $D(aX + b) = a^2 D(X)$ sledi $\sigma(aX + b) = |a|\,\sigma$. Premik $b$ razpršenosti ne spremeni: v kelvinih je $\sigma = 2\,\mathrm{K}$. Faktor $1{,}8$ jo raztegne: $\sigma = 3{,}6\,^\circ\mathrm{F}$.« -/
theorem temperatura {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : Ω → ℝ) (hX : MemLp X 2 P)
    (hs : √(Var[X; P]) = 2) : (∀ a b : ℝ, √(Var[fun ω => a * X ω + b; P]) = |a| * √(Var[X; P])) ∧
    √(Var[fun ω => X ω + 273.15; P]) = 2 ∧ √(Var[fun ω => 1.8 * X ω + 32; P]) = 3.6 := by
  have h : ∀ a b : ℝ, √(Var[fun ω => a * X ω + b; P]) = |a| * √(Var[X; P]) := fun a b => by
    rw [D_lin hX, Real.sqrt_mul (sq_nonneg a), Real.sqrt_sq_eq_abs]
  refine ⟨h, by rw [variance_add_const hX.aestronglyMeasurable, hs], by rw [h, hs]; norm_num [abs_of_pos]⟩
example := temperatura (mP 1) (fun ω => 0 + 2 * ω 0) ((vPs 1 0 2).kvadrat 0) (by
  rw [(vPs 1 0 2).disperzija 0, Real.sqrt_sq (by norm_num)])

/-! ## Porazdelitve -/

/-- Binomska porazdelitev.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#binomska
besedilo: »$$P(X = k) = \binom{n}{k} p^k (1 - p)^{n - k}, \qquad E(X) = np, \qquad \sigma^2 = np(1 - p).$$« -/
theorem binomska (n : ℕ) (p : ℝ) : (∀ k, Pbin n p k = n.choose k * p ^ k * (1 - p) ^ (n - k)) ∧
    ∑ k ∈ Finset.range (n + 1), (k : ℝ) * Pbin n p k = n * p ∧
    ∑ k ∈ Finset.range (n + 1), ((k : ℝ) - n * p) ^ 2 * Pbin n p k = n * p * (1 - p) := ⟨fun k => bin n k p, bin_ED n p⟩

/-- Zakaj binomski koeficient.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#binomska-zakaj
besedilo: »Vsako zaporedje izidov s $k$ uspehi ima zaradi neodvisnosti verjetnost $p^k(1 - p)^{n - k}$, takih zaporedij pa je $\binom{n}{k}$ (izberemo mesta uspehov).« -/
theorem binomska_zakaj (n k : ℕ) (p : ℝ) : (∀ ω : Fin n → Bool, uspehi ω = k → utez n p ω = p ^ k * (1 - p) ^ (n - k)) ∧
    (Finset.univ.filter fun ω : Fin n → Bool => uspehi ω = k).card = n.choose k :=
  ⟨fun ω h => by rw [utez_eq, h], st_vrstnih n k⟩
example := (binomska_zakaj 2 2 0.5).1 (fun _ => true) (by rw [uspehi]; simp)

/-- Poissonova verjetnost λ^k e^(−λ)/k!. -/
noncomputable def qP (l : ℝ) (k : ℕ) : ℝ := l ^ k * Real.exp (-l) / k !

/-- Pomožno: vsota vseh verjetnosti je 1.
pomozno -/
theorem qP_1 (l : ℝ) : HasSum (qP l) 1 := by
  have h := (NormedSpace.expSeries_div_hasSum_exp l).mul_right (Real.exp (-l))
  rw [← Real.exp_eq_exp_ℝ, ← Real.exp_add, add_neg_cancel, Real.exp_zero] at h
  have e : qP l = fun n => l ^ n / (n ! : ℝ) * Real.exp (-l) := by ext n; rw [qP]; ring
  rw [e]; exact h

/-- Pomožno: k q(k) = λ q(k − 1).
pomozno -/
theorem qP_korak (l : ℝ) (k : ℕ) : ((k : ℝ) + 1) * qP l (k + 1) = l * qP l k := by
  have : (k ! : ℝ) ≠ 0 := by positivity
  have h2 : (k : ℝ) + 1 ≠ 0 := by positivity
  rw [qP, qP, Nat.factorial_succ]; push_cast; field_simp; ring

/-- Pomožno: E(X) = λ.
pomozno -/
theorem qP_E (l : ℝ) : HasSum (fun k : ℕ => (k : ℝ) * qP l k) l := by
  have h := (qP_1 l).mul_left l
  rw [mul_one] at h
  have h2 : HasSum (fun k : ℕ => ((k + 1 : ℕ) : ℝ) * qP l (k + 1)) l := by
    have e : (fun k : ℕ => ((k + 1 : ℕ) : ℝ) * qP l (k + 1)) = fun k => l * qP l k := by ext k; rw [← qP_korak]; push_cast; ring
    rw [e]; exact h
  have h3 := (hasSum_nat_add_iff (f := fun k : ℕ => (k : ℝ) * qP l k) 1).mp h2
  simpa using h3

/-- Pomožno: E(X(X − 1)) = λ².
pomozno -/
theorem qP_E2 (l : ℝ) : HasSum (fun k : ℕ => (k : ℝ) * (k - 1) * qP l k) (l * l) := by
  have h2 : HasSum (fun k : ℕ => ((k + 1 : ℕ) : ℝ) * ((k + 1 : ℕ) - 1) * qP l (k + 1)) (l * l) := by
    have e : (fun k : ℕ => ((k + 1 : ℕ) : ℝ) * ((k + 1 : ℕ) - 1) * qP l (k + 1)) = fun k : ℕ => l * ((k : ℝ) * qP l k) := by
      ext k; have := qP_korak l k; push_cast; linear_combination (k : ℝ) * this
    rw [e]; exact (qP_E l).mul_left l
  have h3 := (hasSum_nat_add_iff (f := fun k : ℕ => (k : ℝ) * (k - 1) * qP l k) 1).mp h2
  simpa using h3

/-- Pomožno: D(X) = λ.
pomozno -/
theorem qP_D (l : ℝ) : HasSum (fun k : ℕ => ((k : ℝ) - l) ^ 2 * qP l k) l := by
  have h := ((qP_E2 l).add ((qP_E l).mul_left (1 - 2 * l))).add ((qP_1 l).mul_left (l ^ 2))
  have e : (fun k : ℕ => ((k : ℝ) - l) ^ 2 * qP l k) =
      fun k : ℕ => (k : ℝ) * (k - 1) * qP l k + (1 - 2 * l) * ((k : ℝ) * qP l k) + l ^ 2 * qP l k := by ext k; ring
  rw [e]; convert h using 1; ring

/-- Poissonova porazdelitev.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#poissonova
besedilo: »$$P(X = k) = \frac{\lambda^k e^{-\lambda}}{k!}, \quad k = 0, 1, 2, \dots, \qquad E(X) = \sigma^2 = \lambda.$$« -/
theorem poissonova (l : ℝ≥0) : (∀ k : ℕ, (poissonMeasure l).real {k} = (l : ℝ) ^ k * Real.exp (-l) / k !) ∧
    ∑' k : ℕ, (k : ℝ) * ((l : ℝ) ^ k * Real.exp (-l) / k !) = l ∧
    ∑' k : ℕ, ((k : ℝ) - l) ^ 2 * ((l : ℝ) ^ k * Real.exp (-l) / k !) = l := by
  have e : ∀ k, qP l k = (l : ℝ) ^ k * Real.exp (-l) / k ! := fun k => by rw [qP]
  have h1 := (qP_E l).tsum_eq
  have h2 := (qP_D l).tsum_eq
  simp_rw [e] at h1 h2
  exact ⟨fun k => by rw [poissonMeasure_real_singleton]; ring, h1, h2⟩

/-- Izračun E(X) = λ.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#poissonova-e
besedilo: »Res: $E(X) = \sum_{k \ge 1} k\,\frac{\lambda^k e^{-\lambda}}{k!} = \lambda \sum_{k \ge 1} \frac{\lambda^{k-1} e^{-\lambda}}{(k - 1)!} = \lambda$, ker je zadnja vsota vsota vseh verjetnosti.« -/
theorem poissonova_E (l : ℝ) : (∀ k : ℕ, ((k + 1 : ℕ) : ℝ) * (l ^ (k + 1) * Real.exp (-l) / (k + 1)!) =
      l * (l ^ k * Real.exp (-l) / k !)) ∧ ∑' k : ℕ, l ^ k * Real.exp (-l) / k ! = 1 ∧
    ∑' k : ℕ, ((k + 1 : ℕ) : ℝ) * (l ^ (k + 1) * Real.exp (-l) / (k + 1)!) = l := by
  have e : ∀ k, qP l k = l ^ k * Real.exp (-l) / k ! := fun k => by rw [qP]
  have h1 : ∀ k : ℕ, ((k + 1 : ℕ) : ℝ) * (l ^ (k + 1) * Real.exp (-l) / (k + 1)!) = l * (l ^ k * Real.exp (-l) / k !) := by
    intro k; rw [← e, ← e, ← qP_korak]; push_cast; ring
  have h2 : ∑' k : ℕ, l ^ k * Real.exp (-l) / k ! = 1 := by simp_rw [← e]; exact (qP_1 l).tsum_eq
  exact ⟨h1, h2, by simp_rw [h1]; rw [tsum_mul_left, h2, mul_one]⟩

/-- Standardizacija in simetrija.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#standardizacija
besedilo: »Ker je $X \le b$ natanko tedaj, ko je $Z \le \frac{b - \mu}{\sigma}$, je $P(a \le X \le b) = \Phi\big(\frac{b - \mu}{\sigma}\big) - \Phi\big(\frac{a - \mu}{\sigma}\big)$ in zaradi simetrije zvona $\Phi(-z) = 1 - \Phi(z)$« -/
theorem standardizacija {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : Ω → ℝ) (μ σ : ℝ) (hσ : 0 < σ)
    (h : Zvezna P X (fnor μ σ)) (a b : ℝ) (hab : a ≤ b) : (∀ ω, X ω ≤ b ↔ (X ω - μ) / σ ≤ (b - μ) / σ) ∧
    P.real {ω | a ≤ X ω ∧ X ω ≤ b} = Fi ((b - μ) / σ) - Fi ((a - μ) / σ) ∧ ∀ z, Fi (-z) = 1 - Fi z := by
  refine ⟨fun ω => ?_, ?_, Fi_sim⟩
  · rw [div_le_div_iff_of_pos_right hσ]; exact (sub_le_sub_iff_right μ).symm
  · rw [h.zaprt _ _ hab, ← intervalIntegral.integral_Iic_sub_Iic h.int.integrableOn h.int.integrableOn, uvedba μ σ hσ, uvedba μ σ hσ]
example := standardizacija mS _ 500 4 (by norm_num) (zN 500 4 (by norm_num)) 490 510 (by norm_num)

/-- Pravilo 68–95–99,7.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#pravilo
besedilo: »Velja **pravilo 68–95–99,7**: na intervalu $\mu \pm \sigma$ leži približno $68\,\%$, na $\mu \pm 2\sigma$ približno $95\,\%$ in na $\mu \pm 3\sigma$ približno $99{,}7\,\%$ vrednosti.« -/
theorem pravilo {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : Ω → ℝ) (μ σ : ℝ) (hσ : 0 < σ)
    (h : Zvezna P X (fnor μ σ)) : |P.real {ω | μ - 1 * σ ≤ X ω ∧ X ω ≤ μ + 1 * σ} - 0.68| < 0.005 ∧
    |P.real {ω | μ - 2 * σ ≤ X ω ∧ X ω ≤ μ + 2 * σ} - 0.95| < 0.005 ∧
    |P.real {ω | μ - 3 * σ ≤ X ω ∧ X ω ≤ μ + 3 * σ} - 0.997| < 0.0005 := by
  have h1 := Fi_1; have h2 := Fi_2; have h3 := Fi_3
  rw [nor_pas hσ h 1 (by norm_num), nor_pas hσ h 2 (by norm_num), nor_pas hσ h 3 (by norm_num)]
  refine ⟨?_, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith [h1.1, h1.2, h2.1, h2.2, h3.1, h3.2]
example := pravilo mS _ 500 4 (by norm_num) (zN 500 4 (by norm_num))

/-- Centralni limitni izrek.
izpolnljivo: ročno – neskončno neodvisnih standardnih normalnih spremenljivk (μ = 0, σ = 1) obstaja na produktni meri.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#cli
besedilo: »Naj bodo $X_1, \dots, X_n$ neodvisne in enako porazdeljene z $E(X_i) = \mu$ in končno varianco $D(X_i) = \sigma^2$, njihovo povprečje pa je $\bar X = \frac{1}{n}\sum X_i$. Potem za vsak $z$ velja $P\Big(\frac{\bar X - \mu}{\sigma/\sqrt n} \le z\Big) \to \Phi(z)$, ko gre $n \to \infty$« -/
theorem cli {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : ℕ → Ω → ℝ) (μ σ : ℝ) (hσ : 0 < σ)
    (hL : MemLp (X 0) 2 P) (hμ : ∫ ω, X 0 ω ∂P = μ) (hv : Var[X 0; P] = σ ^ 2) (hi : iIndepFun X P)
    (hd : ∀ i, IdentDistrib (X i) (X 0) P P) (z : ℝ) :
    Tendsto (fun n : ℕ => P.real {ω | ((∑ k ∈ Finset.range n, X k ω) / n - μ) / (σ / √n) ≤ z}) atTop (𝓝 (Fi z)) := by
  have hY : HasLaw (id : ℝ → ℝ) (gaussianReal 0 1) (gaussianReal 0 1) := ⟨aemeasurable_id, Measure.map_id⟩
  have m1 : Measurable fun x : ℝ => (x - μ) / σ := by fun_prop
  have h0 : ∫ ω, (X 0 ω - μ) / σ ∂P = 0 := by
    rw [integral_div, integral_sub (hL.integrable one_le_two) (integrable_const μ), hμ]; simp
  have h1 : ∫ ω, ((X 0 ω - μ) / σ) ^ 2 ∂P = 1 := by
    simp_rw [div_pow]
    rw [integral_div, E_odmik hL hμ, hv, div_self (pow_pos hσ 2).ne']
  have h := tendstoInDistribution_inv_sqrt_mul_sum (X := fun k ω => (X k ω - μ) / σ) hY h0 h1 (hi.comp (fun _ x => (x - μ) / σ) fun _ => m1)
    (fun i => (hd i).comp m1)
  have := nullSingletonClass_gaussianReal (μ := 0) (v := 1) one_ne_zero
  have h2 := ProbabilityMeasure.tendsto_measure_of_null_frontier_of_tendsto' h.tendsto (E := Iic z) (by
    rw [frontier_Iic, ProbabilityMeasure.coe_mk, Measure.map_id]; exact measure_singleton z)
  simp only [ProbabilityMeasure.coe_mk, Measure.map_id] at h2
  have h3 := (ENNReal.tendsto_toReal (measure_ne_top _ _)).comp h2
  have e1 : va 1 = 1 := NNReal.eq ((show ((va 1 : ℝ≥0) : ℝ) = 1 ^ 2 from rfl).trans (one_pow 2))
  have h4 := gauss_real 0 1 one_pos (Iic z)
  rw [e1] at h4
  rw [Fi, ← h4, Measure.real]
  refine h3.congr' ?_
  filter_upwards [eventually_ge_atTop 1] with n hn
  have hn0 : (0 : ℝ) < n := by exact_mod_cast hn
  have hs := Real.sq_sqrt hn0.le
  have hs0 : 0 < √(n : ℝ) := Real.sqrt_pos.mpr hn0
  rw [Function.comp_apply, Measure.map_apply_of_aemeasurable (h.forall_aemeasurable n) measurableSet_Iic,
    Measure.real]
  congr 2
  ext ω
  rw [mem_preimage, mem_Iic, mem_ofPred_eq]
  have e3 : (√(n : ℝ))⁻¹ * ∑ k ∈ Finset.range n, (X k ω - μ) / σ = ((∑ k ∈ Finset.range n, X k ω) / n - μ) / (σ / √n) := by
    rw [← Finset.sum_div, Finset.sum_sub_distrib, Finset.sum_const, Finset.card_range, nsmul_eq_mul]
    generalize ∑ k ∈ Finset.range n, X k ω = S
    generalize √(n : ℝ) = q at *
    rw [← hs]; field_simp
  rw [e3]

/-! ## Vzorec -/

/-- Vsota odmikov je 0, vektorji odmikov so natanko podprostor z vsoto 0, ki ima razsežnost n − 1; deljenje z n − 1 da
nepristransko oceno.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#prostostne
besedilo: »vsota odmikov je vedno $0$, zato je neodvisnih odmikov le $n - 1$ (**prostostne stopnje**). Delitev z $n - 1$ da **nepristransko** oceno $\sigma^2$: povprečje $s^2$ čez vse možne vzorce je natanko $\sigma^2$« -/
theorem prostostne {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (n : ℕ) (hn : 2 ≤ n)
    (X : Fin n → Ω → ℝ) (μ σ : ℝ) (h : Vzorec P X μ (σ ^ 2)) : (∀ x : Fin n → ℝ, ∑ i, (x i - pov x) = 0) ∧
    (range fun (x : Fin n → ℝ) i => x i - pov x) = {d | ∑ i, d i = 0} ∧
    Module.finrank ℝ (LinearMap.ker (∑ i, LinearMap.proj i : (Fin n → ℝ) →ₗ[ℝ] ℝ)) = n - 1 ∧
    (∀ d : Fin n → ℝ, d ∈ LinearMap.ker (∑ i, LinearMap.proj i : (Fin n → ℝ) →ₗ[ℝ] ℝ) ↔ ∑ i, d i = 0) ∧
    ∫ ω, SK (fun i => X i ω) / ((n : ℝ) - 1) ∂P = σ ^ 2 := by
  have h1 : (0 : ℝ) < (n : ℝ) - 1 := by
    have : (2 : ℝ) ≤ n := by exact_mod_cast hn
    linarith
  have h2 : ∀ x : Fin n → ℝ, ∑ i, (x i - pov x) = 0 := fun x => by
    rw [Finset.sum_sub_distrib, vsota_pov (by omega) x]; simp
  refine ⟨h2, ?_, ?_, fun d => by simp, ?_⟩
  · ext d; constructor
    · rintro ⟨x, rfl⟩; exact h2 x
    · intro hd
      have hd' : ∑ i, d i = 0 := hd
      exact ⟨d, funext fun i => by simp [pov, hd']⟩
  · have hs : Function.Surjective (∑ i, LinearMap.proj i : (Fin n → ℝ) →ₗ[ℝ] ℝ) := fun c =>
      ⟨Pi.single ⟨0, by omega⟩ c, by simp⟩
    have hr := LinearMap.finrank_range_add_finrank_ker (∑ i, LinearMap.proj i : (Fin n → ℝ) →ₗ[ℝ] ℝ)
    rw [LinearMap.range_eq_top.mpr hs, finrank_top, Module.finrank_self, Module.finrank_fin_fun] at hr
    omega
  · rw [integral_div, (h.E_SK (by omega)).2.2, mul_div_cancel_left₀ _ h1.ne']
example := prostostne (mP 5) 5 (by norm_num) _ 0 2 (vPs 5 0 2)

/-- Varianca povprečja.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#standardna-napaka
besedilo: »za neodvisne meritve $X_i$ z varianco $\sigma^2$ je $D(\bar X) = \frac{1}{n^2}\sum D(X_i) = \frac{\sigma^2}{n}$« -/
theorem standardna_napaka {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (n : ℕ) (hn : 0 < n)
    (X : Fin n → Ω → ℝ) (μ σ : ℝ) (h : Vzorec P X μ (σ ^ 2)) : Var[fun ω => pov (fun i => X i ω); P] = 1 / (n : ℝ) ^ 2 * ∑ i, Var[X i; P] ∧
    1 / (n : ℝ) ^ 2 * ∑ i, Var[X i; P] = σ ^ 2 / n := by
  have h0 : (n : ℝ) ≠ 0 := by positivity
  have h1 : 1 / (n : ℝ) ^ 2 * ∑ i, Var[X i; P] = σ ^ 2 / n := by
    rw [Finset.sum_congr rfl fun i _ => h.disperzija i, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
    field_simp
  exact ⟨by rw [h1, h.D_pov hn], h1⟩
example := standardna_napaka (mP 5) 5 (by norm_num) _ 0 2 (vPs 5 0 2)

/-! ## Regresija -/

/-- Mešana vsota odmikov. -/
noncomputable def Sxy {m : ℕ} (x y : Fin m → ℝ) : ℝ := ∑ i, (x i - pov x) * (y i - pov y)
/-- Vsota kvadratov navpičnih odstopanj od premice y = kx + n. -/
def FF {m : ℕ} (x y : Fin m → ℝ) (k n : ℝ) : ℝ := ∑ i, (y i - k * x i - n) ^ 2
/-- Naklon regresijske premice. -/
noncomputable def koef {m : ℕ} (x y : Fin m → ℝ) : ℝ := Sxy x y / SK x
/-- Začetna vrednost regresijske premice. -/
noncomputable def zac {m : ℕ} (x y : Fin m → ℝ) : ℝ := pov y - koef x y * pov x
/-- Korelacijski koeficient. -/
noncomputable def rr {m : ℕ} (x y : Fin m → ℝ) : ℝ := Sxy x y / √(SK x * SK y)

/-- Pomožno: vsota odmikov je 0.
pomozno -/
theorem odmiki0 {m : ℕ} (hm : 0 < m) (x : Fin m → ℝ) : ∑ i, (x i - pov x) = 0 := by
  rw [Finset.sum_sub_distrib, vsota_pov hm x]; simp

/-- Pomožno: vsota ostankov.
pomozno -/
theorem ost_vsota {m : ℕ} (hm : 0 < m) (x y : Fin m → ℝ) (k n : ℝ) : ∑ i, (y i - k * x i - n) = m * (pov y - k * pov x - n) := by
  rw [Finset.sum_sub_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum, vsota_pov hm x, vsota_pov hm y]; simp; ring

/-- Pomožno: razcep vsote kvadratov ostankov.
pomozno -/
theorem FF_razcep {m : ℕ} (hm : 0 < m) (x y : Fin m → ℝ) (k n : ℝ) :
    FF x y k n = SK y - 2 * k * Sxy x y + k ^ 2 * SK x + m * (pov y - k * pov x - n) ^ 2 := by
  have h1 := odmiki0 hm x; have h2 := odmiki0 hm y
  have e : ∀ i, (y i - k * x i - n) ^ 2 = (y i - pov y) ^ 2 - 2 * k * ((x i - pov x) * (y i - pov y)) + k ^ 2 * (x i - pov x) ^ 2 +
      (pov y - k * pov x - n) ^ 2 + 2 * (pov y - k * pov x - n) * (y i - pov y) - 2 * (pov y - k * pov x - n) * k * (x i - pov x) := by
    intro i; ring
  rw [FF, Finset.sum_congr rfl fun i _ => e i, Finset.sum_sub_distrib, Finset.sum_add_distrib, Finset.sum_add_distrib,
    Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum, ← Finset.mul_sum, ← Finset.mul_sum, ← Finset.mul_sum, h1, h2,
    SK, SK, Sxy]
  simp

/-- Pomožno: vsota Σ x_i · ostanek.
pomozno -/
theorem ost_x {m : ℕ} (hm : 0 < m) (x y : Fin m → ℝ) (k n : ℝ) :
    ∑ i, x i * (y i - k * x i - n) = Sxy x y - k * SK x + pov x * (m * (pov y - k * pov x - n)) := by
  have h1 := odmiki0 hm x
  have e : ∀ i, x i * (y i - k * x i - n) = (x i - pov x) * (y i - pov y) - k * (x i - pov x) ^ 2 +
      (pov y - k * pov x - n) * (x i - pov x) + pov x * (y i - k * x i - n) := by intro i; ring
  rw [Finset.sum_congr rfl fun i _ => e i, Finset.sum_add_distrib, Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum,
    ← Finset.mul_sum, ← Finset.mul_sum, h1, ost_vsota hm, SK, Sxy]
  ring

/-- Pomožno: najmanjša vsota kvadratov.
pomozno -/
theorem FF_min {m : ℕ} (hm : 0 < m) (x y : Fin m → ℝ) (hx : 0 < SK x) (k n : ℝ) :
    FF x y k n = FF x y (koef x y) (zac x y) + SK x * (k - koef x y) ^ 2 + m * (pov y - k * pov x - n) ^ 2 ∧
    FF x y (koef x y) (zac x y) = SK y - Sxy x y ^ 2 / SK x := by
  rw [FF_razcep hm, FF_razcep hm, zac, koef]
  constructor <;> field_simp <;> ring

/-- Podatki za zglede izpolnljivosti. -/
noncomputable def gam : Fin 5 → ℝ := ![0, 1, 2, 3, 4]
/-- Absorbance iz primera 3. -/
noncomputable def ab : Fin 5 → ℝ := ![0.02, 0.21, 0.39, 0.62, 0.80]

/-- Pomožno: povprečja in vsote za umeritveno premico.
pomozno -/
theorem p3 : pov gam = 2 ∧ pov ab = 0.408 ∧ SK gam = 10 ∧ SK ab = 0.38868 ∧ Sxy gam ab = 1.970 := by
  have h1 : pov gam = 2 := by norm_num [pov, gam, Fin.sum_univ_succ]
  have h2 : pov ab = 0.408 := by norm_num [pov, ab, Fin.sum_univ_succ]
  refine ⟨h1, h2, ?_, ?_, ?_⟩
  · rw [SK, h1]; norm_num [gam, Fin.sum_univ_succ]
  · rw [SK, h2]; norm_num [ab, Fin.sum_univ_succ]
  · rw [Sxy, h1, h2]; norm_num [gam, ab, Fin.sum_univ_succ]

/-- Pomožno: pozitivna razpršenost.
pomozno -/
theorem gam_poz : 0 < SK gam ∧ 0 < SK ab := by rw [p3.2.2.1, p3.2.2.2.1]; norm_num

/-- Metoda najmanjših kvadratov: minimum je dosežen natanko v (k, n).
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#najmanjsi-kvadrati
besedilo: »$$F(k, n) = \sum_{i=1}^n (y_i - kx_i - n)^2 \to \min.$$« -/
theorem najmanjsi_kvadrati (m : ℕ) (hm : 0 < m) (x y : Fin m → ℝ) (hx : 0 < SK x) (k n : ℝ) :
    FF x y k n = ∑ i, (y i - k * x i - n) ^ 2 ∧ FF x y (koef x y) (zac x y) ≤ FF x y k n ∧
    (FF x y k n = FF x y (koef x y) (zac x y) ↔ k = koef x y ∧ n = zac x y) := by
  have h := (FF_min hm x y hx k n).1
  have h0 : (0 : ℝ) < m := by exact_mod_cast hm
  have p1 : 0 ≤ SK x * (k - koef x y) ^ 2 := by positivity
  have p2 : 0 ≤ (m : ℝ) * (pov y - k * pov x - n) ^ 2 := by positivity
  refine ⟨by rw [FF], by linarith, fun h1 => ?_, fun h1 => by rw [h1.1, h1.2]⟩
  have q1 : SK x * (k - koef x y) ^ 2 = 0 := by linarith
  have q2 : (m : ℝ) * (pov y - k * pov x - n) ^ 2 = 0 := by linarith
  have r1 : k = koef x y := by
    rcases mul_eq_zero.mp q1 with h2 | h2
    · exact absurd h2 hx.ne'
    · exact sub_eq_zero.mp (pow_eq_zero_iff (by norm_num) |>.mp h2)
  have r2 : pov y - k * pov x - n = 0 := by
    rcases mul_eq_zero.mp q2 with h2 | h2
    · exact absurd h2 h0.ne'
    · exact pow_eq_zero_iff (by norm_num) |>.mp h2
  exact ⟨r1, by rw [zac, ← r1]; linarith⟩
example := najmanjsi_kvadrati 5 (by norm_num) gam ab gam_poz.1 1 0

/-- Pomožno: parcialna odvoda.
pomozno -/
theorem odvoda {m : ℕ} (x y : Fin m → ℝ) (k n : ℝ) :
    HasDerivAt (fun t => FF x y k t) (-2 * ∑ i, (y i - k * x i - n)) n ∧
    HasDerivAt (fun t => FF x y t n) (-2 * ∑ i, x i * (y i - k * x i - n)) k := by
  simp_rw [FF]
  constructor
  · rw [Finset.mul_sum]
    refine HasDerivAt.fun_sum fun i _ => ?_
    exact (((hasDerivAt_id' n).const_sub (y i - k * x i)).fun_pow 2).congr_deriv (by ring)
  · rw [Finset.mul_sum]
    refine HasDerivAt.fun_sum fun i _ => ?_
    exact (((((hasDerivAt_id' k).mul_const (x i)).const_sub (y i)).sub_const n).fun_pow 2).congr_deriv (by ring)

/-- Normalni enačbi.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#normalni-enacbi
besedilo: »V minimumu sta parcialna odvoda nič. Enačba $F_n = -2\sum (y_i - kx_i - n) = 0$ da $\bar y = k\bar x + n$, enačba $F_k = -2\sum x_i(y_i - kx_i - n) = 0$ pa po vstavljanju $n = \bar y - k\bar x$ še naklon:« -/
theorem normalni_enacbi (m : ℕ) (hm : 0 < m) (x y : Fin m → ℝ) (hx : 0 < SK x) (k n : ℝ) :
    HasDerivAt (fun t => FF x y k t) (-2 * ∑ i, (y i - k * x i - n)) n ∧
    HasDerivAt (fun t => FF x y t n) (-2 * ∑ i, x i * (y i - k * x i - n)) k ∧
    (-2 * ∑ i, (y i - k * x i - n) = 0 ↔ pov y = k * pov x + n) ∧
    (n = pov y - k * pov x → (-2 * ∑ i, x i * (y i - k * x i - n) = 0 ↔ k = Sxy x y / SK x)) := by
  have h0 : (0 : ℝ) < m := by exact_mod_cast hm
  refine ⟨(odvoda x y k n).1, (odvoda x y k n).2, ?_, fun hn => ?_⟩
  · rw [ost_vsota hm]; constructor
    · intro h
      have h1 : (m : ℝ) * (pov y - k * pov x - n) = 0 := by linarith
      rcases mul_eq_zero.mp h1 with h2 | h2
      · exact absurd h2 h0.ne'
      · linarith
    · intro h; rw [h]; ring
  · rw [ost_x hm, hn, eq_div_iff hx.ne']; constructor <;> intro h <;> linarith
example := normalni_enacbi 5 (by norm_num) gam ab gam_poz.1 1 0

/-- Pomožno: računski obliki vsot.
pomozno -/
theorem racunska {m : ℕ} (hm : 0 < m) (x y : Fin m → ℝ) : (m : ℝ) * Sxy x y = m * ∑ i, x i * y i - (∑ i, x i) * ∑ i, y i ∧
    (m : ℝ) * SK x = m * ∑ i, x i ^ 2 - (∑ i, x i) ^ 2 := by
  have h : ∀ a b : Fin m → ℝ, Sxy a b = ∑ i, a i * b i - m * pov a * pov b := by
    intro a b
    have e : ∀ i, (a i - pov a) * (b i - pov b) = a i * b i - pov b * a i - pov a * (b i - pov b) := fun i => by ring
    rw [Sxy, Finset.sum_congr rfl fun i _ => e i, Finset.sum_sub_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum, ← Finset.mul_sum,
      odmiki0 hm, vsota_pov hm a]; ring
  have h2 : SK x = Sxy x x := by rw [SK, Sxy]; exact Finset.sum_congr rfl fun i _ => by ring
  constructor
  · rw [h, vsota_pov hm x, vsota_pov hm y]; ring
  · rw [h2, h, vsota_pov hm x, Finset.sum_congr rfl fun i _ => (sq (x i)).symm]; ring

/-- Formula za naklon in začetno vrednost.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#naklon
besedilo: »$$k = \frac{\sum (x_i - \bar x)(y_i - \bar y)}{\sum (x_i - \bar x)^2} = \frac{n\sum x_i y_i - \sum x_i \sum y_i}{n\sum x_i^2 - \left(\sum x_i\right)^2}, \qquad n = \bar y - k\bar x.$$« -/
theorem naklon (m : ℕ) (hm : 0 < m) (x y : Fin m → ℝ) :
    koef x y = (∑ i, (x i - pov x) * (y i - pov y)) / ∑ i, (x i - pov x) ^ 2 ∧
    koef x y = (m * ∑ i, x i * y i - (∑ i, x i) * ∑ i, y i) / (m * ∑ i, x i ^ 2 - (∑ i, x i) ^ 2) ∧
    zac x y = pov y - koef x y * pov x := by
  have h0 : (m : ℝ) ≠ 0 := by positivity
  refine ⟨by rw [koef, Sxy, SK], ?_, by rw [zac]⟩
  rw [← (racunska hm x y).1, ← (racunska hm x y).2, mul_div_mul_left _ _ h0, koef]
example := naklon 5 (by norm_num) gam ab

/-- Premica gre skozi težišče.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#tezisce
besedilo: »Premica gre vedno skozi **težišče** podatkov $(\bar x, \bar y)$« -/
theorem tezisce (m : ℕ) (x y : Fin m → ℝ) : pov y = koef x y * pov x + zac x y := by rw [zac]; ring

/-- Pomožno: Cauchy-Schwarz za odmike.
pomozno -/
theorem cs {m : ℕ} (x y : Fin m → ℝ) : Sxy x y ^ 2 ≤ SK x * SK y := Finset.sum_mul_sq_le_sq_mul_sq _ _ _

/-- Pomožno: kvadrat korelacijskega koeficienta.
pomozno -/
theorem rr_sq {m : ℕ} (x y : Fin m → ℝ) (hx : 0 < SK x) (hy : 0 < SK y) : rr x y ^ 2 = Sxy x y ^ 2 / (SK x * SK y) := by
  rw [rr, div_pow, Real.sq_sqrt (mul_pos hx hy).le]

/-- Pomožno: |r| ≤ 1.
pomozno -/
theorem rr_abs {m : ℕ} (x y : Fin m → ℝ) (hx : 0 < SK x) (hy : 0 < SK y) : |rr x y| ≤ 1 := by
  rw [← sq_le_one_iff_abs_le_one, rr_sq x y hx hy, div_le_one (mul_pos hx hy)]; exact cs x y

/-- Korelacijski koeficient je med −1 in 1.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#korelacija
besedilo: »$$r = \frac{\sum (x_i - \bar x)(y_i - \bar y)}{\sqrt{\sum (x_i - \bar x)^2 \sum (y_i - \bar y)^2}}, \qquad -1 \le r \le 1.$$« -/
theorem korelacija (m : ℕ) (x y : Fin m → ℝ) (hx : 0 < SK x) (hy : 0 < SK y) :
    rr x y = (∑ i, (x i - pov x) * (y i - pov y)) / √((∑ i, (x i - pov x) ^ 2) * ∑ i, (y i - pov y) ^ 2) ∧ -1 ≤ rr x y ∧ rr x y ≤ 1 :=
  ⟨by rw [rr, Sxy, SK, SK], (abs_le.mp (rr_abs x y hx hy)).1, (abs_le.mp (rr_abs x y hx hy)).2⟩
example := korelacija 5 gam ab gam_poz.1 gam_poz.2

/-- Pomožno: r² je delež pojasnjene razpršenosti.
pomozno -/
theorem rr_delez {m : ℕ} (hm : 0 < m) (x y : Fin m → ℝ) (hx : 0 < SK x) (hy : 0 < SK y) :
    rr x y ^ 2 = 1 - FF x y (koef x y) (zac x y) / SK y := by
  rw [rr_sq x y hx hy, (FF_min hm x y hx 0 0).2]; field_simp; ring

/-- Pri r = ±1 ležijo vse točke na premici; predznak r je predznak naklona. »Pri r ≈ 0 linearne povezave ni« je dokazano
za r = 0: naklon je 0 in nobena premica ni boljša od vodoravne y = ȳ.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#korelacija-lastnosti
besedilo: »Neenakost $|r| \le 1$ je Cauchy-Schwarzeva neenakost $|\vec u \cdot \vec v| \le |\vec u|\,|\vec v|$ za vektorja odmikov $(x_i - \bar x)$ in $(y_i - \bar y)$. Pri $r = \pm 1$ ležijo vse točke na premici, pri $r \approx 0$ linearne povezave ni. Predznak $r$ je enak predznaku naklona. Kvadrat $r^2$ (**determinacijski koeficient**) pove, kolikšen delež razpršenosti $y$ pojasni premica.« -/
theorem korelacija_lastnosti (m : ℕ) (hm : 0 < m) (x y : Fin m → ℝ) (hx : 0 < SK x) (hy : 0 < SK y) :
    |∑ i, (x i - pov x) * (y i - pov y)| ≤ √(SK x) * √(SK y) ∧ |rr x y| ≤ 1 ∧
    (rr x y = 1 ∨ rr x y = -1 → ∀ i, y i = koef x y * x i + zac x y) ∧ (0 < rr x y ↔ 0 < koef x y) ∧ (rr x y < 0 ↔ koef x y < 0) ∧
    (rr x y = 0 ↔ koef x y = 0) ∧ (rr x y = 0 ↔ ∀ k n, FF x y 0 (pov y) ≤ FF x y k n) ∧
    rr x y ^ 2 = 1 - (∑ i, (y i - koef x y * x i - zac x y) ^ 2) / SK y := by
  have hs : 0 < √(SK x * SK y) := Real.sqrt_pos.mpr (mul_pos hx hy)
  have h := rr_delez hm x y hx hy
  have r0 : rr x y = 0 ↔ koef x y = 0 := by
    rw [rr, koef, div_eq_zero_iff, div_eq_zero_iff, or_iff_left hs.ne', or_iff_left hx.ne']
  refine ⟨?_, rr_abs x y hx hy, fun h1 => ?_, ?_, ?_, r0, ?_, by rw [h, FF]⟩
  · rw [← Real.sqrt_mul hx.le]; have := cs x y; rw [Sxy] at this; exact Real.abs_le_sqrt this
  · have h2 : rr x y ^ 2 = 1 := by rcases h1 with h1 | h1 <;> rw [h1] <;> norm_num
    have h3 : FF x y (koef x y) (zac x y) = 0 := by
      have : FF x y (koef x y) (zac x y) / SK y = 0 := by linarith
      rcases div_eq_zero_iff.mp this with h4 | h4
      · exact h4
      · exact absurd h4 hy.ne'
    rw [FF, Finset.sum_eq_zero_iff_of_nonneg fun i _ => sq_nonneg _] at h3
    intro i
    have := pow_eq_zero_iff (by norm_num) |>.mp (h3 i (Finset.mem_univ i))
    linarith
  · rw [rr, koef, div_pos_iff_of_pos_right hs, div_pos_iff_of_pos_right hx]
  · rw [rr, koef, div_lt_iff₀ hs, div_lt_iff₀ hx, zero_mul, zero_mul]
  · have e : FF x y 0 (pov y) = SK y := by simp [FF, SK]
    constructor
    · intro h0 k n
      have := (najmanjsi_kvadrati m hm x y hx k n).2.1
      rwa [zac, r0.mp h0, zero_mul, sub_zero] at this
    · intro h0
      have h1 := h0 (koef x y) (zac x y)
      rw [e] at h1
      have h2 : 1 ≤ FF x y (koef x y) (zac x y) / SK y := (one_le_div hy).mpr h1
      have h3 := sq_nonneg (rr x y)
      exact pow_eq_zero_iff (two_ne_zero) |>.mp (by linarith)
example := korelacija_lastnosti 5 (by norm_num) gam ab gam_poz.1 gam_poz.2

/-- Sprememba enote y: naklon se pomnoži s 1000, r ostane.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#enota
besedilo: »V formuli za $k$ se s $1000$ pomnoži le števec, zato je naklon $1000$-krat večji. Pri $r$ se s $1000$ pomnožita števec in imenovalec (prek $\sqrt{\sum (y_i - \bar y)^2}$), zato se $r$ ne spremeni: je brez enote in meri le, kako tesno točke ležijo ob premici.« -/
theorem enota (m : ℕ) (x y : Fin m → ℝ) : koef x (fun i => 1000 * y i) = 1000 * koef x y ∧ rr x (fun i => 1000 * y i) = rr x y := by
  have h1 : pov (fun i => 1000 * y i) = 1000 * pov y := by rw [pov, pov, ← Finset.mul_sum]; ring
  have h2 : Sxy x (fun i => 1000 * y i) = 1000 * Sxy x y := by
    rw [Sxy, Sxy, h1, Finset.mul_sum]; exact Finset.sum_congr rfl fun i _ => by ring
  have h3 : SK (fun i => 1000 * y i) = 1000 ^ 2 * SK y := by
    rw [SK, SK, h1, Finset.mul_sum]; exact Finset.sum_congr rfl fun i _ => by ring
  refine ⟨by rw [koef, koef, h2]; ring, ?_⟩
  rw [rr, rr, h2, h3, show SK x * (1000 ^ 2 * SK y) = 1000 ^ 2 * (SK x * SK y) by ring, Real.sqrt_mul (by norm_num),
    Real.sqrt_sq (by norm_num), mul_div_mul_left _ _ (by norm_num)]

/-! ## Primer 1 -/

/-- Mase tablete. -/
noncomputable def tabl : Fin 5 → ℝ := ![4.8, 5.1, 5.0, 4.9, 5.2]

/-- Pomožno: korena pri tableti.
pomozno -/
theorem p1 : (0.1581 < √0.025 ∧ √0.025 < 0.1582) ∧ 0.0707 < √0.025 / √5 ∧ √0.025 / √5 < 0.0708 := by
  refine ⟨⟨Real.lt_sqrt_of_sq_lt (by norm_num), by rw [Real.sqrt_lt' (by norm_num)]; norm_num⟩, ?_⟩
  rw [← Real.sqrt_div (by norm_num)]
  exact ⟨Real.lt_sqrt_of_sq_lt (by norm_num), by rw [Real.sqrt_lt' (by norm_num)]; norm_num⟩

/-- Primer 1: povprečje.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#primer1-povprecje
besedilo: »Vsota: $4{,}8 + 5{,}1 + 5{,}0 + 4{,}9 + 5{,}2 = 25{,}0\,\mathrm{g}$, povprečje $\bar x = \frac{25{,}0\,\mathrm{g}}{5} = 5{,}00\,\mathrm{g}$.« -/
theorem primer1_povprecje : ∑ i, tabl i = 25.0 ∧ pov tabl = 25.0 / 5 ∧ (25.0 / 5 : ℝ) = 5.00 := by
  have h : ∑ i, tabl i = 25.0 := by norm_num [tabl, Fin.sum_univ_succ]
  exact ⟨h, by rw [pov, h]; norm_num, by norm_num⟩

/-- Primer 1: odmiki.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#primer1-odmiki
besedilo: »Odmiki od povprečja: $-0{,}2$; $0{,}1$; $0$; $-0{,}1$; $0{,}2$ (v gramih). Njihova vsota je $0$, kar je preizkus.« -/
theorem primer1_odmiki : tabl 0 - 5 = -0.2 ∧ tabl 1 - 5 = 0.1 ∧ tabl 2 - 5 = 0 ∧ tabl 3 - 5 = -0.1 ∧ tabl 4 - 5 = 0.2 ∧
    ∑ i, (tabl i - pov tabl) = 0 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, odmiki0 (by norm_num) _⟩ <;> norm_num [tabl]

/-- Pomožno: vsota kvadratov.
pomozno -/
theorem p1_SK : SK tabl = 0.10 := by
  rw [SK, primer1_povprecje.2.1]; norm_num [tabl, Fin.sum_univ_succ]

/-- Primer 1: kvadrati odmikov.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#primer1-kvadrati
besedilo: »Kvadrati odmikov: $0{,}04 + 0{,}01 + 0 + 0{,}01 + 0{,}04 = 0{,}10\,\mathrm{g^2}$.« -/
theorem primer1_kvadrati : SK tabl = 0.10 ∧ (0.04 + 0.01 + 0 + 0.01 + 0.04 : ℝ) = 0.10 ∧ ((-0.2) ^ 2 : ℝ) = 0.04 ∧
    (0.1 ^ 2 : ℝ) = 0.01 := ⟨p1_SK, by norm_num, by norm_num, by norm_num⟩

/-- Primer 1: standardni odklon.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#primer1-s
besedilo: »Varianca: $s^2 = \frac{0{,}10\,\mathrm{g^2}}{5 - 1} = 0{,}025\,\mathrm{g^2}$, standardni odklon $s = \sqrt{0{,}025}\,\mathrm{g} = 0{,}158\,\mathrm{g}$.« -/
theorem primer1_s : SK tabl / (5 - 1) = 0.025 ∧ |√(SK tabl / (5 - 1)) - 0.158| < 0.0005 := by
  have h : SK tabl / (5 - 1) = 0.025 := by rw [p1_SK]; norm_num
  have h1 := p1.1
  refine ⟨h, by rw [h, abs_lt]; constructor <;> linarith⟩

/-- Primer 1: standardna napaka.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#primer1-napaka
besedilo: »Standardna napaka: $s_{\bar x} = \frac{0{,}158\,\mathrm{g}}{\sqrt 5} = 0{,}071\,\mathrm{g}$.« -/
theorem primer1_napaka : |0.158 / √5 - 0.071| < 0.0005 ∧ |√0.025 / √5 - 0.071| < 0.0005 := by
  have h := p1.2
  have h0 : 0 < √(5 : ℝ) := by positivity
  have h2 : 2.236 < √5 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have h3 : √5 < 2.2361 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  constructor
  · rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ h0, div_lt_iff₀ h0]; constructor <;> linarith
  · rw [abs_lt]; constructor <;> linarith

/-- Primer 1: odgovor.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#primer1-odgovor
besedilo: »Odgovor: povprečna masa je $5{,}00\,\mathrm{g}$, standardni odklon posamezne meritve $0{,}16\,\mathrm{g}$, standardna napaka povprečja $0{,}07\,\mathrm{g}$; rezultat zapišemo kot $(5{,}00 \pm 0{,}07)\,\mathrm{g}$.« -/
theorem primer1_odgovor : pov tabl = 5.00 ∧ |√(SK tabl / (5 - 1)) - 0.16| < 0.005 ∧ |√0.025 / √5 - 0.07| < 0.005 := by
  have h := p1.2; have h1 := abs_lt.mp primer1_s.2
  refine ⟨by rw [primer1_povprecje.2.1]; norm_num, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith [h1.1, h1.2]

/-! ## Primer 2 -/

/-- Primer 2: formula.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#primer2-formula
besedilo: »$X \sim B(n, p)$: $P(X = k) = \binom{n}{k} p^k (1 - p)^{n - k}$, $E(X) = np$, $\sigma = \sqrt{np(1 - p)}$« -/
theorem primer2_formula (n : ℕ) (p : ℝ) : (∀ k, Pbin n p k = n.choose k * p ^ k * (1 - p) ^ (n - k)) ∧
    ∑ k ∈ Finset.range (n + 1), (k : ℝ) * Pbin n p k = n * p ∧
    √(∑ k ∈ Finset.range (n + 1), ((k : ℝ) - n * p) ^ 2 * Pbin n p k) = √(n * p * (1 - p)) :=
  ⟨fun k => bin n k p, (bin_ED n p).1, by rw [(bin_ED n p).2]⟩

/-- Primer 2: P(X = 8).
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#primer2-osem
besedilo: »$P(X = 8) = \binom{10}{8} \cdot 0{,}8^8 \cdot 0{,}2^2 = 45 \cdot 0{,}16777 \cdot 0{,}04 = 0{,}302$.« -/
theorem primer2_osem : Pbin 10 0.8 8 = Nat.choose 10 8 * 0.8 ^ 8 * 0.2 ^ 2 ∧ Nat.choose 10 8 = 45 ∧ |(0.8 ^ 8 : ℝ) - 0.16777| < 0.000005 ∧
    |(45 * 0.16777 * 0.04 : ℝ) - 0.302| < 0.0005 ∧ |Pbin 10 0.8 8 - 0.302| < 0.0005 := by
  have h : Nat.choose 10 8 = 45 := by decide
  refine ⟨by rw [bin]; norm_num, h, by rw [abs_lt]; norm_num, by rw [abs_lt]; norm_num, ?_⟩
  rw [bin, h, abs_lt]; norm_num

/-- Primer 2: P(X = 9).
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#primer2-devet
besedilo: »$P(X = 9) = \binom{10}{9} \cdot 0{,}8^9 \cdot 0{,}2 = 10 \cdot 0{,}13422 \cdot 0{,}2 = 0{,}268$.« -/
theorem primer2_devet : Pbin 10 0.8 9 = Nat.choose 10 9 * 0.8 ^ 9 * 0.2 ∧ Nat.choose 10 9 = 10 ∧ |(0.8 ^ 9 : ℝ) - 0.13422| < 0.000005 ∧
    |(10 * 0.13422 * 0.2 : ℝ) - 0.268| < 0.0005 ∧ |Pbin 10 0.8 9 - 0.268| < 0.0005 := by
  have h : Nat.choose 10 9 = 10 := by decide
  refine ⟨by rw [bin]; norm_num, h, by rw [abs_lt]; norm_num, by rw [abs_lt]; norm_num, ?_⟩
  rw [bin, h, abs_lt]; norm_num

/-- Primer 2: P(X = 10).
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#primer2-deset
besedilo: »$P(X = 10) = 0{,}8^{10} = 0{,}107$.« -/
theorem primer2_deset : Pbin 10 0.8 10 = 0.8 ^ 10 ∧ |(0.8 ^ 10 : ℝ) - 0.107| < 0.0005 :=
  ⟨by rw [bin]; norm_num, by rw [abs_lt]; norm_num⟩

/-- Pomožno: vsaj 9 od 10.
pomozno -/
theorem p2_vsaj : Pvsaj 10 0.8 9 = Pbin 10 0.8 9 + Pbin 10 0.8 10 ∧ |Pvsaj 10 0.8 9 - 0.3758| < 0.00005 := by
  have h : Pvsaj 10 0.8 9 = Pbin 10 0.8 9 + Pbin 10 0.8 10 := by
    rw [vsaj, show Finset.Icc 9 10 = {9, 10} by decide, Finset.sum_pair (by norm_num)]
  refine ⟨h, ?_⟩
  rw [h, bin, bin, show Nat.choose 10 9 = 10 by decide, abs_lt]; norm_num

/-- Primer 2: P(X ≥ 9).
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#primer2-vsaj
besedilo: »$P(X \ge 9) = 0{,}2684 + 0{,}1074 = 0{,}3758 \approx 0{,}376$.« -/
theorem primer2_vsaj : (0.2684 + 0.1074 : ℝ) = 0.3758 ∧ |Pvsaj 10 0.8 9 - 0.3758| < 0.00005 ∧ |Pvsaj 10 0.8 9 - 0.376| < 0.0005 := by
  have h := abs_lt.mp p2_vsaj.2
  exact ⟨by norm_num, p2_vsaj.2, by rw [abs_lt]; constructor <;> linarith [h.1, h.2]⟩

/-- Pomožno: √1,6.
pomozno -/
theorem k16 : |√1.6 - 1.26| < 0.005 := by
  have h1 : 1.264 < √1.6 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have h2 : √1.6 < 1.265 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  rw [abs_lt]; constructor <;> linarith

/-- Primer 2: pričakovana vrednost in standardni odklon.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#primer2-e
besedilo: »$E(X) = 10 \cdot 0{,}8 = 8$ semen, $\sigma = \sqrt{10 \cdot 0{,}8 \cdot 0{,}2} = \sqrt{1{,}6} = 1{,}26$ semena.« -/
theorem primer2_e : ∑ k ∈ Finset.range 11, (k : ℝ) * Pbin 10 0.8 k = 10 * 0.8 ∧ (10 * 0.8 : ℝ) = 8 ∧
    √(∑ k ∈ Finset.range 11, ((k : ℝ) - 10 * 0.8) ^ 2 * Pbin 10 0.8 k) = √(10 * 0.8 * 0.2) ∧ (10 * 0.8 * 0.2 : ℝ) = 1.6 ∧
    |√1.6 - 1.26| < 0.005 := by
  have h := bin_ED 10 0.8
  norm_num only [Nat.cast_ofNat] at h
  refine ⟨by norm_num only; exact h.1, by norm_num, ?_, by norm_num, k16⟩
  norm_num only; rw [h.2]

/-- Primer 2: odgovor.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#primer2-odgovor
besedilo: »Odgovor: natanko $8$ semen vzklije z verjetnostjo $0{,}302$, vsaj $9$ z verjetnostjo $0{,}376$; v povprečju vzklije $8$ semen s standardnim odklonom $1{,}26$.« -/
theorem primer2_odgovor : |Pbin 10 0.8 8 - 0.302| < 0.0005 ∧ |Pvsaj 10 0.8 9 - 0.376| < 0.0005 ∧ (10 * 0.8 : ℝ) = 8 ∧
    |√(10 * 0.8 * 0.2) - 1.26| < 0.005 :=
  ⟨primer2_osem.2.2.2.2, primer2_vsaj.2.2, by norm_num, by rw [primer2_e.2.2.2.1]; exact k16⟩

/-! ## Primer 3 -/

/-- Primer 3: povprečji.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#primer3-povprecji
besedilo: »Povprečji: $\bar\gamma = \frac{0 + 1 + 2 + 3 + 4}{5} = 2\,\mathrm{mg/L}$, $\bar A = \frac{2{,}04}{5} = 0{,}408$.« -/
theorem primer3_povprecji : pov gam = (0 + 1 + 2 + 3 + 4) / 5 ∧ ((0 + 1 + 2 + 3 + 4) / 5 : ℝ) = 2 ∧ ∑ i, ab i = 2.04 ∧
    pov ab = 2.04 / 5 ∧ (2.04 / 5 : ℝ) = 0.408 :=
  ⟨by rw [p3.1]; norm_num, by norm_num, by norm_num [ab, Fin.sum_univ_succ], by rw [p3.2.1]; norm_num, by norm_num⟩

/-- Primer 3: S_xx.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#primer3-sxx
besedilo: »Odmiki $\gamma_i - \bar\gamma$: $-2, -1, 0, 1, 2$; vsota kvadratov $S_{xx} = 4 + 1 + 0 + 1 + 4 = 10$.« -/
theorem primer3_sxx : (∀ i, gam i - pov gam = (i : ℕ) - 2) ∧ SK gam = 4 + 1 + 0 + 1 + 4 ∧ (4 + 1 + 0 + 1 + 4 : ℝ) = 10 := by
  refine ⟨fun i => ?_, by rw [p3.2.2.1]; norm_num, by norm_num⟩
  rw [p3.1]; fin_cases i <;> norm_num [gam]

/-- Primer 3: odmiki absorbanc.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#primer3-odmiki
besedilo: »Odmiki $A_i - \bar A$: $-0{,}388$; $-0{,}198$; $-0{,}018$; $0{,}212$; $0{,}392$.« -/
theorem primer3_odmiki : ab 0 - pov ab = -0.388 ∧ ab 1 - pov ab = -0.198 ∧ ab 2 - pov ab = -0.018 ∧ ab 3 - pov ab = 0.212 ∧
    ab 4 - pov ab = 0.392 := by
  rw [p3.2.1]; norm_num [ab]

/-- Primer 3: S_xy.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#primer3-sxy
besedilo: »Mešana vsota: $S_{xy} = (-2)(-0{,}388) + (-1)(-0{,}198) + 0 + 1 \cdot 0{,}212 + 2 \cdot 0{,}392 = 0{,}776 + 0{,}198 + 0{,}212 + 0{,}784 = 1{,}970$.« -/
theorem primer3_sxy : Sxy gam ab = (-2) * (-0.388) + (-1) * (-0.198) + 0 + 1 * 0.212 + 2 * 0.392 ∧
    ((-2) * (-0.388) + (-1) * (-0.198) + 0 + 1 * 0.212 + 2 * 0.392 : ℝ) = 0.776 + 0.198 + 0.212 + 0.784 ∧
    (0.776 + 0.198 + 0.212 + 0.784 : ℝ) = 1.970 := ⟨by rw [p3.2.2.2.2]; norm_num, by norm_num, by norm_num⟩

/-- Pomožno: naklon in začetna vrednost.
pomozno -/
theorem p3_kn : koef gam ab = 0.197 ∧ zac gam ab = 0.014 := by
  have h : koef gam ab = 0.197 := by rw [koef, p3.2.2.2.2, p3.2.2.1]; norm_num
  exact ⟨h, by rw [zac, h, p3.1, p3.2.1]; norm_num⟩

/-- Primer 3: naklon in začetna vrednost.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#primer3-naklon
besedilo: »Naklon: $k = \frac{1{,}970}{10} = 0{,}197\,\mathrm{L/mg}$; začetna vrednost: $n = 0{,}408 - 0{,}197 \cdot 2 = 0{,}014$.« -/
theorem primer3_naklon : koef gam ab = 1.970 / 10 ∧ (1.970 / 10 : ℝ) = 0.197 ∧ zac gam ab = 0.408 - 0.197 * 2 ∧
    (0.408 - 0.197 * 2 : ℝ) = 0.014 := by
  rw [p3_kn.1, p3_kn.2]; norm_num

/-- Primer 3: S_yy.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#primer3-syy
besedilo: »Vsota kvadratov odmikov $A$: $S_{yy} = 0{,}150544 + 0{,}039204 + 0{,}000324 + 0{,}044944 + 0{,}153664 = 0{,}38868$.« -/
theorem primer3_syy : SK ab = 0.38868 ∧ (0.150544 + 0.039204 + 0.000324 + 0.044944 + 0.153664 : ℝ) = 0.38868 ∧
    ((-0.388) ^ 2 : ℝ) = 0.150544 ∧ ((-0.198) ^ 2 : ℝ) = 0.039204 ∧ ((-0.018) ^ 2 : ℝ) = 0.000324 ∧ (0.212 ^ 2 : ℝ) = 0.044944 ∧
    (0.392 ^ 2 : ℝ) = 0.153664 := ⟨p3.2.2.2.1, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Primer 3: korelacijski koeficient.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#primer3-r
besedilo: »Korelacijski koeficient: $r = \frac{1{,}970}{\sqrt{10 \cdot 0{,}38868}} = \frac{1{,}970}{1{,}9715} = 0{,}9992$.« -/
theorem primer3_r : rr gam ab = 1.970 / √(10 * 0.38868) ∧ |√(10 * 0.38868) - 1.9715| < 0.00005 ∧
    |(1.970 / 1.9715 : ℝ) - 0.9992| < 0.00005 ∧ |rr gam ab - 0.9992| < 0.00005 := by
  have h1 : 1.97149 < √(10 * 0.38868) := Real.lt_sqrt_of_sq_lt (by norm_num)
  have h2 : √(10 * 0.38868) < 1.9715 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  have h0 : 0 < √(10 * 0.38868 : ℝ) := by linarith
  have h : rr gam ab = 1.970 / √(10 * 0.38868) := by rw [rr, p3.2.2.1, p3.2.2.2.1, p3.2.2.2.2]
  refine ⟨h, by rw [abs_lt]; constructor <;> linarith, by rw [abs_lt]; norm_num, ?_⟩
  rw [h, abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ h0, div_lt_iff₀ h0]; constructor <;> linarith

/-- Primer 3: neznani vzorec.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#primer3-vzorec
besedilo: »Neznani vzorec: $\gamma_\mathrm{vz} = \frac{A_\mathrm{vz} - n}{k} = \frac{0{,}50 - 0{,}014}{0{,}197\,\mathrm{L/mg}} = 2{,}47\,\mathrm{mg/L}$.« -/
theorem primer3_vzorec : (0.50 - zac gam ab) / koef gam ab = (0.50 - 0.014) / 0.197 ∧ |((0.50 - 0.014) / 0.197 : ℝ) - 2.47| < 0.005 := by
  rw [p3_kn.1, p3_kn.2]; exact ⟨rfl, by rw [abs_lt]; norm_num⟩

/-- Pomožno: r² umeritvene premice.
pomozno -/
theorem p3_r2 : rr gam ab ^ 2 = 1.970 ^ 2 / (10 * 0.38868) := by
  rw [rr_sq _ _ gam_poz.1 gam_poz.2, p3.2.2.1, p3.2.2.2.1, p3.2.2.2.2]

/-- Primer 3: determinacijski koeficient.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#primer3-r2
besedilo: »Determinacijski koeficient: $r^2 = \frac{S_{xy}^2}{S_{xx}S_{yy}} = \frac{1{,}970^2}{10 \cdot 0{,}38868} = 0{,}9985$, premica pojasni $99{,}85\,\%$ razpršenosti absorbanc.« -/
theorem primer3_r2 : rr gam ab ^ 2 = Sxy gam ab ^ 2 / (SK gam * SK ab) ∧ rr gam ab ^ 2 = 1.970 ^ 2 / (10 * 0.38868) ∧
    |rr gam ab ^ 2 - 0.9985| < 0.00005 :=
  ⟨rr_sq _ _ gam_poz.1 gam_poz.2, p3_r2, by rw [p3_r2, abs_lt]; norm_num⟩

/-- Primer 3: razredčitev.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#primer3-razredcitev
besedilo: »Razredčitev: masa snovi se ne spremeni, $\gamma_0 V_1 = \gamma_\mathrm{vz} V_2$, faktor je $\frac{10{,}0\,\mathrm{mL}}{2{,}00\,\mathrm{mL}} = 5$, zato $\gamma_0 = 5 \cdot 2{,}467\,\mathrm{mg/L} = 12{,}3\,\mathrm{mg/L}$.« -/
theorem primer3_razredcitev : (∀ g0 gv : ℝ, g0 * 2.00 = gv * 10.0 ↔ g0 = 5 * gv) ∧ (10.0 / 2.00 : ℝ) = 5 ∧
    |((0.50 - 0.014) / 0.197 : ℝ) - 2.467| < 0.0005 ∧ |(5 * 2.467 : ℝ) - 12.3| < 0.05 := by
  refine ⟨fun g0 gv => ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num, by rw [abs_lt]; norm_num, by rw [abs_lt]; norm_num⟩

/-- Primer 3: nerazredčen vzorec bi bil zunaj umeritve.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#primer3-zakaj
besedilo: »nerazredčen vzorec bi imel absorbanco približno $0{,}197 \cdot 12{,}3 + 0{,}014 = 2{,}44$, kar je daleč nad največjo umeritveno vrednostjo $0{,}80$« -/
theorem primer3_zakaj : |(0.197 * 12.3 + 0.014 : ℝ) - 2.44| < 0.005 ∧ (0.80 : ℝ) < 2.44 := by rw [abs_lt]; norm_num

/-- Primer 3: odgovor.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#primer3-odgovor
besedilo: »Odgovor: premica je $A = 0{,}197\,\mathrm{L/mg} \cdot \gamma + 0{,}014$, $r = 0{,}9992$ in $r^2 = 0{,}9985$ (zelo dobra linearnost), razredčena raztopina ima $2{,}47\,\mathrm{mg/L}$, prvotni vzorec pa $12{,}3\,\mathrm{mg/L}$.« -/
theorem primer3_odgovor : koef gam ab = 0.197 ∧ zac gam ab = 0.014 ∧ |rr gam ab - 0.9992| < 0.00005 ∧ |rr gam ab ^ 2 - 0.9985| < 0.00005 ∧
    |(0.50 - zac gam ab) / koef gam ab - 2.47| < 0.005 ∧ |5 * ((0.50 - zac gam ab) / koef gam ab) - 12.3| < 0.05 := by
  refine ⟨p3_kn.1, p3_kn.2, primer3_r.2.2.2, primer3_r2.2.2, ?_, ?_⟩ <;> rw [p3_kn.1, p3_kn.2, abs_lt] <;> norm_num

/-! ## Pogoste napake -/

/-- Deljenje z n namesto z n − 1.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#napaka-deljenje
besedilo: »V Primeru 1 bi deljenje s $5$ dalo $0{,}141\,\mathrm{g}$ namesto $0{,}158\,\mathrm{g}$« -/
theorem napaka_deljenje : |√(SK tabl / 5) - 0.141| < 0.0005 ∧ |√(SK tabl / (5 - 1)) - 0.158| < 0.0005 := by
  have h1 : 0.1414 < √(0.10 / 5) := Real.lt_sqrt_of_sq_lt (by norm_num)
  have h2 : √(0.10 / 5) < 0.1415 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  exact ⟨by rw [p1_SK, abs_lt]; constructor <;> linarith, primer1_s.2⟩

/-- Brez binomskega koeficienta je napačno.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#napaka-koeficient
besedilo: »**Binomska porazdelitev brez binomskega koeficienta.** $P(X = 8) \neq 0{,}8^8 \cdot 0{,}2^2$, ker je osem uspehov med desetimi poskusi mogoče razporediti na $\binom{10}{8} = 45$ načinov.« -/
theorem napaka_koeficient : Pbin 10 0.8 8 ≠ 0.8 ^ 8 * 0.2 ^ 2 ∧
    (Finset.univ.filter fun ω : Fin 10 → Bool => uspehi ω = 8).card = Nat.choose 10 8 ∧ Nat.choose 10 8 = 45 := by
  have h : Nat.choose 10 8 = 45 := by decide
  exact ⟨by rw [bin, h]; norm_num, st_vrstnih 10 8, h⟩

/-- Vsaj in natanko.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#napaka-vsaj
besedilo: »**»Vsaj« izračunan kot »natanko«.** $P(X \ge 9) = P(X = 9) + P(X = 10)$. Pri »vsaj en« je hitreje $1 - P(X = 0)$.« -/
theorem napaka_vsaj : Pvsaj 10 0.8 9 = Pbin 10 0.8 9 + Pbin 10 0.8 10 ∧ ∀ (n : ℕ) (p : ℝ), Pvsaj n p 1 = 1 - Pbin n p 0 :=
  ⟨p2_vsaj.1, fun n p => by rw [vsaj_kompl n 1 p (by omega), Finset.sum_range_one]⟩

/-- Verjetnost točke je 0.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#napaka-tocka
besedilo: »**Verjetnost točke pri zvezni spremenljivki.** Za zvezno $X$ je $P(X = a) = 0$; smiselna je le verjetnost intervala.« -/
theorem napaka_tocka {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : Ω → ℝ) (f : ℝ → ℝ)
    (h : Zvezna P X f) (a : ℝ) : P.real {ω | X ω = a} = 0 := (h.tocka a).2.2
example := napaka_tocka mS (fun x => x) (fnor 0 1) zS 0

/-! ## Povzetek -/

/-- Povzetek: verjetnost.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#povzetek-verjetnost
besedilo: »Verjetnost: $0 \le P(A) \le 1$, $P(\bar A) = 1 - P(A)$, neodvisnost $P(A \cap B) = P(A)P(B)$.« -/
theorem povzetek_verjetnost {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (A B : Set Ω)
    (hA : MeasurableSet A) : 0 ≤ P.real A ∧ P.real A ≤ 1 ∧ P.real Aᶜ = 1 - P.real A ∧
    (IndepSet A B P → P.real (A ∩ B) = P.real A * P.real B) :=
  ⟨measureReal_nonneg, measureReal_le_one, probReal_compl_eq_one_sub hA, fun h => by
    rw [Measure.real, h.measure_inter_eq_mul, ENNReal.toReal_mul]; rfl⟩
example := povzetek_verjetnost mS (Iic 0) (Iic 1) measurableSet_Iic

/-- Povzetek: varianca.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#povzetek-varianca
besedilo: »Pričakovana vrednost $\mu = E(X)$, varianca $\sigma^2 = E(X^2) - \mu^2$, standardni odklon $\sigma$.« -/
theorem povzetek_varianca {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : Ω → ℝ) (hX : MemLp X 2 P) :
    Var[X; P] = ∫ ω, X ω ^ 2 ∂P - (∫ ω, X ω ∂P) ^ 2 := (D_formula hX).2
example := povzetek_varianca (mP 1) (fun ω => ω 0) ((vP 1).kvadrat 0)

/-- Povzetek: porazdelitve.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#povzetek-porazdelitve
besedilo: »Binomska $B(n, p)$: $E = np$, $\sigma^2 = np(1 - p)$. Poissonova: $E = \sigma^2 = \lambda$.« -/
theorem povzetek_porazdelitve (n : ℕ) (p : ℝ) (l : ℝ) : ∑ k ∈ Finset.range (n + 1), (k : ℝ) * Pbin n p k = n * p ∧
    ∑ k ∈ Finset.range (n + 1), ((k : ℝ) - n * p) ^ 2 * Pbin n p k = n * p * (1 - p) ∧
    ∑' k : ℕ, (k : ℝ) * qP l k = l ∧ ∑' k : ℕ, ((k : ℝ) - l) ^ 2 * qP l k = l :=
  ⟨(bin_ED n p).1, (bin_ED n p).2, (qP_E l).tsum_eq, (qP_D l).tsum_eq⟩

/-- Povzetek: regresija.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#povzetek-regresija
besedilo: »Linearna regresija: $k = \frac{S_{xy}}{S_{xx}}$, $n = \bar y - k\bar x$; premica gre skozi $(\bar x, \bar y)$« -/
theorem povzetek_regresija (m : ℕ) (hm : 0 < m) (x y : Fin m → ℝ) (hx : 0 < SK x) :
    (∀ k n, FF x y (Sxy x y / SK x) (pov y - Sxy x y / SK x * pov x) ≤ FF x y k n) ∧ pov y = koef x y * pov x + zac x y := by
  refine ⟨fun k n => ?_, tezisce m x y⟩
  have h := (najmanjsi_kvadrati m hm x y hx k n).2.1
  rwa [zac, koef] at h
example := povzetek_regresija 5 (by norm_num) gam ab gam_poz.1

/-! ## Naloga 1 -/

/-- Pomožno: tabelni vrednosti.
pomozno -/
theorem n1 : (0.9900 < Fi 2.33 ∧ Fi 2.33 < 0.9902) ∧ 0.9846 < Fi 2.16 ∧ Fi 2.16 < 0.98465 := by
  constructor
  · refine Fi_meje 10 _ _ _ ?_ ?_ ?_ ?_ <;> norm_num [Av, Finset.sum_range_succ, Nat.factorial]
  · refine Fi_meje 10 _ _ _ ?_ ?_ ?_ ?_ <;> norm_num [Av, Finset.sum_range_succ, Nat.factorial]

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

/-- Pomožno: kvantil 0,01 je na dve decimalki −2,33.
pomozno -/
theorem kvantil_001 : ∃ z, |z + 2.33| < 0.005 ∧ Fi z = 0.01 := by
  have h1 : 0.99 < Fi 2.335 ∧ Fi 2.335 < 1 := by
    refine Fi_meje 10 _ _ _ ?_ ?_ ?_ ?_ <;> norm_num [Av, Finset.sum_range_succ, Nat.factorial]
  have h2 : 0.98 < Fi 2.325 ∧ Fi 2.325 < 0.99 := by
    refine Fi_meje 10 _ _ _ ?_ ?_ ?_ ?_ <;> norm_num [Av, Finset.sum_range_succ, Nat.factorial]
  have a1 : Fi (-2.335) < 0.01 := by rw [Fi_sim]; linarith
  have a2 : 0.01 < Fi (-2.325) := by rw [Fi_sim]; linarith
  obtain ⟨z, _, hz⟩ := intermediate_value_Icc (by norm_num : (-2.335 : ℝ) ≤ -2.325) Fi_zv.continuousOn ⟨a1.le, a2.le⟩
  obtain ⟨a, b⟩ := Fi_obrat z 0.01 _ _ hz a1 a2
  exact ⟨z, by rw [abs_lt]; constructor <;> linarith, hz⟩

/-- Naloga 1 (a): pogoj. Zadnji del je obrat: verjetnost je natanko 0,01 le pri eni vrednosti (500 − μ)/4, ki je na dve
decimalki −2,33.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#naloga1-pogoj
besedilo: »(a) Zahtevamo $P(X < 500) = \Phi\big(\frac{500 - \mu}{4}\big) = 0{,}01$. Ker je $\Phi(-2{,}33) = 1 - 0{,}9901 = 0{,}0099 \approx 0{,}01$, mora biti $\frac{500 - \mu}{4} = -2{,}33$.« -/
theorem naloga1_pogoj {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : Ω → ℝ) (μ : ℝ)
    (h : Zvezna P X (fnor μ 4)) : P.real {ω | X ω < 500} = Fi ((500 - μ) / 4) ∧ Fi (-2.33) = 1 - Fi 2.33 ∧
    (1 - 0.9901 : ℝ) = 0.0099 ∧ |Fi (-2.33) - 0.01| < 0.0002 ∧
    ∃ z, |z + 2.33| < 0.005 ∧ (∀ y, Fi y = 0.01 ↔ y = z) ∧ (P.real {ω | X ω < 500} = 0.01 ↔ (500 - μ) / 4 = z) := by
  have h1 := n1.1
  have e : P.real {ω | X ω < 500} = Fi ((500 - μ) / 4) := by rw [h.strogo, nor_F (by norm_num) h]
  obtain ⟨z, a, b⟩ := kvantil_001
  refine ⟨e, Fi_sim _, by norm_num, ?_, z, a, fun y => by rw [← b]; exact Fi_inj.eq_iff, ?_⟩
  · rw [Fi_sim, abs_lt]; constructor <;> linarith
  · rw [e, ← b]; exact Fi_inj.eq_iff
example := naloga1_pogoj mS _ 500 (zN 500 4 (by norm_num))

/-- Naloga 1 (a): sredina.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#naloga1-sredina
besedilo: »Od tod $\mu = 500 + 2{,}33 \cdot 4 = 509{,}3\,\mathrm{g}$.« -/
theorem naloga1_sredina : (∀ μ : ℝ, (500 - μ) / 4 = -2.33 ↔ μ = 500 + 2.33 * 4) ∧ |(500 + 2.33 * 4 : ℝ) - 509.3| < 0.05 := by
  refine ⟨fun μ => ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, by rw [abs_lt]; norm_num⟩

/-- Pomožno: e^(−0,2).
pomozno -/
theorem e02 : 0.8187 < Real.exp (-0.2) ∧ Real.exp (-0.2) < 0.8188 := by
  refine exp_pribl 3 0.2 _ _ ?_ ?_ ?_ <;> norm_num [Finset.sum_range_succ, Nat.factorial]

/-- Naloga 1 (b): vsaj en prelahek.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#naloga1-vsaj
besedilo: »Prek nasprotnega dogodka: $P(Y \ge 1) = 1 - P(Y = 0) = 1 - 0{,}99^{20} = 1 - 0{,}818 = 0{,}182$. (Poissonov približek z $\lambda = 0{,}2$ da $1 - e^{-0{,}2} = 0{,}181$.)« -/
theorem naloga1_vsaj : Pvsaj 20 0.01 1 = 1 - Pbin 20 0.01 0 ∧ 1 - Pbin 20 0.01 0 = 1 - 0.99 ^ 20 ∧ |(0.99 ^ 20 : ℝ) - 0.818| < 0.0005 ∧
    (1 - 0.818 : ℝ) = 0.182 ∧ |Pvsaj 20 0.01 1 - 0.182| < 0.0005 ∧ |1 - Real.exp (-0.2) - 0.181| < 0.0005 := by
  have h1 : Pbin 20 0.01 0 = 0.99 ^ 20 := by rw [bin]; norm_num
  have h2 : Pvsaj 20 0.01 1 = 1 - Pbin 20 0.01 0 := napaka_vsaj.2 20 0.01
  have h := e02
  refine ⟨h2, by rw [h1], by rw [abs_lt]; norm_num, by norm_num, by rw [h2, h1, abs_lt]; norm_num, ?_⟩
  rw [abs_lt]; constructor <;> linarith

/-- Pomožno: normalna mera da spremenljivko z gostoto normalne porazdelitve.
pomozno -/
theorem iz_mere {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {Y : Ω → ℝ} {μ σ : ℝ} (hσ : 0 < σ) (hY : Measurable Y)
    (h : P.map Y = gaussianReal μ (va σ)) : Zvezna P Y (fnor μ σ) := by
  refine ⟨hY, fun x => (fnor_poz μ σ hσ x).le, fnor_vsota μ σ hσ, fun x => ?_⟩
  rw [← gauss_real μ σ hσ, ← h, map_measureReal_apply hY measurableSet_Iic]; rfl

/-- Pomožno: mera spremenljivke z normalno gostoto.
pomozno -/
theorem v_mero {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {Y : Ω → ℝ} {μ σ : ℝ} (hσ : 0 < σ)
    (h : Zvezna P Y (fnor μ σ)) : HasLaw Y (gaussianReal μ (va σ)) P := by
  refine ⟨h.merljiva.aemeasurable, ?_⟩
  have := (Measure.isProbabilityMeasure_map_iff (μ := P) h.merljiva.aemeasurable).mpr inferInstance
  refine Measure.ext_of_Iic _ _ fun a => ?_
  rw [← measureReal_eq_measureReal_iff, gauss_real μ σ hσ, ← h.porazdelitvena a, F, map_measureReal_apply h.merljiva measurableSet_Iic]
  rfl

/-- Pomožno: neodvisne N(μ, σ) za zglede izpolnljivosti.
pomozno -/
theorem nPs (n : ℕ) (μ σ : ℝ) (hσ : 0 < σ) (i : Fin n) : Zvezna (mP n) (fun ω => μ + σ * ω i) (fnor μ σ) := by
  refine iz_mere hσ (by fun_prop) ?_
  have hp : MeasurePreserving (fun ω : Fin n → ℝ => ω i) (mP n) (gaussianReal 0 1) := measurePreserving_eval (fun _ => gaussianReal 0 1) i
  have e : (fun ω : Fin n → ℝ => μ + σ * ω i) = (fun u => μ + u) ∘ (fun u => σ * u) ∘ fun ω => ω i := rfl
  rw [e, ← Measure.map_map (by fun_prop) (by fun_prop), ← Measure.map_map (by fun_prop) (by fun_prop), hp.map_eq,
    gaussianReal_map_const_mul, gaussianReal_map_const_add]
  congr 1
  · ring
  · ext; change σ ^ 2 * 1 = σ ^ 2; ring

/-- Naloga 1 (c): vsota in povprečje neodvisnih normalnih spremenljivk N(μᵢ, σᵢ) sta normalna.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#naloga1-normalnost
besedilo: »Vsota (in zato povprečje) neodvisnih normalnih spremenljivk je spet normalna« -/
theorem naloga1_normalnost {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (n : ℕ) (hn : 0 < n)
    (X : Fin n → Ω → ℝ) (μ σ : Fin n → ℝ) (hσ : ∀ i, 0 < σ i) (hi : iIndepFun X P) (h : ∀ i, Zvezna P (X i) (fnor (μ i) (σ i))) :
    Zvezna P (fun ω => ∑ i, X i ω) (fnor (∑ i, μ i) √(∑ i, σ i ^ 2)) ∧
    Zvezna P (fun ω => pov fun i => X i ω) (fnor (pov μ) (√(∑ i, σ i ^ 2) / n)) := by
  have n0 : (0 : ℝ) < n := by exact_mod_cast hn
  have law := fun i => v_mero (hσ i) (h i)
  have g : ∀ i, HasGaussianLaw (X i) P := fun i => (law i).hasGaussianLaw
  have L2 : ∀ i, MemLp (X i) 2 P := fun i => (g i).memLp_two
  have G := iIndepFun.hasGaussianLaw_fun_sum g hi
  have s0 : 0 < ∑ i, σ i ^ 2 := Finset.sum_pos (fun i _ => pow_pos (hσ i) 2) ⟨⟨0, hn⟩, Finset.mem_univ _⟩
  have mm : ∀ i, Measurable (X i) := fun i => (h i).merljiva
  have E1 : ∫ ω, ∑ i, X i ω ∂P = ∑ i, μ i := by
    rw [integral_finsetSum _ fun i _ => (L2 i).integrable one_le_two]
    exact Finset.sum_congr rfl fun i _ => by rw [(law i).integral_eq, integral_id_gaussianReal]
  have V1 : Var[fun ω => ∑ i, X i ω; P] = ∑ i, σ i ^ 2 := by
    have e : (fun ω => ∑ i, X i ω) = ∑ i, X i := by ext ω; rw [Finset.sum_apply]
    rw [e, IndepFun.variance_sum (fun i _ => L2 i) fun i _ j _ hij => hi.indepFun hij]
    exact Finset.sum_congr rfl fun i _ => by rw [(law i).variance_eq, variance_id_gaussianReal]; rfl
  have a : Zvezna P (fun ω => ∑ i, X i ω) (fnor (∑ i, μ i) √(∑ i, σ i ^ 2)) := by
    refine iz_mere (Real.sqrt_pos.mpr s0) (by fun_prop) ?_
    rw [G.map_eq_gaussianReal, E1, V1]
    congr 1
    ext
    rw [Real.coe_toNNReal _ s0.le]
    exact (Real.sq_sqrt s0.le).symm
  refine ⟨a, iz_mere (by positivity) (by unfold pov; fun_prop) ?_⟩
  have G2 := G.fun_smul ((n : ℝ)⁻¹)
  have e : (fun ω => (n : ℝ)⁻¹ • ∑ i, X i ω) = fun ω => pov fun i => X i ω := by
    funext ω; rw [pov, smul_eq_mul]; ring
  have e2 : (fun ω => pov fun i => X i ω) = fun ω => (n : ℝ)⁻¹ * ∑ i, X i ω := by funext ω; rw [pov]; ring
  rw [e] at G2
  rw [G2.map_eq_gaussianReal, e2, integral_const_mul, variance_const_mul, E1, V1]
  congr 1
  · rw [pov]; ring
  · ext
    rw [Real.coe_toNNReal _ (by positivity)]
    change _ = (√(∑ i, σ i ^ 2) / n) ^ 2
    rw [div_pow, Real.sq_sqrt s0.le]; ring
example := naloga1_normalnost (mP 4) 4 (by norm_num) _ (fun _ => 509.32) (fun _ => 4) (fun _ => by norm_num)
  ((vPs 4 509.32 4).neodvisne) (fun i => nPs 4 509.32 4 (by norm_num) i)

/-- Naloga 1 (c): pričakovana vrednost in standardni odklon povprečja štirih.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#naloga1-povprecje
besedilo: »povprečje $4$ mas ima $E(\bar X) = 509{,}32\,\mathrm{g}$ in $\sigma_{\bar X} = \frac{4\,\mathrm{g}}{\sqrt 4} = 2\,\mathrm{g}$« -/
theorem naloga1_povprecje {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : Fin 4 → Ω → ℝ)
    (h : Vzorec P X 509.32 (4 ^ 2)) : ∫ ω, pov (fun i => X i ω) ∂P = 509.32 ∧
    √(Var[fun ω => pov (fun i => X i ω); P]) = 4 / √4 ∧ (4 / √4 : ℝ) = 2 := by
  have h4 : √(4 : ℝ) = 2 := by rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  refine ⟨E_pov P (by norm_num) X _ (fun i => (h.kvadrat i).integrable one_le_two) h.pricakovana, ?_, by rw [h4]; norm_num⟩
  rw [h.D_pov (by norm_num), Real.sqrt_div (by norm_num), Real.sqrt_sq (by norm_num)]; norm_num
example := naloga1_povprecje (mP 4) _ (vPs 4 509.32 4)

/-- Naloga 1 (c): verjetnost za povprečje štirih neodvisnih mas N(509,32; 4).
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#naloga1-verjetnost
besedilo: »Standardizacija: $z = \frac{505 - 509{,}32}{2} = -2{,}16$, torej $P(\bar X < 505) = \Phi(-2{,}16) = 1 - 0{,}9846 = 0{,}0154$.« -/
theorem naloga1_verjetnost {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : Fin 4 → Ω → ℝ)
    (hi : iIndepFun X P) (hX : ∀ i, Zvezna P (X i) (fnor 509.32 4)) : ((505 - 509.32) / 2 : ℝ) = -2.16 ∧
    P.real {ω | pov (fun i => X i ω) < 505} = Fi (-2.16) ∧ Fi (-2.16) = 1 - Fi 2.16 ∧ (1 - 0.9846 : ℝ) = 0.0154 ∧
    |P.real {ω | pov (fun i => X i ω) < 505} - 0.0154| < 0.00005 := by
  have h := (naloga1_normalnost P 4 (by norm_num) X (fun _ => 509.32) (fun _ => 4) (fun _ => by norm_num) hi hX).2
  have h4 : √(∑ _i : Fin 4, (4 : ℝ) ^ 2) / (4 : ℕ) = 2 := by
    rw [show ∑ _i : Fin 4, (4 : ℝ) ^ 2 = 8 ^ 2 by simp; norm_num, Real.sqrt_sq (by norm_num)]; norm_num
  have h5 : pov (fun _ : Fin 4 => (509.32 : ℝ)) = 509.32 := by simp [pov]
  rw [h4, h5] at h
  have e : ((505 - 509.32) / 2 : ℝ) = -2.16 := by norm_num
  have h1 : P.real {ω | pov (fun i => X i ω) < 505} = Fi (-2.16) := by rw [h.strogo, nor_F (by norm_num) h, e]
  have h2 := n1.2
  refine ⟨e, h1, Fi_sim _, by norm_num, ?_⟩
  rw [h1, Fi_sim, abs_lt]; constructor <;> linarith
example := naloga1_verjetnost (mP 4) _ ((vPs 4 509.32 4).neodvisne) (fun i => nPs 4 509.32 4 (by norm_num) i)

/-- Naloga 1: odgovor; posamezen zavitek je pod 505 g pogosteje (nad 14 %).
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#naloga1-odgovor
besedilo: »Odgovor: (a) $\mu = 509{,}3\,\mathrm{g}$; (b) vsaj en prelahek zavitek med $20$ z verjetnostjo $0{,}182$; (c) povprečje štirih je pod $505\,\mathrm{g}$ z verjetnostjo $0{,}015$, čeprav je posamezen zavitek pod $505\,\mathrm{g}$ precej pogosteje.« -/
theorem naloga1_odgovor : |(500 + 2.33 * 4 : ℝ) - 509.3| < 0.05 ∧ |Pvsaj 20 0.01 1 - 0.182| < 0.0005 ∧ |Fi (-2.16) - 0.015| < 0.0005 ∧
    0.14 < Fi ((505 - 509.32) / 4) := by
  have h2 := n1.2
  have h3 : 0.8598 < Fi 1.08 ∧ Fi 1.08 < 0.86 := by
    refine Fi_meje 5 _ _ _ ?_ ?_ ?_ ?_ <;> norm_num [Av, Finset.sum_range_succ, Nat.factorial]
  refine ⟨naloga1_sredina.2, naloga1_vsaj.2.2.2.2.1, by rw [Fi_sim, abs_lt]; constructor <;> linarith, ?_⟩
  rw [show ((505 - 509.32) / 4 : ℝ) = -1.08 by norm_num, Fi_sim]; linarith

/-! ## Naloga 2 -/

/-- Pomožno: E in D ene poskusne spremenljivke z vrednostma 0 in 1.
pomozno -/
theorem bern {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {X : Ω → ℝ} {p : ℝ} (hm : Measurable X)
    (h01 : ∀ ω, X ω = 0 ∨ X ω = 1) (hp : P.real {ω | X ω = 1} = p) : MemLp X 2 P ∧ ∫ ω, X ω ∂P = p ∧ ∫ ω, X ω ^ 2 ∂P = p ∧
    Var[X; P] = p - p ^ 2 := by
  have hs : MeasurableSet {ω | X ω = 1} := measurableSet_eq_fun hm measurable_const
  have e : X = indicator {ω | X ω = 1} 1 := by
    ext ω; rcases h01 ω with h | h <;> simp [indicator, h]
  have h1 : ∫ ω, X ω ∂P = p := by
    rw [← hp]; conv_lhs => rw [e]
    exact integral_indicator_one hs
  have h2 : ∀ ω, X ω ^ 2 = X ω := fun ω => by rcases h01 ω with h | h <;> rw [h] <;> norm_num
  have h3 : MemLp X 2 P := MemLp.of_bound hm.aestronglyMeasurable 1 (Eventually.of_forall fun ω => by
    rcases h01 ω with h | h <;> rw [h] <;> norm_num)
  have h4 : ∫ ω, X ω ^ 2 ∂P = p := by simp_rw [h2]; exact h1
  exact ⟨h3, h1, h4, by rw [(D_formula h3).2, h1, h4]⟩

/-- Spremenljivka 0/1 za zglede: je i-ta koordinata pozitivna. -/
noncomputable def ind (n : ℕ) (i : Fin n) (ω : Fin n → ℝ) : ℝ := indicator (Ioi (0 : ℝ)) 1 (ω i)
/-- Pomožno: priča.
pomozno -/
theorem ind_ok (n : ℕ) : iIndepFun (ind n) (mP n) ∧ (∀ i, Measurable (ind n i)) ∧ ∀ i ω, ind n i ω = 0 ∨ ind n i ω = 1 := by
  have m : Measurable (indicator (Ioi (0 : ℝ)) (1 : ℝ → ℝ)) := measurable_one.indicator measurableSet_Ioi
  refine ⟨(vP n).neodvisne.comp (fun _ => indicator (Ioi (0 : ℝ)) 1) fun _ => m, fun i => m.comp (measurable_pi_apply i), fun i ω => ?_⟩
  rw [ind]; by_cases h : ω i ∈ Ioi (0 : ℝ)
  · right; rw [indicator_of_mem h]; rfl
  · left; rw [indicator_of_notMem h]

/-- Verjetnost uspeha v zgledu. -/
noncomputable def pI : ℝ := (mP 1).real {ω | ind 1 0 ω = 1}
/-- Pomožno: vsi poskusi imajo isto verjetnost.
pomozno -/
theorem ind_p (i : Fin 1) : (mP 1).real {ω | ind 1 i ω = 1} = pI := by rw [Subsingleton.elim i 0, pI]

/-- Naloga 2: E in D enega poskusa.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#naloga2-en
besedilo: »$E(X_i) = 1 \cdot p + 0 \cdot (1 - p) = p$ in, ker je $X_i^2 = X_i$, tudi $E(X_i^2) = p$, zato $D(X_i) = E(X_i^2) - E(X_i)^2 = p - p^2 = p(1 - p)$.« -/
theorem naloga2_en {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : Ω → ℝ) (p : ℝ) (hm : Measurable X)
    (h01 : ∀ ω, X ω = 0 ∨ X ω = 1) (hp : P.real {ω | X ω = 1} = p) : ∫ ω, X ω ∂P = 1 * p + 0 * (1 - p) ∧ (∀ ω, X ω ^ 2 = X ω) ∧
    ∫ ω, X ω ^ 2 ∂P = p ∧ Var[X; P] = ∫ ω, X ω ^ 2 ∂P - (∫ ω, X ω ∂P) ^ 2 ∧ Var[X; P] = p * (1 - p) := by
  obtain ⟨h1, h2, h3, h4⟩ := bern hm h01 hp
  refine ⟨by rw [h2]; ring, fun ω => ?_, h3, (D_formula h1).2, by rw [h4]; ring⟩
  rcases h01 ω with h | h <;> rw [h] <;> norm_num
example := naloga2_en (mP 1) (ind 1 0) _ ((ind_ok 1).2.1 0) ((ind_ok 1).2.2 0) rfl

/-- Naloga 2: E(X) = np.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#naloga2-e
besedilo: »Zaradi linearnosti pričakovane vrednosti je $E(X) = \sum E(X_i) = np$.« -/
theorem naloga2_e {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (n : ℕ) (X : Fin n → Ω → ℝ) (p : ℝ)
    (hm : ∀ i, Measurable (X i)) (h01 : ∀ i ω, X i ω = 0 ∨ X i ω = 1) (hp : ∀ i, P.real {ω | X i ω = 1} = p) :
    ∫ ω, ∑ i, X i ω ∂P = ∑ i, ∫ ω, X i ω ∂P ∧ ∑ i, ∫ ω, X i ω ∂P = n * p := by
  refine ⟨integral_finsetSum _ fun i _ => (bern (hm i) (h01 i) (hp i)).1.integrable one_le_two, ?_⟩
  rw [Finset.sum_congr rfl fun i _ => (bern (hm i) (h01 i) (hp i)).2.1]; simp
example := naloga2_e (mP 1) 1 (ind 1) pI ((ind_ok 1).2.1) ((ind_ok 1).2.2) ind_p

/-- Naloga 2: D(X) = np(1 − p).
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#naloga2-d
besedilo: »Ker so $X_i$ neodvisne, se variance seštevajo: $D(X) = \sum D(X_i) = np(1 - p)$.« -/
theorem naloga2_d {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (n : ℕ) (X : Fin n → Ω → ℝ) (p : ℝ)
    (hi : iIndepFun X P) (hm : ∀ i, Measurable (X i)) (h01 : ∀ i ω, X i ω = 0 ∨ X i ω = 1)
    (hp : ∀ i, P.real {ω | X i ω = 1} = p) : Var[∑ i, X i; P] = ∑ i, Var[X i; P] ∧ ∑ i, Var[X i; P] = n * p * (1 - p) := by
  refine ⟨IndepFun.variance_sum (fun i _ => (bern (hm i) (h01 i) (hp i)).1) fun i _ j _ hij => hi.indepFun hij, ?_⟩
  rw [Finset.sum_congr rfl fun i _ => (bern (hm i) (h01 i) (hp i)).2.2.2]; simp; ring
example := naloga2_d (mP 1) 1 (ind 1) pI ((ind_ok 1).1) ((ind_ok 1).2.1) ((ind_ok 1).2.2) ind_p

/-- Naloga 2: preizkus z verjetnostmi iz Primera 2.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#naloga2-preizkus
besedilo: »Preizkus s Primerom 2: $B(10;\ 0{,}8)$ ima $E(X) = 8$ in $D(X) = 1{,}6$, kar se ujema.« -/
theorem naloga2_preizkus : ∑ k ∈ Finset.range 11, (k : ℝ) * Pbin 10 0.8 k = 8 ∧
    ∑ k ∈ Finset.range 11, ((k : ℝ) - 8) ^ 2 * Pbin 10 0.8 k = 1.6 ∧
    (10 * 0.8 : ℝ) = 8 ∧ (10 * 0.8 * (1 - 0.8) : ℝ) = 1.6 := by
  refine ⟨?_, ?_, by norm_num, by norm_num⟩ <;> simp only [bin, Finset.sum_range_succ, Finset.sum_range_zero] <;>
    norm_num [Nat.choose]

/-! ## Naloga 3 -/

/-- Naloga 3 (a): nezdružljiva dogodka s pozitivnima verjetnostma nista neodvisna.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#naloga3-a
besedilo: »Za nezdružljiva dogodka je $P(A \cap B) = P(\emptyset) = 0$, za neodvisnost pa bi moralo biti $P(A)P(B) = 0$, kar pri pozitivnih verjetnostih ni res« -/
theorem naloga3_a {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (A B : Set Ω) (h : A ∩ B = ∅) (hA : 0 < P.real A)
    (hB : 0 < P.real B) : P.real (A ∩ B) = 0 ∧ P.real A * P.real B ≠ 0 ∧ P.real (A ∩ B) ≠ P.real A * P.real B := by
  have h1 : P.real (A ∩ B) = 0 := by rw [h, measureReal_empty]
  have h2 := (mul_pos hA hB).ne'
  exact ⟨h1, h2, by rw [h1]; exact h2.symm⟩
example := naloga3_a mS (Iic 0) (Iic 0)ᶜ (inter_compl_self _) (by
  have h : mS.real (Iic 0) = Fi 0 := zS.porazdelitvena 0
  have h2 := Fi_sim 0
  rw [neg_zero] at h2
  rw [h]; linarith) (by
  have h : mS.real (Iic 0) = Fi 0 := zS.porazdelitvena 0
  have h2 := Fi_sim 0
  rw [neg_zero] at h2
  rw [probReal_compl_eq_one_sub measurableSet_Iic, h]; linarith)

/-- Klasična verjetnost dogodka pri metu kocke. -/
def kocka (A : Finset (Fin 6)) : ℚ := A.card / 6

/-- Naloga 3 (a): met kocke (izid i pomeni i + 1 pik).
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#naloga3-kocka
besedilo: »$P(A \cap B) = 0 \neq \frac{1}{6} \cdot \frac{1}{6} = \frac{1}{36}$« -/
theorem naloga3_kocka : kocka ({5} ∩ {0}) = 0 ∧ kocka {5} = 1 / 6 ∧ kocka {0} = 1 / 6 ∧ (0 : ℚ) ≠ 1 / 6 * (1 / 6) ∧
    (1 / 6 * (1 / 6) : ℚ) = 1 / 36 := by
  refine ⟨?_, ?_, ?_, by norm_num, by norm_num⟩ <;> rw [kocka] <;> simp

/-- Naloga 3 (b): razčlenitev A.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#naloga3-b
besedilo: »(b) Velja. Dogodek $A$ je unija nezdružljivih $A \cap B$ in $A \cap \bar B$, zato $P(A \cap \bar B) = P(A) - P(A \cap B)$.« -/
theorem naloga3_b {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (A B : Set Ω) (hB : MeasurableSet B) :
    A = (A ∩ B) ∪ (A ∩ Bᶜ) ∧ Disjoint (A ∩ B) (A ∩ Bᶜ) ∧ P.real (A ∩ Bᶜ) = P.real A - P.real (A ∩ B) := by
  refine ⟨(inter_union_compl A B).symm, disjoint_compl_right.mono inter_subset_right inter_subset_right, ?_⟩
  have h := measureReal_inter_add_sdiff (μ := P) (s := A) hB
  rw [sdiff_eq] at h; linarith
example := naloga3_b mS (Iic 0) (Iic 1) measurableSet_Iic

/-- Naloga 3 (b): neodvisnost od nasprotnega dogodka.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#naloga3-b-sklep
besedilo: »Zaradi neodvisnosti $A$ in $B$: $P(A \cap \bar B) = P(A) - P(A)P(B) = P(A)\big(1 - P(B)\big) = P(A)P(\bar B)$.« -/
theorem naloga3_b_sklep {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (A B : Set Ω) (hB : MeasurableSet B)
    (h : P.real (A ∩ B) = P.real A * P.real B) : P.real (A ∩ Bᶜ) = P.real A - P.real A * P.real B ∧
    P.real A - P.real A * P.real B = P.real A * (1 - P.real B) ∧ P.real A * (1 - P.real B) = P.real A * P.real Bᶜ :=
  ⟨by rw [(naloga3_b P A B hB).2.2, h], by ring, by rw [probReal_compl_eq_one_sub hB]⟩
example := naloga3_b_sklep mS (Iic 0) univ MeasurableSet.univ (by rw [inter_univ, probReal_univ, mul_one])

/-! ## Drugače -/

/-- Pomožno: odvoda gostote.
pomozno -/
theorem fnor_odvoda (μ σ : ℝ) (hσ : 0 < σ) (x : ℝ) : HasDerivAt (fnor μ σ) (-(x - μ) / σ ^ 2 * fnor μ σ x) x ∧
    HasDerivAt (fun x => -(x - μ) / σ ^ 2 * fnor μ σ x) (((x - μ) ^ 2 - σ ^ 2) / σ ^ 4 * fnor μ σ x) x := by
  have h1 : HasDerivAt (fnor μ σ) (-(x - μ) / σ ^ 2 * fnor μ σ x) x := by
    have e : fnor μ σ = fun x => 1 / (σ * √(2 * Real.pi)) * Real.exp (-(x - μ) ^ 2 / (2 * σ ^ 2)) := by ext x; rw [fnor]
    rw [e]
    refine (((((((hasDerivAt_id' x).sub_const μ).fun_pow 2).fun_neg).div_const (2 * σ ^ 2)).exp).const_mul _).congr_deriv ?_
    field_simp; norm_num
  refine ⟨h1, (((((hasDerivAt_id' x).sub_const μ).fun_neg).div_const (σ ^ 2)).fun_mul h1).congr_deriv ?_⟩
  field_simp; ring

/-- Prevojni točki sta pri μ ± σ.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#prevoja
besedilo: »prevojni točki krivulje pa sta natanko pri $\mu - \sigma$ in $\mu + \sigma$« -/
theorem prevoja (μ σ : ℝ) (hσ : 0 < σ) (x : ℝ) : HasDerivAt (fun x => deriv (fnor μ σ) x) (((x - μ) ^ 2 - σ ^ 2) / σ ^ 4 * fnor μ σ x) x ∧
    (((x - μ) ^ 2 - σ ^ 2) / σ ^ 4 * fnor μ σ x = 0 ↔ x = μ - σ ∨ x = μ + σ) ∧
    (((x - μ) ^ 2 - σ ^ 2) / σ ^ 4 * fnor μ σ x < 0 ↔ μ - σ < x ∧ x < μ + σ) := by
  have e : (fun x => deriv (fnor μ σ) x) = fun x => -(x - μ) / σ ^ 2 * fnor μ σ x := by ext t; exact (fnor_odvoda μ σ hσ t).1.deriv
  have hf := fnor_poz μ σ hσ x
  have h4 : 0 < σ ^ 4 := by positivity
  refine ⟨by rw [e]; exact (fnor_odvoda μ σ hσ x).2, ?_, ?_⟩
  · rw [mul_eq_zero, or_iff_left hf.ne', div_eq_zero_iff, or_iff_left h4.ne', sub_eq_zero, sq_eq_sq_iff_eq_or_eq_neg]
    constructor
    · rintro (h | h)
      · right; linarith
      · left; linarith
    · rintro (h | h)
      · right; linarith
      · left; linarith
  · have e1 : ∀ a : ℝ, a * fnor μ σ x < 0 ↔ a < 0 := fun a =>
      ⟨fun h => lt_of_mul_lt_mul_right (by rwa [zero_mul]) hf.le, fun h => mul_neg_of_neg_of_pos h hf⟩
    rw [e1, div_lt_iff₀ h4, zero_mul, sub_neg, sq_lt_sq, abs_of_pos hσ, abs_lt]
    constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith
example := prevoja 500 4 (by norm_num) 510

/-- Stolpci B(10; 0,8). Nagnjenost v levo: tretji centralni moment je −0,96 < 0, pri p = 1/2 pa bi bil 0.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#stolpci
besedilo: »**Binomska porazdelitev** $B(10;\ 0{,}8)$ je narisana s stolpci pri $k = 0, 1, \dots, 10$. Najvišji stolpec je pri $k = 8$ ($0{,}302$), sosednja pri $k = 7$ ($0{,}201$) in $k = 9$ ($0{,}268$). Porazdelitev je nagnjena v levo, ker $p$ ni $\frac{1}{2}$.« -/
theorem stolpci : (∀ k ≤ 10, Pbin 10 0.8 k ≤ Pbin 10 0.8 8) ∧ |Pbin 10 0.8 8 - 0.302| < 0.0005 ∧ |Pbin 10 0.8 7 - 0.201| < 0.0005 ∧
    |Pbin 10 0.8 9 - 0.268| < 0.0005 ∧ ∑ k ∈ Finset.range 11, ((k : ℝ) - 8) ^ 3 * Pbin 10 0.8 k = -0.96 ∧
    ∑ k ∈ Finset.range 11, ((k : ℝ) - 5) ^ 3 * Pbin 10 (1 / 2) k = 0 := by
  refine ⟨fun k hk => ?_, primer2_osem.2.2.2.2, ?_, primer2_devet.2.2.2.2, ?_, ?_⟩
  · rw [bin, bin]; interval_cases k <;> norm_num [Nat.choose]
  · rw [bin, abs_lt]; norm_num [Nat.choose]
  · simp only [bin, Finset.sum_range_succ, Finset.sum_range_zero]; norm_num [Nat.choose]
  · simp only [bin, Finset.sum_range_succ, Finset.sum_range_zero]; norm_num [Nat.choose]
example := stolpci.1 3 (by norm_num)

/-- Kontrolna karta.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#kontrolna-karta
besedilo: »zunaj pasu $\mu \pm 3\sigma$ je le okoli $0{,}3\,\%$ tablet« -/
theorem kontrolna_karta {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : Ω → ℝ) (μ σ : ℝ) (hσ : 0 < σ)
    (h : Zvezna P X (fnor μ σ)) : |1 - P.real {ω | μ - 3 * σ ≤ X ω ∧ X ω ≤ μ + 3 * σ} - 0.003| < 0.0005 ∧ (3 * (10 / √4) : ℝ) = 15 := by
  have h3 := Fi_3
  rw [nor_pas hσ h 3 (by norm_num), show √(4 : ℝ) = 2 by rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)], abs_lt]
  refine ⟨⟨by linarith, by linarith⟩, by norm_num⟩
example := kontrolna_karta mS _ 500 4 (by norm_num) (zN 500 4 (by norm_num))

/-- Pomožno: e^(−3).
pomozno -/
theorem e3 : 0.04978 < Real.exp (-3) ∧ Real.exp (-3) < 0.04979 := by
  refine exp_pribl 9 3 _ _ ?_ ?_ ?_ <;> norm_num [Finset.sum_range_succ, Nat.factorial]

/-- Štetje razpadov.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#razpadi
besedilo: »zato je verjetnost, da v neki sekundi ne zazna nobenega, $e^{-3} = 0{,}050$, za natanko en razpad pa $3e^{-3} = 0{,}149$. Ker je $\sigma = \sqrt\lambda$, ima meritev z $N$ preštetimi sunki relativno negotovost približno $\frac{1}{\sqrt N}$: za $1\,\%$ natančnost moramo prešteti $10\,000$ sunkov« -/
theorem razpadi : (poissonMeasure 3).real {0} = Real.exp (-3) ∧ |Real.exp (-3) - 0.050| < 0.0005 ∧
    (poissonMeasure 3).real {1} = 3 * Real.exp (-3) ∧ |3 * Real.exp (-3) - 0.149| < 0.0005 ∧
    (∀ N : ℝ, 0 < N → √N / N = 1 / √N) ∧ ∀ N : ℝ, 0 < N → (1 / √N ≤ 0.01 ↔ 10000 ≤ N) := by
  have h := e3
  refine ⟨by rw [poissonMeasure_real_singleton]; norm_num, by rw [abs_lt]; constructor <;> linarith,
    by rw [poissonMeasure_real_singleton]; norm_num; ring, by rw [abs_lt]; constructor <;> linarith, fun N _ => Real.sqrt_div_self',
    fun N hN => ?_⟩
  rw [div_le_iff₀ (Real.sqrt_pos.mpr hN)]
  have : 100 ≤ √N ↔ 100 ^ 2 ≤ N := Real.le_sqrt' (by norm_num)
  constructor
  · intro h; have := this.mp (by linarith); linarith
  · intro h; have := this.mpr (by linarith); linarith
example := razpadi.2.2.2.2.2 20000 (by norm_num)

/-- Meja zaznavnosti.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#zaznavnost
besedilo: »Z naklonom iz Primera 3 in $s_\mathrm{slepi} = 0{,}004$ je $\gamma_\mathrm{LOD} = \frac{3 \cdot 0{,}004}{0{,}197\,\mathrm{L/mg}} \approx 0{,}061\,\mathrm{mg/L}$« -/
theorem zaznavnost : 3 * 0.004 / koef gam ab = 3 * 0.004 / 0.197 ∧ |(3 * 0.004 / 0.197 : ℝ) - 0.061| < 0.0005 := by
  rw [p3_kn.1]; exact ⟨rfl, by rw [abs_lt]; norm_num⟩

/-- Križanje Aa × Aa.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#genetika
besedilo: »število recesivnih potomcev med $20$ je $B(20;\ 0{,}25)$ z $E = 5$. Če jih dobimo $12$ ali več, je verjetnost tega po modelu le okoli $0{,}0009$« -/
theorem genetika : ∑ k ∈ Finset.range (20 + 1), (k : ℝ) * Pbin 20 0.25 k = 5 ∧ |Pvsaj 20 0.25 12 - 0.0009| < 0.00005 := by
  refine ⟨by rw [(bin_ED 20 0.25).1]; norm_num, ?_⟩
  rw [vsaj, show Finset.Icc 12 20 = {12, 13, 14, 15, 16, 17, 18, 19, 20} by decide, abs_lt]
  simp_rw [bin]
  norm_num [Nat.choose, Finset.sum_insert]

/-- Tablete: standardizacija.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#tablete-z
besedilo: »**Standardizacija:** $z = \frac{520 - 500}{10} = 2$ in $z = \frac{480 - 500}{10} = -2$.« -/
theorem tablete_z : ((520 - 500) / 10 : ℝ) = 2 ∧ ((480 - 500) / 10 : ℝ) = -2 := by norm_num

/-- Tablete: tabelna vrednost (meja 0,0001).
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#tablete-tabela
besedilo: »**Tabela:** $\Phi(2) = 0{,}9772$.« -/
theorem tablete_tabela : |Fi 2 - 0.9772| < 0.0001 := by
  have h := Fi_2; rw [abs_lt]; constructor <;> linarith

/-- Tablete: nad 520 mg.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#tablete-nad
besedilo: »**Nad $520\,\mathrm{mg}$:** $P(X > 520) = 1 - \Phi(2) = 1 - 0{,}9772 = 0{,}0228$, to je $2{,}3\,\%$.« -/
theorem tablete_nad {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : Ω → ℝ) (h : Zvezna P X (fnor 500 10)) :
    P.real {ω | 520 < X ω} = 1 - Fi 2 ∧ (1 - 0.9772 : ℝ) = 0.0228 ∧ |P.real {ω | 520 < X ω} - 0.0228| < 0.0001 ∧
    |P.real {ω | 520 < X ω} - 0.023| < 0.0005 := by
  have h2 := Fi_2
  have e : P.real {ω | 520 < X ω} = 1 - Fi 2 := by
    rw [(h.rep 520).1, F, nor_F (by norm_num) h, tablete_z.1]
  refine ⟨e, by norm_num, ?_, ?_⟩ <;> rw [e, abs_lt] <;> constructor <;> linarith
example := tablete_nad mS _ (zN 500 10 (by norm_num))

/-- Tablete: simetrija.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#tablete-simetrija
besedilo: »**Simetrija:** $\Phi(-2) = 1 - \Phi(2) = 0{,}0228$.« -/
theorem tablete_simetrija : Fi (-2) = 1 - Fi 2 ∧ |Fi (-2) - 0.0228| < 0.0001 := by
  have h := Fi_2; rw [Fi_sim, abs_lt]; exact ⟨rfl, by linarith, by linarith⟩

/-- Tablete: med mejama (natančno 0,9545; 0,9544 je razlika zaokroženih vrednosti).
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#tablete-med
besedilo: »**Med mejama:** $P(480 < X < 520) = \Phi(2) - \Phi(-2) = 0{,}9772 - 0{,}0228 = 0{,}9544$, to je $95{,}4\,\%$.« -/
theorem tablete_med {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : Ω → ℝ) (h : Zvezna P X (fnor 500 10)) :
    P.real {ω | 480 < X ω ∧ X ω < 520} = Fi 2 - Fi (-2) ∧ (0.9772 - 0.0228 : ℝ) = 0.9544 ∧
    |P.real {ω | 480 < X ω ∧ X ω < 520} - 0.9544| < 0.0002 ∧ |P.real {ω | 480 < X ω ∧ X ω < 520} - 0.954| < 0.001 := by
  have h2 := Fi_2
  have e : P.real {ω | 480 < X ω ∧ X ω < 520} = Fi 2 - Fi (-2) := by
    rw [h.strogo2, F_razlika P X h.merljiva _ _ (by norm_num), F, F, nor_F (by norm_num) h, nor_F (by norm_num) h, tablete_z.1, tablete_z.2]
  refine ⟨e, by norm_num, ?_, ?_⟩ <;> rw [e, Fi_sim, abs_lt] <;> constructor <;> linarith
example := tablete_med mS _ (zN 500 10 (by norm_num))

/-- Tablete: preizkus s pravilom.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#tablete-preizkus
besedilo: »**Preizkus s pravilom:** na intervalu $\mu \pm 2\sigma$ je približno $95\,\%$ vrednosti, kar se ujema.« -/
theorem tablete_preizkus {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : Ω → ℝ) (μ σ : ℝ) (hσ : 0 < σ)
    (h : Zvezna P X (fnor μ σ)) : |P.real {ω | μ - 2 * σ ≤ X ω ∧ X ω ≤ μ + 2 * σ} - 0.95| < 0.005 := (pravilo P X μ σ hσ h).2.1
example := tablete_preizkus mS _ 500 10 (by norm_num) (zN 500 10 (by norm_num))

/-- Zakaj n − 1: povprečje, varianca in razčlenitev.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#zakaj-n1
besedilo: »Naj bodo $X_1, \dots, X_n$ neodvisne z $E(X_i) = \mu$ in $D(X_i) = \sigma^2$. Tedaj je $E(\bar X) = \mu$ in $D(\bar X) = \frac{\sigma^2}{n}$, od koder sledi standardna napaka $\frac{\sigma}{\sqrt n}$. Iz razčlenitve $\sum (X_i - \mu)^2 = \sum (X_i - \bar X)^2 + n(\bar X - \mu)^2$ dobimo« -/
theorem zakaj_n1 {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (n : ℕ) (hn : 0 < n)
    (X : Fin n → Ω → ℝ) (μ σ : ℝ) (hσ : 0 ≤ σ) (h : Vzorec P X μ (σ ^ 2)) : ∫ ω, pov (fun i => X i ω) ∂P = μ ∧
    Var[fun ω => pov (fun i => X i ω); P] = σ ^ 2 / n ∧ √(σ ^ 2 / n) = σ / √n ∧
    ∀ x : Fin n → ℝ, ∑ i, (x i - μ) ^ 2 = ∑ i, (x i - pov x) ^ 2 + n * (pov x - μ) ^ 2 := by
  refine ⟨E_pov P hn X μ (fun i => (h.kvadrat i).integrable one_le_two) h.pricakovana, h.D_pov hn,
    by rw [Real.sqrt_div (sq_nonneg σ), Real.sqrt_sq hσ], fun x => ?_⟩
  have := razcep hn x μ
  rw [SK] at this; linarith
example := zakaj_n1 (mP 5) 5 (by norm_num) _ 0 2 (by norm_num) (vPs 5 0 2)

/-- Zakaj n − 1: pričakovana vsota kvadratov.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#zakaj-n1-vsota
besedilo: »$$E\left(\sum (X_i - \bar X)^2\right) = n\sigma^2 - n \cdot \frac{\sigma^2}{n} = (n - 1)\sigma^2,$$« -/
theorem zakaj_n1_vsota {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (n : ℕ) (hn : 0 < n)
    (X : Fin n → Ω → ℝ) (μ σ : ℝ) (h : Vzorec P X μ (σ ^ 2)) :
    ∫ ω, ∑ i, (X i ω - pov fun i => X i ω) ^ 2 ∂P = n * σ ^ 2 - n * (σ ^ 2 / n) ∧ n * σ ^ 2 - n * (σ ^ 2 / n) = (n - 1) * σ ^ 2 := by
  have h0 : (n : ℝ) ≠ 0 := by positivity
  have h1 : n * σ ^ 2 - n * (σ ^ 2 / n) = (n - 1) * σ ^ 2 := by field_simp
  have h2 := (h.E_SK hn).2.2
  simp_rw [SK] at h2
  exact ⟨by rw [h1, h2], h1⟩
example := zakaj_n1_vsota (mP 5) 5 (by norm_num) _ 0 2 (vPs 5 0 2)

/-- Zakaj n − 1: nepristranskost natanko pri deljenju z n − 1.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#zakaj-n1-sklep
besedilo: »zato je $E(S^2) = \sigma^2$ natanko pri deljenju z $n - 1$.« -/
theorem zakaj_n1_sklep {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (n : ℕ) (hn : 2 ≤ n)
    (X : Fin n → Ω → ℝ) (μ σ : ℝ) (hσ : 0 < σ) (h : Vzorec P X μ (σ ^ 2)) (c : ℝ) (hc : c ≠ 0) :
    ∫ ω, SK (fun i => X i ω) / c ∂P = σ ^ 2 ↔ c = n - 1 := by
  rw [integral_div, (h.E_SK (by omega)).2.2, div_eq_iff hc, mul_comm (σ ^ 2)]
  exact ⟨fun h1 => (mul_right_cancel₀ (pow_pos hσ 2).ne' h1).symm, fun h1 => by rw [h1]⟩
example := zakaj_n1_sklep (mP 5) 5 (by norm_num) _ 0 2 (by norm_num) (vPs 5 0 2) 4 (by norm_num)

/-- Pomožno: prvi in drugi parcialni odvodi vsote kvadratov F(k, n).
pomozno -/
theorem hesse {m : ℕ} (x y : Fin m → ℝ) (k n : ℝ) :
    HasDerivAt (fun t => FF x y t n) (-2 * ∑ i, x i * (y i - k * x i - n)) k ∧ HasDerivAt (fun t => FF x y k t) (-2 * ∑ i, (y i - k * x i - n)) n ∧
    HasDerivAt (fun t => -2 * ∑ i, x i * (y i - t * x i - n)) (2 * ∑ i, x i ^ 2) k ∧
    HasDerivAt (fun t => -2 * ∑ i, x i * (y i - k * x i - t)) (2 * ∑ i, x i) n ∧
    HasDerivAt (fun t => -2 * ∑ i, (y i - t * x i - n)) (2 * ∑ i, x i) k ∧
    HasDerivAt (fun t => -2 * ∑ i, (y i - k * x i - t)) (2 * m) n := by
  have dk : ∀ i, HasDerivAt (fun t => y i - t * x i - n) (-x i) k := fun i => by
    simpa using (((hasDerivAt_id k).mul_const (x i)).const_sub (y i)).sub_const n
  have dn : ∀ i, HasDerivAt (fun t => y i - k * x i - t) (-1) n := fun i => by
    simpa using (hasDerivAt_id n).const_sub (y i - k * x i)
  unfold FF
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · refine (HasDerivAt.fun_sum fun i _ => (dk i).fun_pow 2).congr_deriv ?_
    rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun i _ => ?_; push_cast; ring
  · refine (HasDerivAt.fun_sum fun i _ => (dn i).fun_pow 2).congr_deriv ?_
    rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun i _ => ?_; push_cast; ring
  · refine ((HasDerivAt.fun_sum fun i _ => (dk i).const_mul (x i)).const_mul (-2)).congr_deriv ?_
    rw [Finset.mul_sum, Finset.mul_sum]; refine Finset.sum_congr rfl fun i _ => ?_; ring
  · refine ((HasDerivAt.fun_sum fun i _ => (dn i).const_mul (x i)).const_mul (-2)).congr_deriv ?_
    rw [Finset.mul_sum, Finset.mul_sum]; refine Finset.sum_congr rfl fun i _ => ?_; ring
  · refine ((HasDerivAt.fun_sum fun i _ => dk i).const_mul (-2)).congr_deriv ?_
    rw [Finset.mul_sum, Finset.mul_sum]; refine Finset.sum_congr rfl fun i _ => ?_; ring
  · refine ((HasDerivAt.fun_sum fun i _ => dn i).const_mul (-2)).congr_deriv ?_
    simp

/-- Izpeljava regresije: drugi odvodi funkcije F (elementi Hessejeve matrike v vsaki točki), determinanta, minimum in r².
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#regresija-izpeljava
besedilo: »Hessejeva matrika funkcije $F$ je $2\begin{bmatrix} \sum x_i^2 & \sum x_i \\ \sum x_i & n \end{bmatrix}$ z determinanto $4nS_{xx} > 0$, če niso vsi $x_i$ enaki, zato je najdena točka minimum. Pri tem velja $r^2 = 1 - \frac{\sum (y_i - \hat y_i)^2}{S_{yy}}$, kjer je $\hat y_i = kx_i + n$; v Primeru 3 je $r^2 = 0{,}9985$« -/
theorem regresija_izpeljava (m : ℕ) (hm : 0 < m) (x y : Fin m → ℝ) (hx : 0 < SK x) (hy : 0 < SK y) :
    (∀ k n, HasDerivAt (fun t => FF x y t n) (-2 * ∑ i, x i * (y i - k * x i - n)) k ∧
      HasDerivAt (fun t => FF x y k t) (-2 * ∑ i, (y i - k * x i - n)) n ∧
      HasDerivAt (fun t => -2 * ∑ i, x i * (y i - t * x i - n)) (2 * ∑ i, x i ^ 2) k ∧
      HasDerivAt (fun t => -2 * ∑ i, x i * (y i - k * x i - t)) (2 * ∑ i, x i) n ∧
      HasDerivAt (fun t => -2 * ∑ i, (y i - t * x i - n)) (2 * ∑ i, x i) k ∧
      HasDerivAt (fun t => -2 * ∑ i, (y i - k * x i - t)) (2 * m) n) ∧
    (2 * ∑ i, x i ^ 2) * (2 * m) - (2 * ∑ i, x i) * (2 * ∑ i, x i) = 4 * m * SK x ∧ 0 < 4 * m * SK x ∧
    (∀ k n, FF x y (koef x y) (zac x y) ≤ FF x y k n) ∧
    rr x y ^ 2 = 1 - (∑ i, (y i - (koef x y * x i + zac x y)) ^ 2) / SK y ∧ |rr gam ab ^ 2 - 0.9985| < 0.00005 := by
  have h0 : (0 : ℝ) < m := by exact_mod_cast hm
  refine ⟨fun k n => hesse x y k n, by linarith [(racunska hm x y).2], by positivity, fun k n => (najmanjsi_kvadrati m hm x y hx k n).2.1, ?_, primer3_r2.2.2⟩
  rw [rr_delez hm x y hx hy, FF]; simp_rw [sub_sub]
example := regresija_izpeljava 5 (by norm_num) gam ab gam_poz.1 gam_poz.2

/-- Poissonov približek binomske.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#poisson-limita
besedilo: »Če gre $n \to \infty$ in $p \to 0$ tako, da je $np = \lambda$ konstanten, gre $\binom{n}{k} p^k (1 - p)^{n - k} \to \frac{\lambda^k e^{-\lambda}}{k!}$« -/
theorem poisson_limita (l : ℝ) (p : ℕ → ℝ) (h : ∀ n : ℕ, 0 < n → n * p n = l) (k : ℕ) :
    Tendsto (fun n : ℕ => (n.choose k : ℝ) * p n ^ k * (1 - p n) ^ (n - k)) atTop (𝓝 (l ^ k * Real.exp (-l) / k !)) := by
  have h1 : Tendsto (fun n : ℕ => (n : ℝ) * p n) atTop (𝓝 l) := tendsto_const_nhds.congr' (by
    filter_upwards [eventually_gt_atTop 0] with n hn using (h n hn).symm)
  have := tendsto_choose_mul_pow_of_tendsto_mul_atTop k h1
  rwa [mul_comm (Real.exp (-l))] at this
example := poisson_limita 2 (fun n => 2 / n) (fun n hn => by
  have : (n : ℝ) ≠ 0 := by positivity
  field_simp) 3

/-! ## Preveri se -/

/-- Vzorec iz kviza. -/
noncomputable def kv : Fin 4 → ℝ := ![2, 4, 4, 6]

/-- Kviz 1.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#kviz-odklon
besedilo: »$\bar x = 4$, odmiki $-2, 0, 0, 2$, vsota kvadratov $8$, $s^2 = \frac{8}{3} = 2{,}67$, $s = 1{,}63$. Vrednost $1{,}41$ dobimo z deljenjem s $4$; $2{,}67$ je varianca, ne standardni odklon.« -/
theorem kviz_odklon : pov kv = 4 ∧ SK kv = 8 ∧ SK kv / (4 - 1) = 8 / 3 ∧ |(8 / 3 : ℝ) - 2.67| < 0.005 ∧ |√(SK kv / (4 - 1)) - 1.63| < 0.005 ∧
    |√(SK kv / 4) - 1.41| < 0.005 := by
  have h1 : pov kv = 4 := by norm_num [pov, kv, Fin.sum_univ_succ]
  have h2 : SK kv = 8 := by rw [SK, h1]; norm_num [kv, Fin.sum_univ_succ]
  have a1 : 1.632 < √(8 / (4 - 1)) := Real.lt_sqrt_of_sq_lt (by norm_num)
  have a2 : √(8 / (4 - 1)) < 1.634 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  have a3 : 1.414 < √(8 / 4) := Real.lt_sqrt_of_sq_lt (by norm_num)
  have a4 : √(8 / 4) < 1.4143 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  rw [h2]
  refine ⟨h1, rfl, by norm_num, by rw [abs_lt]; norm_num, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith

/-- Kviz 2: pravilo.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#kviz-pravilo
besedilo: »Pravilo $68$–$95$–$99{,}7$: na $\mu \pm \sigma$ je $68\,\%$, na $\mu \pm 2\sigma$ $95\,\%$, na $\mu \pm 3\sigma$ $99{,}7\,\%$ vrednosti.« -/
theorem kviz_pravilo {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : Ω → ℝ) (μ σ : ℝ) (hσ : 0 < σ)
    (h : Zvezna P X (fnor μ σ)) : |P.real {ω | μ - 1 * σ ≤ X ω ∧ X ω ≤ μ + 1 * σ} - 0.68| < 0.005 ∧
    |P.real {ω | μ - 2 * σ ≤ X ω ∧ X ω ≤ μ + 2 * σ} - 0.95| < 0.005 ∧
    |P.real {ω | μ - 3 * σ ≤ X ω ∧ X ω ≤ μ + 3 * σ} - 0.997| < 0.0005 := pravilo P X μ σ hσ h
example := kviz_pravilo mS _ 500 10 (by norm_num) (zN 500 10 (by norm_num))

/-- Kviz 3: pričakovana vrednost in varianca B(20; 0,25).
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#kviz-binomska
besedilo: »$E(X) = np = 20 \cdot 0{,}25 = 5$. Število $3{,}75 = np(1 - p)$ je varianca.« -/
theorem kviz_binomska : ∑ k ∈ Finset.range (20 + 1), (k : ℝ) * Pbin 20 0.25 k = ((20 : ℕ) : ℝ) * 0.25 ∧ (20 * 0.25 : ℝ) = 5 ∧
    ∑ k ∈ Finset.range (20 + 1), ((k : ℝ) - ((20 : ℕ) : ℝ) * 0.25) ^ 2 * Pbin 20 0.25 k = ((20 : ℕ) : ℝ) * 0.25 * (1 - 0.25) ∧
    (20 * 0.25 * (1 - 0.25) : ℝ) = 3.75 := ⟨(bin_ED 20 0.25).1, by norm_num, (bin_ED 20 0.25).2, by norm_num⟩

/-- Kviz 4: r = −0,95.
trditev: UNI-ULFKKT-MAT/verjetnost-in-statistika#kviz-korelacija
besedilo: »negativni predznak pomeni negativen naklon. Premica pojasni $r^2 = 0{,}9025$, torej okoli $90\,\%$« -/
theorem kviz_korelacija : ((-0.95) ^ 2 : ℝ) = 0.9025 ∧ |(0.9025 : ℝ) - 0.90| < 0.005 ∧
    ∀ (m : ℕ) (x y : Fin m → ℝ), 0 < SK x → 0 < SK y → (rr x y < 0 ↔ koef x y < 0) := by
  refine ⟨by norm_num, by rw [abs_lt]; norm_num, fun m x y hx hy => ?_⟩
  rw [rr, koef, div_lt_iff₀ (Real.sqrt_pos.mpr (mul_pos hx hy)), div_lt_iff₀ hx, zero_mul, zero_mul]
example := kviz_korelacija.2.2 5 gam ab gam_poz.1 gam_poz.2



end Evklid.Lekcije.UNI_ULFKKT_MAT.VerjetnostInStatistika
