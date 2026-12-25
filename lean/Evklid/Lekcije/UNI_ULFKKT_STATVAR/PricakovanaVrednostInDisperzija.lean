/-
vir: content/lessons/UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija.md
sha256: 03aaac2df2a48c2d5d2e5c6e2cc5b27de5ecaeebf2872396cb18d0dc9a5258f9
Model: P je verjetnostna mera, E(X) = ∫ X dP, D(X) = `Var[X; P]`, K(X, Y) = `cov[X, Y; P]`, σ(X) = `sd P X`, ρ = `rho P X Y`.
»X ima disperzijo« je `MemLp X 2 P`. `Por P X x p` je tabela: X zavzame različne vrednosti x_i z verjetnostmi p_i z vsoto 1
(vrednosti so lahko pari, torej skupna tabela). `Zvezna P X f` je zvezna spremenljivka z gostoto f. Da se E(X) ujema z vsoto po
(števno mnogo) vrednostih oziroma z integralom x·f(x), je dokazano. Binomska spremenljivka je število uspehov, torej vsota
neodvisnih indikatorjev. Naloga 1: `Izbor` so vsa enako verjetna zaporedja štirih različnih detektorjev izmed desetih, `Ez`, `Dz`,
`Kz` pa E, D, K na njih. Dokaza z dvojno vsoto sta za končno mnogo vrednosti, sama izreka za poljubni spremenljivki.
Enote so izpuščene. Približki imajo mejo polovice zadnjega mesta.
Ni v Leanu: zgodba, risbe, simulacija elektrarn (prerazporeditev vetra), razlaga težišča in pomena, izbira modela (Poissonova
porazdelitev pri osebkih, odklon donosa kot tveganje, pretok pod sotočjem), kvalitativne trditve o tveganju in povezanosti;
od razvrščanja v kvizu so dokazane disperzije 2, 4, 8, 16.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFKKT_STATVAR.PricakovanaVrednostInDisperzija

open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped Nat NNReal

/-- Diskretna porazdelitev s končno vrednostmi: X zavzame različne vrednosti x₁, …, x_n z verjetnostmi p₁, …, p_n
(vsota 1). Vrednosti so lahko tudi pari (skupna porazdelitev). -/
structure Por {Ω V : Type*} [MeasurableSpace Ω] [MeasurableSpace V] (P : Measure Ω) (X : Ω → V) {n : ℕ}
    (x : Fin n → V) (p : Fin n → ℝ) : Prop where
  mera : IsProbabilityMeasure P
  merljiva : Measurable X
  razlicne : Function.Injective x
  verj : ∀ i, P.real {ω | X ω = x i} = p i
  vsota : ∑ i, p i = 1

/-- Zvezna slučajna spremenljivka X z gostoto f. -/
structure Zvezna {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ) (f : ℝ → ℝ) : Prop where
  mera : IsProbabilityMeasure P
  merljiva : Measurable X
  gostota : Measurable f
  nenegativna : ∀ x, 0 ≤ f x
  zakon : P.map X = volume.withDensity fun x => ENNReal.ofReal (f x)

/-- Standardni odklon σ(X) = √D(X). -/
noncomputable def sd {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ) : ℝ := √(Var[X; P])

/-- Korelacijski koeficient ρ(X, Y). -/
noncomputable def rho {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X Y : Ω → ℝ) : ℝ := cov[X, Y; P] / (sd P X * sd P Y)

/-- Pomožno: funkcija spremenljivke je skoraj gotovo vsota po vrednostih.
pomozno -/
theorem Por.ae {Ω V : Type*} [MeasurableSpace Ω] [MeasurableSpace V] [MeasurableSingletonClass V] {P : Measure Ω} {X : Ω → V}
    {n : ℕ} {x : Fin n → V} {p : Fin n → ℝ} (h : Por P X x p) (g : V → ℝ) :
    (fun ω => g (X ω)) =ᵐ[P] fun ω => ∑ i, {ω | X ω = x i}.indicator (fun _ => g (x i)) ω := by
  have := h.mera
  have hm : ∀ i, MeasurableSet {ω | X ω = x i} := fun i => h.merljiva (measurableSet_singleton _)
  have hd : Pairwise (Function.onFun Disjoint fun i => {ω | X ω = x i}) := by
    intro i j hij
    rw [Function.onFun, Set.disjoint_left]
    intro ω h1 h2
    exact hij (h.razlicne (h1.symm.trans h2))
  have h1 : P.real (⋃ i, {ω | X ω = x i}) = 1 := by
    rw [measureReal_iUnion_fintype hd hm, Finset.sum_congr rfl fun i _ => h.verj i, h.vsota]
  have h2 : ∀ᵐ ω ∂P, ω ∈ ⋃ i, {ω | X ω = x i} := by
    have h3 := probReal_compl_eq_one_sub (μ := P) (MeasurableSet.iUnion hm)
    rw [h1, sub_self] at h3
    exact mem_ae_iff.mpr ((measureReal_eq_zero_iff).mp h3)
  filter_upwards [h2] with ω hω
  obtain ⟨i, hi⟩ := Set.mem_iUnion.mp hω
  have hi' : X ω = x i := hi
  rw [Finset.sum_eq_single i]
  · rw [Set.indicator_of_mem hi, hi']
  · intro j _ hj
    exact Set.indicator_of_notMem (fun h4 => hj (h.razlicne ((show X ω = x j from h4).symm.trans hi'))) _
  · intro h5; exact absurd (Finset.mem_univ i) h5

/-- Pomožno: vsaka funkcija take spremenljivke ima vse momente.
pomozno -/
theorem Por.L2 {Ω V : Type*} [MeasurableSpace Ω] [MeasurableSpace V] [MeasurableSingletonClass V] {P : Measure Ω} {X : Ω → V}
    {n : ℕ} {x : Fin n → V} {p : Fin n → ℝ} (h : Por P X x p) (g : V → ℝ) : MemLp (fun ω => g (X ω)) 2 P := by
  have := h.mera
  refine MemLp.ae_eq (h.ae g).symm (memLp_finsetSum _ fun i _ => ?_)
  exact (memLp_const (g (x i))).indicator (show MeasurableSet {ω | X ω = x i} from h.merljiva (measurableSet_singleton _)).nullMeasurableSet

/-- Pomožno: E(g(X)) je vsota g(x_i) p_i.
pomozno -/
theorem Por.E {Ω V : Type*} [MeasurableSpace Ω] [MeasurableSpace V] [MeasurableSingletonClass V] {P : Measure Ω} {X : Ω → V}
    {n : ℕ} {x : Fin n → V} {p : Fin n → ℝ} (h : Por P X x p) (g : V → ℝ) : ∫ ω, g (X ω) ∂P = ∑ i, p i * g (x i) := by
  have := h.mera
  have hm : ∀ i, MeasurableSet {ω | X ω = x i} := fun i => h.merljiva (measurableSet_singleton _)
  rw [integral_congr_ae (h.ae g), integral_finsetSum _ fun i _ => (integrable_const _).indicator (hm i)]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [integral_indicator_const _ (hm i), h.verj i, smul_eq_mul]

/-- Pomožno: D(X) = E(X²) − E(X)² za spremenljivko s končnim drugim momentom.
pomozno -/
theorem D_rac {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {X : Ω → ℝ} (h : MemLp X 2 P) :
    Var[X; P] = ∫ ω, X ω ^ 2 ∂P - (∫ ω, X ω ∂P) ^ 2 := by
  rw [variance_eq_sub h]; rfl

/-- Pomožno: K(X, Y) = E(XY) − E(X)E(Y).
pomozno -/
theorem K_rac {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {X Y : Ω → ℝ} (h : MemLp X 2 P)
    (h' : MemLp Y 2 P) : cov[X, Y; P] = ∫ ω, X ω * Y ω ∂P - (∫ ω, X ω ∂P) * ∫ ω, Y ω ∂P := by
  rw [covariance_eq_sub h h']; rfl

/-- Pomožno: disperzija iz tabele.
pomozno -/
theorem Por.D {Ω V : Type*} [MeasurableSpace Ω] [MeasurableSpace V] [MeasurableSingletonClass V] {P : Measure Ω} {X : Ω → V}
    {n : ℕ} {x : Fin n → V} {p : Fin n → ℝ} (h : Por P X x p) (g : V → ℝ) :
    Var[fun ω => g (X ω); P] = ∑ i, p i * g (x i) ^ 2 - (∑ i, p i * g (x i)) ^ 2 := by
  have := h.mera
  rw [D_rac (h.L2 g), h.E g, h.E fun v => g v ^ 2]

/-- Pomožno: kovarianca iz tabele.
pomozno -/
theorem Por.K {Ω V : Type*} [MeasurableSpace Ω] [MeasurableSpace V] [MeasurableSingletonClass V] {P : Measure Ω} {X : Ω → V}
    {n : ℕ} {x : Fin n → V} {p : Fin n → ℝ} (h : Por P X x p) (g k : V → ℝ) : cov[fun ω => g (X ω), fun ω => k (X ω); P] =
    ∑ i, p i * (g (x i) * k (x i)) - (∑ i, p i * g (x i)) * ∑ i, p i * k (x i) := by
  have := h.mera
  rw [K_rac (h.L2 g) (h.L2 k), h.E g, h.E k, h.E fun v => g v * k v]

/-- Mera na {1, …, n} z verjetnostmi p_i, za zglede izpolnljivosti. -/
noncomputable def mD {n : ℕ} (p : Fin n → ℝ) : Measure (Fin n) := ∑ i, ENNReal.ofReal (p i) • Measure.dirac i

/-- Pomožno: priča za diskretno porazdelitev.
pomozno -/
theorem zD {V : Type*} [MeasurableSpace V] {n : ℕ} (x : Fin n → V) (p : Fin n → ℝ) (hx : Function.Injective x)
    (h0 : ∀ i, 0 ≤ p i) (h1 : ∑ i, p i = 1) : Por (mD p) x x p := by
  have e : ∀ s : Set (Fin n), mD p s = ∑ i, ENNReal.ofReal (p i) * s.indicator 1 i := by
    intro s
    rw [mD, sum_apply]
    exact Finset.sum_congr rfl fun i _ => by rw [smul_apply, Measure.dirac_apply, smul_eq_mul]
  refine ⟨⟨?_⟩, measurable_of_finite _, hx, fun i => ?_, h1⟩
  · rw [e]; simp [← ENNReal.ofReal_sum_of_nonneg fun i _ => h0 i, h1]
  · rw [Measure.real, e, Finset.sum_eq_single i]
    · simp [h0 i]
    · intro j _ hj; simp [hx.ne hj]
    · intro h; exact absurd (Finset.mem_univ i) h

/-- Pomožno: E(g(X)) je integral g·f.
pomozno -/
theorem Zvezna.E {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X : Ω → ℝ} {f : ℝ → ℝ} (h : Zvezna P X f) (g : ℝ → ℝ)
    (hg : Measurable g) : ∫ ω, g (X ω) ∂P = ∫ x, g x * f x := by
  rw [← integral_map h.merljiva.aemeasurable hg.aestronglyMeasurable, h.zakon,
    integral_withDensity_eq_integral_toReal_smul h.gostota.ennreal_ofReal (by simp)]
  refine integral_congr_ae (ae_of_all _ fun x => ?_)
  simp only [ENNReal.toReal_ofReal (h.nenegativna x), smul_eq_mul, mul_comm]

/-- Pomožno: E(g(X)) obstaja natanko tedaj, ko je g·f integrabilna.
pomozno -/
theorem Zvezna.obstaja {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X : Ω → ℝ} {f : ℝ → ℝ} (h : Zvezna P X f) (g : ℝ → ℝ)
    (hg : Measurable g) : Integrable (fun ω => g (X ω)) P ↔ Integrable fun x => g x * f x := by
  rw [← Function.comp_def, ← integrable_map_measure hg.aestronglyMeasurable h.merljiva.aemeasurable, h.zakon,
    integrable_withDensity_iff_integrable_smul' h.gostota.ennreal_ofReal (by simp)]
  refine integrable_congr (ae_of_all _ fun x => ?_)
  simp only [ENNReal.toReal_ofReal (h.nenegativna x), smul_eq_mul, mul_comm]

/-- Pomožno: disperzija iz gostote.
pomozno -/
theorem Zvezna.D {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X : Ω → ℝ} {f : ℝ → ℝ} (h : Zvezna P X f)
    (hi : Integrable fun x => x ^ 2 * f x) : MemLp X 2 P ∧ Var[X; P] = (∫ x, x ^ 2 * f x) - (∫ x, x * f x) ^ 2 := by
  have := h.mera
  have h2 : MemLp X 2 P := (memLp_two_iff_integrable_sq h.merljiva.aestronglyMeasurable).mpr
    ((h.obstaja (fun x => x ^ 2) (by fun_prop)).mpr hi)
  exact ⟨h2, by rw [D_rac h2, h.E (fun x => x ^ 2) (by fun_prop), h.E (fun x => x) measurable_id]⟩

/-- Pomožno: priča za zvezno porazdelitev je mera z gostoto f.
pomozno -/
theorem zZ (f : ℝ → ℝ) (hm : Measurable f) (h0 : ∀ x, 0 ≤ f x) (h1 : ∫ x, f x = 1) :
    Zvezna (volume.withDensity fun x => ENNReal.ofReal (f x)) (fun x => x) f := by
  refine ⟨⟨?_⟩, measurable_id, hm, h0, Measure.map_id⟩
  have hi : Integrable f := by by_contra h; rw [integral_undef h] at h1; exact zero_ne_one h1
  rw [withDensity_apply _ MeasurableSet.univ, Measure.restrict_univ, ← ofReal_integral_eq_lintegral_ofReal hi (ae_of_all _ h0),
    h1, ENNReal.ofReal_one]

/-- Pomožno: verjetnost dogodka iz tabele.
pomozno -/
theorem Por.P {Ω V : Type*} [MeasurableSpace Ω] [MeasurableSpace V] [MeasurableSingletonClass V] {P : Measure Ω} {X : Ω → V}
    {n : ℕ} {x : Fin n → V} {p : Fin n → ℝ} (h : Por P X x p) (Q : V → Prop) [DecidablePred Q] (hQ : MeasurableSet {v | Q v}) :
    P.real {ω | Q (X ω)} = ∑ i, if Q (x i) then p i else 0 := by
  have := h.mera
  have h1 := h.E fun v => if Q v then 1 else 0
  have h2 : (fun ω => if Q (X ω) then (1 : ℝ) else 0) = {ω | Q (X ω)}.indicator 1 := by
    ext ω; by_cases hq : Q (X ω) <;> simp [hq]
  rw [h2, integral_indicator_one (show MeasurableSet {ω | Q (X ω)} from h.merljiva hQ)] at h1
  rw [h1]
  exact Finset.sum_congr rfl fun i _ => by split_ifs <;> simp

/-- Mera n neodvisnih ponovitev, za zglede izpolnljivosti. -/
noncomputable def mPi (n : ℕ) {k : ℕ} (p : Fin k → ℝ) : Measure (Fin n → Fin k) := Measure.pi fun _ => mD p

/-- Pomožno: priča za n neodvisnih spremenljivk z isto porazdelitvijo.
pomozno -/
theorem zPi (n : ℕ) {k : ℕ} (x : Fin k → ℝ) (p : Fin k → ℝ) (hx : Function.Injective x) (h0 : ∀ i, 0 ≤ p i)
    (h1 : ∑ i, p i = 1) : iIndepFun (fun (i : Fin n) (ω : Fin n → Fin k) => x (ω i)) (mPi n p) ∧
    ∀ i : Fin n, Por (mPi n p) (fun ω => x (ω i)) x p := by
  have h := zD x p hx h0 h1
  have := h.mera
  refine ⟨iIndepFun_pi (X := fun _ => x) fun _ => (measurable_of_finite x).aemeasurable, fun i => ?_⟩
  have hp : MeasurePreserving (fun ω : Fin n → Fin k => ω i) (mPi n p) (mD p) := measurePreserving_eval (fun _ => mD p) i
  refine ⟨by unfold mPi; infer_instance, (measurable_of_finite x).comp hp.measurable, hx, fun j => ?_, h1⟩
  rw [← h.verj j]
  exact hp.measureReal_preimage (s := {a | x a = x j}) (Set.toFinite _).measurableSet.nullMeasurableSet

/-- Pomožno: disperzija linearne kombinacije.
pomozno -/
theorem D_komb {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {X Y : Ω → ℝ} (hX : MemLp X 2 P)
    (hY : MemLp Y 2 P) (a b : ℝ) :
    Var[fun ω => a * X ω + b * Y ω; P] = a ^ 2 * Var[X; P] + b ^ 2 * Var[Y; P] + 2 * a * b * cov[X, Y; P] := by
  rw [variance_fun_add (hX.const_mul a) (hY.const_mul b), variance_const_mul, variance_const_mul, covariance_const_mul_left,
    covariance_const_mul_right]
  ring

/-- Pomožno: pri neodvisnih spremenljivkah s pričakovano vrednostjo je E(XY) = E(X)E(Y) in kovarianca 0.
pomozno -/
theorem neodv {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {X Y : Ω → ℝ} (hX : Integrable X P)
    (hY : Integrable Y P) (h : IndepFun X Y P) :
    ∫ ω, X ω * Y ω ∂P = (∫ ω, X ω ∂P) * ∫ ω, Y ω ∂P ∧ cov[X, Y; P] = 0 := by
  have h1 : ∀ c d : ℝ, ∫ ω, (X ω - c) * (Y ω - d) ∂P = (∫ ω, (X ω - c) ∂P) * ∫ ω, (Y ω - d) ∂P := fun c d =>
    h.integral_fun_comp_mul_comp (f := fun x => x - c) (g := fun y => y - d) hX.aemeasurable hY.aemeasurable
      (by fun_prop) (by fun_prop)
  constructor
  · simpa using h1 0 0
  · rw [covariance, h1, integral_sub hX (integrable_const _)]; simp

/-- Pomožno: disperzija vsote več členov.
pomozno -/
theorem D_vec {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {n : ℕ} {X : Fin n → Ω → ℝ}
    (hX : ∀ i, MemLp (X i) 2 P) : Var[fun ω => ∑ i, X i ω; P] =
    ∑ i, Var[X i; P] + 2 * ∑ i, ∑ j ∈ Finset.univ.filter (i < ·), cov[X i, X j; P] := by
  rw [variance_fun_sum hX]
  have e : ∀ i j : Fin n, cov[X i, X j; P] = (if i = j then cov[X i, X j; P] else 0) +
      ((if i < j then cov[X i, X j; P] else 0) + if j < i then cov[X i, X j; P] else 0) := by
    intro i j
    rcases lt_trichotomy i j with h | h | h
    · simp [h, h.ne, h.not_gt]
    · simp [h]
    · simp [h, h.ne', h.not_gt]
  have s : ∑ i, ∑ j, (if j < i then cov[X i, X j; P] else 0) = ∑ i, ∑ j, if i < j then cov[X i, X j; P] else 0 := by
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by rw [covariance_comm]
  rw [Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => e i j]
  simp_rw [Finset.sum_add_distrib, s, Finset.sum_filter]
  rw [two_mul]
  congr 1
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Finset.sum_ite_eq, ite_eq_left (Finset.mem_univ i), covariance_self (hX i).aemeasurable]

/-- Pomožno: paroma nekorelirane spremenljivke; disperzije se seštejejo.
pomozno -/
theorem D_nekor {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {n : ℕ} {X : Fin n → Ω → ℝ}
    (hX : ∀ i, MemLp (X i) 2 P) (h : ∀ i j, i ≠ j → cov[X i, X j; P] = 0) : Var[fun ω => ∑ i, X i ω; P] = ∑ i, Var[X i; P] := by
  rw [D_vec hX, Finset.sum_eq_zero fun i _ => Finset.sum_eq_zero fun j hj => h i j (Finset.mem_filter.mp hj).2.ne]
  ring

/-- Pomožno: računanje z gostoto, ki je zvezna na [a, b] in 0 drugod.
pomozno -/
theorem odsek (a b : ℝ) (hab : a ≤ b) (g k : ℝ → ℝ) (hg : Continuous g) (hk : Continuous k) :
    ∫ x, g x * (if a ≤ x ∧ x ≤ b then k x else 0) = ∫ x in a..b, g x * k x ∧
    Integrable fun x => g x * (if a ≤ x ∧ x ≤ b then k x else 0) := by
  have e : (fun x => g x * (if a ≤ x ∧ x ≤ b then k x else 0)) = (Icc a b).indicator fun x => g x * k x := by
    ext x
    by_cases h : a ≤ x ∧ x ≤ b
    · rw [ite_eq_left h, Set.indicator_of_mem (show x ∈ Icc a b from h)]
    · rw [ite_eq_right h, Set.indicator_of_notMem (show x ∉ Icc a b from h), mul_zero]
  rw [e]
  refine ⟨?_, ?_⟩
  · rw [integral_indicator measurableSet_Icc, integral_Icc_eq_integral_Ioc, intervalIntegral.integral_of_le hab]
  · exact (integrable_indicator_iff measurableSet_Icc).mpr (hg.mul hk).continuousOn.integrableOn_Icc

/-- Gostota enakomerne porazdelitve na [a, b]. -/
noncomputable def fen (a b x : ℝ) : ℝ := if a ≤ x ∧ x ≤ b then 1 / (b - a) else 0

/-- Gostota eksponentne porazdelitve s parametrom l (= λ). -/
noncomputable def fexp (l x : ℝ) : ℝ := if 0 ≤ x then l * Real.exp (-(l * x)) else 0

/-- Gostota deleža vode iz primera 4: 2x na [0, 1]. -/
noncomputable def flin (x : ℝ) : ℝ := if 0 ≤ x ∧ x ≤ 1 then 2 * x else 0

/-- Gostota normalne porazdelitve N(μ, σ). -/
noncomputable def fnor (μ σ x : ℝ) : ℝ := 1 / (σ * √(2 * Real.pi)) * Real.exp (-(x - μ) ^ 2 / (2 * σ ^ 2))

/-- Cauchyjeva gostota. -/
noncomputable def fcau (x : ℝ) : ℝ := 1 / (Real.pi * (1 + x ^ 2))

/-- Pomožno: x^n e^(−λx) gre proti 0.
pomozno -/
theorem exp_lim (l : ℝ) (hl : 0 < l) (n : ℕ) : Tendsto (fun x : ℝ => x ^ n * Real.exp (-(l * x))) atTop (𝓝 0) := by
  have h := ((Real.tendsto_pow_mul_exp_neg_atTop_nhds_zero n).comp (tendsto_id.const_mul_atTop hl)).const_mul ((l ^ n)⁻¹)
  rw [mul_zero] at h
  refine h.congr fun x => ?_
  have : l ^ n ≠ 0 := by positivity
  simp only [Function.comp_apply, id, mul_pow]
  field_simp

/-- Pomožno: x^n e^(−λx) je integrabilna na (0, ∞).
pomozno -/
theorem exp_int (l : ℝ) (hl : 0 < l) (n : ℕ) : IntegrableOn (fun x : ℝ => x ^ n * Real.exp (-(l * x))) (Ioi 0) := by
  have h := integrableOn_rpow_mul_exp_neg_mul_rpow (p := 1) (s := n) (b := l)
    (by have : (0 : ℝ) ≤ n := n.cast_nonneg
        linarith) one_pos hl
  refine h.congr_fun (fun x _ => ?_) measurableSet_Ioi
  simp only [Real.rpow_natCast, Real.rpow_one, neg_mul]

/-- Pomožno: integracija po delih, λ∫x^(n+1) e^(−λx) = (n + 1)∫x^n e^(−λx).
pomozno -/
theorem exp_delno (l : ℝ) (hl : 0 < l) (n : ℕ) : ∫ x in Ioi (0 : ℝ), x ^ (n + 1) * (l * Real.exp (-(l * x))) =
    (n + 1) * ∫ x in Ioi (0 : ℝ), x ^ n * Real.exp (-(l * x)) := by
  have hd : ∀ x ∈ Ici (0 : ℝ), HasDerivAt (fun x : ℝ => -(x ^ (n + 1) * Real.exp (-(l * x))))
      (x ^ (n + 1) * (l * Real.exp (-(l * x))) - (n + 1) * (x ^ n * Real.exp (-(l * x)))) x := by
    intro x _
    have h1 := (hasDerivAt_pow (n + 1) x).fun_mul (((hasDerivAt_id' x).const_mul l).fun_neg.exp)
    refine h1.fun_neg.congr_deriv ?_
    simp only [Nat.add_sub_cancel]; push_cast; ring
  have i1 : IntegrableOn (fun x : ℝ => x ^ (n + 1) * (l * Real.exp (-(l * x)))) (Ioi 0) :=
    IntegrableOn.congr_fun ((exp_int l hl (n + 1)).const_mul l) (fun x _ => by ring) measurableSet_Ioi
  have i2 : IntegrableOn (fun x : ℝ => (n + 1) * (x ^ n * Real.exp (-(l * x)))) (Ioi 0) := (exp_int l hl n).const_mul _
  have h := integral_Ioi_of_hasDerivAt_of_tendsto' hd (i1.sub i2) (by simpa using (exp_lim l hl (n + 1)).neg)
  rw [integral_sub i1 i2, integral_const_mul] at h
  simp at h
  linarith

/-- Pomožno: ∫ e^(−λx) = 1/λ.
pomozno -/
theorem exp_nic (l : ℝ) (hl : 0 < l) : ∫ x in Ioi (0 : ℝ), Real.exp (-(l * x)) = 1 / l := by
  have hd : ∀ x ∈ Ici (0 : ℝ), HasDerivAt (fun x : ℝ => -(1 / l) * Real.exp (-(l * x))) (Real.exp (-(l * x))) x := by
    intro x _
    refine ((((hasDerivAt_id' x).const_mul l).fun_neg.exp).const_mul (-(1 / l))).congr_deriv ?_
    field_simp
  have h := integral_Ioi_of_hasDerivAt_of_tendsto' hd (by simpa using exp_int l hl 0)
    (by simpa using (exp_lim l hl 0).const_mul (-(1 / l)))
  rw [h]; simp

/-- Pomožno: integral z eksponentno gostoto.
pomozno -/
theorem fexp_E (l : ℝ) (g : ℝ → ℝ) : (fun x => g x * fexp l x) = (Ici 0).indicator (fun x => g x * (l * Real.exp (-(l * x)))) ∧
    ∫ x, g x * fexp l x = ∫ x in Ioi (0 : ℝ), g x * (l * Real.exp (-(l * x))) := by
  have e : (fun x => g x * fexp l x) = (Ici 0).indicator (fun x => g x * (l * Real.exp (-(l * x)))) := by
    ext x
    by_cases h : 0 ≤ x
    · rw [fexp, ite_eq_left h, Set.indicator_of_mem (show x ∈ Ici 0 from h)]
    · rw [fexp, ite_eq_right h, Set.indicator_of_notMem (show x ∉ Ici 0 from h), mul_zero]
  exact ⟨e, by rw [e, integral_indicator measurableSet_Ici, integral_Ici_eq_integral_Ioi]⟩

/-- Pomožno: x^n krat eksponentna gostota je integrabilna.
pomozno -/
theorem fexp_int (l : ℝ) (hl : 0 < l) (n : ℕ) : Integrable fun x => x ^ n * fexp l x := by
  rw [(fexp_E l fun x => x ^ n).1, integrable_indicator_iff measurableSet_Ici, integrableOn_Ici_iff_integrableOn_Ioi]
  exact IntegrableOn.congr_fun ((exp_int l hl n).const_mul l) (fun x _ => by ring) measurableSet_Ioi

/-- Pomožno: priča za eksponentno porazdelitev.
pomozno -/
theorem zExp (l : ℝ) (hl : 0 < l) : Zvezna (volume.withDensity fun x => ENNReal.ofReal (fexp l x)) (fun x => x) (fexp l) := by
  refine zZ _ ?_ (fun x => by unfold fexp; split_ifs <;> positivity) ?_
  · exact Measurable.ite measurableSet_Ici (by fun_prop) measurable_const
  · have := (fexp_E l fun _ => 1).2
    simp only [one_mul] at this
    rw [this, integral_const_mul, exp_nic l hl]; field_simp

/-- Pomožno: E in D eksponentne porazdelitve.
pomozno -/
theorem exp_ED {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X : Ω → ℝ} {l : ℝ} (hl : 0 < l) (h : Zvezna P X (fexp l)) :
    ∫ ω, X ω ∂P = 1 / l ∧ ∫ ω, X ω ^ 2 ∂P = 2 / l ^ 2 ∧ Var[X; P] = 1 / l ^ 2 := by
  have a : ∫ x in Ioi (0 : ℝ), x * (l * Real.exp (-(l * x))) = 1 / l := by
    have := exp_delno l hl 0
    simp only [zero_add, pow_one, pow_zero, one_mul, Nat.cast_zero] at this
    rw [this, exp_nic l hl]
  have b : ∫ x in Ioi (0 : ℝ), x ^ 2 * (l * Real.exp (-(l * x))) = 2 / l ^ 2 := by
    have := exp_delno l hl 1
    simp only [pow_one, Nat.cast_one] at this
    have c : ∫ x in Ioi (0 : ℝ), x * (l * Real.exp (-(l * x))) = l * ∫ x in Ioi (0 : ℝ), x * Real.exp (-(l * x)) := by
      rw [← integral_const_mul]; congr 1; ext x; ring
    have d : ∫ x in Ioi (0 : ℝ), x * Real.exp (-(l * x)) = 1 / l ^ 2 := by
      rw [c] at a; field_simp at a ⊢; linarith
    rw [show (2 : ℕ) = 1 + 1 from rfl, this, d]; ring
  have e1 : ∫ ω, X ω ∂P = 1 / l := by
    rw [h.E (fun x => x) measurable_id, (fexp_E l fun x => x).2, a]
  have e2 : ∫ ω, X ω ^ 2 ∂P = 2 / l ^ 2 := by
    rw [h.E (fun x => x ^ 2) (by fun_prop), (fexp_E l fun x => x ^ 2).2, b]
  have := h.mera
  refine ⟨e1, e2, ?_⟩
  rw [D_rac (h.D (fexp_int l hl 2)).1, e1, e2]; ring

/-- Pomožno: priča za enakomerno porazdelitev.
pomozno -/
theorem zEn (a b : ℝ) (hab : a < b) : Zvezna (volume.withDensity fun x => ENNReal.ofReal (fen a b x)) (fun x => x) (fen a b) := by
  have : 0 < b - a := sub_pos.mpr hab
  refine zZ _ ?_ (fun x => by unfold fen; split_ifs <;> positivity) ?_
  · exact Measurable.ite measurableSet_Icc measurable_const measurable_const
  · have := (odsek a b hab.le (fun _ => 1) (fun _ => 1 / (b - a)) (by fun_prop) (by fun_prop)).1
    simp only [one_mul] at this
    unfold fen
    rw [this, intervalIntegral.integral_const, smul_eq_mul]; field_simp

/-- Pomožno: priča za gostoto 2x.
pomozno -/
theorem zLin : Zvezna (volume.withDensity fun x => ENNReal.ofReal (flin x)) (fun x => x) flin := by
  refine zZ _ ?_ (fun x => by unfold flin; split_ifs with h; · linarith [h.1]
                              · exact le_rfl) ?_
  · exact Measurable.ite measurableSet_Icc (by fun_prop) measurable_const
  · have := (odsek 0 1 zero_le_one (fun _ => 1) (fun x => 2 * x) (by fun_prop) (by fun_prop)).1
    simp only [one_mul] at this
    unfold flin
    rw [this, intervalIntegral.integral_const_mul, integral_id]; norm_num

/-- Pomožno: gostota N(μ, σ) je Mathlibova normalna mera.
pomozno -/
theorem fnor_mera (μ σ : ℝ) (hσ : 0 < σ) :
    (volume.withDensity fun x => ENNReal.ofReal (fnor μ σ x)) = gaussianReal μ (Real.toNNReal (σ ^ 2)) := by
  have h0 : Real.toNNReal (σ ^ 2) ≠ 0 := (Real.toNNReal_pos.mpr (by positivity)).ne'
  rw [gaussianReal_of_var_ne_zero μ h0]
  congr 1
  ext x
  rw [gaussianPDF, gaussianPDFReal, Real.coe_toNNReal _ (sq_nonneg σ), fnor, Real.sqrt_mul (by positivity) (σ ^ 2),
    Real.sqrt_sq hσ.le, one_div, mul_comm σ]

/-- Pomožno: priča za normalno porazdelitev.
pomozno -/
theorem zNor (μ σ : ℝ) (hσ : 0 < σ) : Zvezna (gaussianReal μ (Real.toNNReal (σ ^ 2))) (fun x => x) (fnor μ σ) :=
  ⟨inferInstance, measurable_id, by unfold fnor; fun_prop, fun x => by unfold fnor; positivity,
    by rw [fnor_mera μ σ hσ]; exact Measure.map_id⟩

/-- Pomožno: iz Σ (k-ta Poissonova verjetnost) = 1 sledijo E(X) = λ, E(X²) = λ² + λ.
pomozno -/
theorem poisson_vsoti (r : ℝ≥0) : HasSum (fun n : ℕ => Real.exp (-r) * r ^ n / (n ! : ℝ) * n) r ∧
    HasSum (fun n : ℕ => Real.exp (-r) * r ^ n / (n ! : ℝ) * (n : ℝ) ^ 2) (r ^ 2 + r) := by
  have h0 := hasSum_one_poissonMeasure r
  have h1 : HasSum (fun n : ℕ => Real.exp (-r) * r ^ n / (n ! : ℝ) * n) r := by
    rw [← hasSum_nat_add_iff' 1]
    have h2 := h0.mul_left (r : ℝ)
    simp only [Finset.range_one, Finset.sum_singleton, Nat.cast_zero, mul_zero, sub_zero]
    rw [mul_one] at h2
    refine h2.congr_fun fun n => ?_
    rw [Nat.factorial_succ]; push_cast
    have : (n ! : ℝ) ≠ 0 := by positivity
    field_simp
    ring
  refine ⟨h1, ?_⟩
  rw [← hasSum_nat_add_iff' 1]
  have h2 := (h1.mul_left (r : ℝ)).add (h0.mul_left (r : ℝ))
  simp only [Finset.range_one, Finset.sum_singleton, Nat.cast_zero]
  rw [mul_one, ← pow_two] at h2
  convert h2 using 1
  · ext n
    rw [Nat.factorial_succ]; push_cast
    have : (n ! : ℝ) ≠ 0 := by positivity
    field_simp
    ring
  · ring

/-- Dnevna energija sonca (MWh). -/
def sonce : Fin 5 → ℝ := ![8, 2, 6, 4, 10]
/-- Dnevna energija vetra (MWh). -/
def veter : Fin 5 → ℝ := ![3, 7, 6, 6, 3]
/-- Pari (sonce, veter) po dnevih. -/
def dnevi : Fin 5 → ℝ × ℝ := fun i => (sonce i, veter i)
/-- Vsak dan ima težo 1/5. -/
noncomputable def petina : Fin 5 → ℝ := fun _ => 1 / 5

/-- Pomožno: priča za elektrarni.
pomozno -/
theorem zEl : Por (mD petina) dnevi dnevi petina := by
  refine zD _ _ ?_ (fun _ => by norm_num [petina]) (by norm_num [petina])
  intro i j h
  have h1 := congrArg Prod.fst h
  revert h1
  fin_cases i <;> fin_cases j <;> norm_num [dnevi, sonce]

/-- Vrednosti in verjetnosti varnostnih izklopov. -/
noncomputable def xIz : Fin 4 → ℝ := ![0, 1, 2, 3]
/-- Verjetnosti števila izklopov. -/
noncomputable def pIz : Fin 4 → ℝ := ![0.5, 0.3, 0.15, 0.05]
/-- Število analiz v primeru 2. -/
noncomputable def xAn : Fin 4 → ℝ := ![1, 2, 3, 4]
/-- Verjetnosti števila analiz. -/
noncomputable def pAn : Fin 4 → ℝ := ![0.2, 0.4, 0.3, 0.1]
/-- Skupna tabela donosov (X, Y) v primeru 3. -/
noncomputable def xDo : Fin 6 → ℝ × ℝ := ![(1, 0), (1, 2), (1, 4), (3, 0), (3, 2), (3, 4)]
/-- Verjetnosti celic v primeru 3. -/
noncomputable def pDo : Fin 6 → ℝ := ![0.1, 0.1, 0.3, 0.2, 0.2, 0.1]
/-- Vrednosti −1, 0, 1 iz protiprimera. -/
noncomputable def xTri : Fin 3 → ℝ := ![-1, 0, 1]
/-- Verjetnosti 1/3. -/
noncomputable def tretjina : Fin 3 → ℝ := fun _ => 1 / 3

/-- Pomožno: priča za izklope.
pomozno -/
theorem zIz : Por (mD pIz) xIz xIz pIz := by
  refine zD _ _ ?_ ?_ (by norm_num [pIz, Fin.sum_univ_succ])
  · intro i j; fin_cases i <;> fin_cases j <;> norm_num [xIz]
  · intro i; fin_cases i <;> norm_num [pIz]

/-- Pomožno: priča za analize.
pomozno -/
theorem zAn : Por (mD pAn) xAn xAn pAn := by
  refine zD _ _ ?_ ?_ (by norm_num [pAn, Fin.sum_univ_succ])
  · intro i j; fin_cases i <;> fin_cases j <;> norm_num [xAn]
  · intro i; fin_cases i <;> norm_num [pAn]

/-- Pomožno: priča za donosa.
pomozno -/
theorem zDo : Por (mD pDo) xDo xDo pDo := by
  refine zD _ _ ?_ ?_ (by norm_num [pDo, Fin.sum_univ_succ])
  · intro i j; fin_cases i <;> fin_cases j <;> norm_num [xDo]
  · intro i; fin_cases i <;> norm_num [pDo]

/-- Pomožno: priča za protiprimer.
pomozno -/
theorem zTri : Por (mD tretjina) xTri xTri tretjina := by
  refine zD _ _ ?_ (fun _ => by norm_num [tretjina]) (by norm_num [tretjina])
  intro i j; fin_cases i <;> fin_cases j <;> norm_num [xTri]

/-- Pomožno: priča z dvema enako verjetnima vrednostma −s in s (s = 1, 12 …).
pomozno -/
theorem zPm (n : ℕ) (s : ℝ) (hs : 0 < s) : iIndepFun (fun (i : Fin n) (ω : Fin n → Fin 2) => (![-s, s] : Fin 2 → ℝ) (ω i))
    (mPi n ![1 / 2, 1 / 2]) ∧ ∀ i : Fin n, Por (mPi n ![1 / 2, 1 / 2]) (fun ω => (![-s, s] : Fin 2 → ℝ) (ω i)) ![-s, s]
      ![1 / 2, 1 / 2] := by
  refine zPi n _ _ ?_ (fun i => by fin_cases i <;> norm_num) (by norm_num [Fin.sum_univ_succ])
  intro i j
  fin_cases i <;> fin_cases j <;> simp <;> (intro h; linarith)

/-- Pomožno: ±s ima končen drugi moment, E = 0 in D = s².
pomozno -/
theorem zPm_D (n : ℕ) (s : ℝ) (hs : 0 < s) (i : Fin n) :
    MemLp (fun ω : Fin n → Fin 2 => (![-s, s] : Fin 2 → ℝ) (ω i)) 2 (mPi n ![1 / 2, 1 / 2]) ∧
    ∫ ω, (![-s, s] : Fin 2 → ℝ) (ω i) ∂(mPi n ![1 / 2, 1 / 2]) = 0 ∧
    Var[fun ω : Fin n → Fin 2 => (![-s, s] : Fin 2 → ℝ) (ω i); mPi n ![1 / 2, 1 / 2]] = s ^ 2 := by
  have h := (zPm n s hs).2 i
  refine ⟨h.L2 fun x => x, (h.E fun x => x).trans ?_, (h.D fun x => x).trans ?_⟩
  · simp [Fin.sum_univ_succ]
  · simp [Fin.sum_univ_succ]; ring

instance (n : ℕ) : IsProbabilityMeasure (mPi n ![1 / 2, 1 / 2]) := by
  have : IsProbabilityMeasure (mD ![1 / 2, 1 / 2]) :=
    (zD (V := ℝ) ![0, 1] ![1 / 2, 1 / 2] (by intro i j; fin_cases i <;> fin_cases j <;> norm_num)
      (fun i => by fin_cases i <;> norm_num) (by norm_num [Fin.sum_univ_succ])).mera
  unfold mPi; infer_instance

/-- Pomožno: meje za kvadratni koren.
pomozno -/
theorem koren (a lo hi : ℝ) (h0 : 0 ≤ lo) (h1 : 0 < hi) (h2 : lo ^ 2 < a) (h3 : a < hi ^ 2) : lo < √a ∧ √a < hi :=
  ⟨(Real.lt_sqrt h0).mpr h2, (Real.sqrt_lt' h1).mpr h3⟩

/-! ## Zakaj se tega učimo in Razlaga -/

/-- Uvodna tabela: povprečja in obsegi nihanja.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#uvod-povprecja
besedilo: »Povprečji sta 6 in 5, povprečje vsote je 11. Tu ni presenečenja. Čudno pa je nihanje: sonce niha med 2 in 10, veter med 3 in 7, skupna energija pa samo med 9 in 13.« -/
theorem uvod_povprecja : (∑ i, sonce i) / 5 = 6 ∧ (∑ i, veter i) / 5 = 5 ∧ (∑ i, (sonce i + veter i)) / 5 = 11 ∧
    ((∀ i, 2 ≤ sonce i ∧ sonce i ≤ 10) ∧ (∃ i, sonce i = 2) ∧ ∃ i, sonce i = 10) ∧
    ((∀ i, 3 ≤ veter i ∧ veter i ≤ 7) ∧ (∃ i, veter i = 3) ∧ ∃ i, veter i = 7) ∧
    ((∀ i, 9 ≤ sonce i + veter i ∧ sonce i + veter i ≤ 13) ∧ (∃ i, sonce i + veter i = 9) ∧ ∃ i, sonce i + veter i = 13) := by
  refine ⟨by norm_num [sonce, Fin.sum_univ_succ], by norm_num [veter, Fin.sum_univ_succ],
    by norm_num [sonce, veter, Fin.sum_univ_succ], ⟨fun i => ?_, ⟨1, ?_⟩, ⟨4, ?_⟩⟩, ⟨fun i => ?_, ⟨0, ?_⟩, ⟨1, ?_⟩⟩,
    ⟨fun i => ?_, ⟨1, ?_⟩, ⟨4, ?_⟩⟩⟩
  all_goals first
    | (fin_cases i <;> norm_num [sonce, veter])
    | norm_num [sonce, veter]

/-- Vrstice uvodne tabele: skupna energija po dnevih je 11, 9, 12, 10, 13.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#uvod-vsote
besedilo: »| 1 | 8 | 3 | 11 | | 2 | 2 | 7 | 9 | | 3 | 6 | 6 | 12 | | 4 | 4 | 6 | 10 | | 5 | 10 | 3 | 13 |« -/
theorem uvod_vsote : (fun i => sonce i + veter i) = ![11, 9, 12, 10, 13] := by
  ext i; fin_cases i <;> norm_num [sonce, veter]

/-- Izklopi v 100 dneh.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#izklopi-100
besedilo: »V 100 dneh pričakujemo približno 50 dni brez izklopa, 30 dni z enim, 15 z dvema in 5 s tremi. To je skupaj $30 + 30 + 15 = 75$ izklopov, torej 0,75 na dan.« -/
theorem izklopi_100 : (100 * 0.5 : ℝ) = 50 ∧ (100 * 0.3 : ℝ) = 30 ∧ (100 * 0.15 : ℝ) = 15 ∧ (100 * 0.05 : ℝ) = 5 ∧
    (30 * 1 + 15 * 2 + 5 * 3 : ℝ) = 30 + 30 + 15 ∧ (30 + 30 + 15 : ℝ) = 75 ∧ (75 / 100 : ℝ) = 0.75 ∧
    ∑ i, pIz i * xIz i = 0.75 := by
  norm_num [pIz, xIz, Fin.sum_univ_succ]

/-- Pomožno: E(g(X)) za spremenljivko s števno vrednostmi x₀, x₁, …
pomozno -/
theorem stevna {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {X : Ω → ℝ} (hX : Measurable X)
    {x : ℕ → ℝ} (hx : Function.Injective x) (hv : ∀ ω, ∃ k, X ω = x k) (g : ℝ → ℝ) (hg : Integrable (fun ω => g (X ω)) P) :
    ∫ ω, g (X ω) ∂P = ∑' k, g (x k) * P.real {ω | X ω = x k} := by
  have hm : ∀ k, MeasurableSet {ω | X ω = x k} := fun k => hX (measurableSet_singleton _)
  have hd : Pairwise (Function.onFun Disjoint fun k => {ω | X ω = x k}) := by
    intro i j hij
    rw [Function.onFun, Set.disjoint_left]
    intro ω h1 h2
    exact hij (hx (h1.symm.trans h2))
  have hu : ⋃ k, {ω | X ω = x k} = univ := by
    ext ω; simp only [mem_iUnion, mem_ofPred_eq, mem_univ, iff_true]; exact hv ω
  have h := integral_iUnion hm hd (f := fun ω => g (X ω)) (μ := P) (by rw [hu]; exact hg.integrableOn)
  rw [hu, setIntegral_univ] at h
  rw [h]
  refine tsum_congr fun k => ?_
  rw [setIntegral_congr_fun (hm k) (g := fun _ => g (x k)) (fun ω (hω : X ω = x k) => by simp only [hω]), setIntegral_const,
    smul_eq_mul, mul_comm]

/-- Definicija E(X) za diskretno spremenljivko: integral po meri je vsota po vrednostih (tudi pri števno mnogo
vrednostih); E(X) obstaja natanko tedaj, ko vrsta absolutno konvergira.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#e-diskretna
besedilo: »$$E(X) = \sum_k x_k\, P(X = x_k)$$« -/
theorem e_diskretna {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : Ω → ℝ) (hX : Measurable X)
    (x : ℕ → ℝ) (hx : Function.Injective x) (hv : ∀ ω, ∃ k, X ω = x k) :
    (Integrable X P ↔ Summable fun k => |x k| * P.real {ω | X ω = x k}) ∧
    (Integrable X P → ∫ ω, X ω ∂P = ∑' k, x k * P.real {ω | X ω = x k}) := by
  refine ⟨?_, fun hE => stevna hX hx hv (fun x => x) hE⟩
  have hm : ∀ k, MeasurableSet {ω | X ω = x k} := fun k => hX (measurableSet_singleton _)
  have hd : Pairwise (Function.onFun Disjoint fun k => {ω | X ω = x k}) := by
    intro i j hij
    rw [Function.onFun, Set.disjoint_left]
    intro ω h1 h2
    exact hij (hx (h1.symm.trans h2))
  have hu : ⋃ k, {ω | X ω = x k} = univ := by
    ext ω; simp only [mem_iUnion, mem_ofPred_eq, mem_univ, iff_true]; exact hv ω
  have h : ∫⁻ ω, ‖X ω‖ₑ ∂P = ∑' k, ENNReal.ofReal (|x k| * P.real {ω | X ω = x k}) := by
    rw [← setLIntegral_univ, ← hu, lintegral_iUnion hm hd]
    refine tsum_congr fun k => ?_
    rw [setLIntegral_congr_fun (hm k) (g := fun _ => ‖x k‖ₑ) (fun ω (hω : X ω = x k) => by simp only [hω]),
      setLIntegral_const, ENNReal.ofReal_mul (abs_nonneg _), ofReal_measureReal, Real.eNorm_eq_ofReal_abs]
  have h0 : ∀ k, 0 ≤ |x k| * P.real {ω | X ω = x k} := fun k => by positivity
  constructor
  · intro hi
    have h1 : ∫⁻ ω, ‖X ω‖ₑ ∂P ≠ ⊤ := (hasFiniteIntegral_iff_eNorm.mp hi.2).ne
    rw [h] at h1
    exact (ENNReal.summable_toReal h1).congr fun k => ENNReal.toReal_ofReal (h0 k)
  · intro hs
    refine ⟨hX.aestronglyMeasurable, hasFiniteIntegral_iff_eNorm.mpr ?_⟩
    rw [h]
    exact hs.tsum_ofReal_lt_top
example := (e_diskretna (Measure.dirac ()) (fun _ => 0) measurable_const (fun k => (k : ℝ)) Nat.cast_injective
  (fun _ => ⟨0, by simp⟩)).2 (integrable_const _)

/-- Definicija E(X) za zvezno spremenljivko; E(X) obstaja natanko tedaj, ko je x f(x) absolutno integrabilna.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#e-zvezna
besedilo: »$$E(X) = \int_{-\infty}^{\infty} x\, f(x)\, dx$$  če vrsta oziroma integral absolutno konvergira. Sicer $E(X)$ ne obstaja.« -/
theorem e_zvezna {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ) (f : ℝ → ℝ) (h : Zvezna P X f) :
    ∫ ω, X ω ∂P = ∫ x, x * f x ∧ (Integrable X P ↔ Integrable fun x => x * f x) ∧
    (Integrable (fun x => x * f x) ↔ Integrable fun x => |x| * f x) := by
  refine ⟨h.E (fun x => x) measurable_id, h.obstaja (fun x => x) measurable_id, ?_⟩
  rw [← integrable_norm_iff (show Measurable fun x => x * f x from measurable_id.mul h.gostota).aestronglyMeasurable]
  refine integrable_congr (ae_of_all _ fun x => ?_)
  simp only [Real.norm_eq_abs, abs_mul, abs_of_nonneg (h.nenegativna x)]
example := e_zvezna _ _ _ (zExp 1 one_pos)

/-- Pričakovana vrednost ni nujno mogoč izid.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#ni-izid
besedilo: »Ni nujno mogoč izid: 0,75 izklopa se ne zgodi nikoli.« -/
theorem ni_izid {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ) (h : Por P X xIz pIz) :
    ∫ ω, X ω ∂P = 0.75 ∧ (∀ i, xIz i ≠ 0.75) ∧ P.real {ω | X ω = 0.75} = 0 := by
  refine ⟨(h.E fun x => x).trans (by norm_num [pIz, xIz, Fin.sum_univ_succ]), fun i => by fin_cases i <;> norm_num [xIz], ?_⟩
  classical
  rw [h.P (fun v => v = 0.75) (measurableSet_singleton _)]
  norm_num [pIz, xIz, Fin.sum_univ_succ]
example := ni_izid _ _ zIz

/-- Funkcija spremenljivke: E(g(X)) po starih verjetnostih.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#e-funkcije
besedilo: »Vrednosti preslikamo, verjetnosti pustimo:  $$E(g(X)) = \sum_k g(x_k)\, P(X = x_k)$$« -/
theorem e_funkcije {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : Ω → ℝ) (hX : Measurable X)
    (x : ℕ → ℝ) (hx : Function.Injective x) (hv : ∀ ω, ∃ k, X ω = x k) (g : ℝ → ℝ) (hE : Integrable (fun ω => g (X ω)) P) :
    ∫ ω, g (X ω) ∂P = ∑' k, g (x k) * P.real {ω | X ω = x k} := stevna hX hx hv g hE
example := e_funkcije (Measure.dirac ()) (fun _ => 0) measurable_const (fun k => (k : ℝ)) Nat.cast_injective
  (fun _ => ⟨0, by simp⟩) (fun x => x ^ 2) (integrable_const _)

/-- E(X²) pri izklopih.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#e-kvadrat
besedilo: »$$\begin{aligned}E(X^2) &= 0{,}3 \cdot 1 + 0{,}15 \cdot 4 \\ &\quad + 0{,}05 \cdot 9 = 1{,}35\end{aligned}$$  Kvadrat pričakovane vrednosti pa je $0{,}5625$.« -/
theorem e_kvadrat {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ) (h : Por P X xIz pIz) :
    ∫ ω, X ω ^ 2 ∂P = 0.3 * 1 + 0.15 * 4 + 0.05 * 9 ∧ (0.3 * 1 + 0.15 * 4 + 0.05 * 9 : ℝ) = 1.35 ∧
    (∫ ω, X ω ∂P) ^ 2 = 0.5625 ∧ ∫ ω, X ω ^ 2 ∂P ≠ (∫ ω, X ω ∂P) ^ 2 := by
  have h1 := h.E fun x => x
  have h2 := h.E fun x => x ^ 2
  norm_num [pIz, xIz, Fin.sum_univ_succ] at h1 h2
  rw [h1, h2]; norm_num
example := e_kvadrat _ _ zIz

/-- Linearnost pričakovane vrednosti brez neodvisnosti.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#linearnost
besedilo: »Če $E(X)$ in $E(Y)$ obstajata, za vsa števila $a$, $b$, $c$ velja  $$E(aX + bY + c) = a\,E(X) + b\,E(Y) + c$$  Neodvisnost **ni** potrebna.« -/
theorem linearnost {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X Y : Ω → ℝ) (hX : Integrable X P)
    (hY : Integrable Y P) (a b c : ℝ) : Integrable (fun ω => a * X ω + b * Y ω + c) P ∧
    ∫ ω, (a * X ω + b * Y ω + c) ∂P = a * ∫ ω, X ω ∂P + b * ∫ ω, Y ω ∂P + c := by
  have h := (hX.const_mul a).fun_add (hY.const_mul b)
  refine ⟨h.fun_add (integrable_const c), ?_⟩
  rw [integral_add h (integrable_const c), integral_add (hX.const_mul a) (hY.const_mul b), integral_const_mul,
    integral_const_mul]
  simp
example := linearnost (Measure.dirac ()) (fun _ => 1) (fun _ => 2) (integrable_const _) (integrable_const _) 3 4 5

/-- Pomožno: E(g(X, Y)) je dvojna vsota po skupni tabeli.
pomozno -/
theorem dvojna {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X Y : Ω → ℝ) (hX : Measurable X)
    (hY : Measurable Y) {m n : ℕ} (x : Fin m → ℝ) (y : Fin n → ℝ) (hx : Function.Injective x) (hy : Function.Injective y)
    (hvx : ∀ ω, ∃ i, X ω = x i) (hvy : ∀ ω, ∃ j, Y ω = y j) (g : ℝ → ℝ → ℝ) :
    ∫ ω, g (X ω) (Y ω) ∂P = ∑ i, ∑ j, g (x i) (y j) * P.real {ω | X ω = x i ∧ Y ω = y j} := by
  have hm : ∀ i j, MeasurableSet {ω | X ω = x i ∧ Y ω = y j} := fun i j =>
    (hX (measurableSet_singleton (x i))).inter (hY (measurableSet_singleton (y j)))
  have e : (fun ω => g (X ω) (Y ω)) =
      fun ω => ∑ i, ∑ j, {ω | X ω = x i ∧ Y ω = y j}.indicator (fun _ => g (x i) (y j)) ω := by
    ext ω
    obtain ⟨i, hi⟩ := hvx ω
    obtain ⟨j, hj⟩ := hvy ω
    rw [Finset.sum_eq_single i, Finset.sum_eq_single j]
    · rw [Set.indicator_of_mem (show ω ∈ {ω | X ω = x i ∧ Y ω = y j} from ⟨hi, hj⟩), hi, hj]
    · exact fun l _ hl => Set.indicator_of_notMem (fun h : X ω = x i ∧ Y ω = y l => hl (hy (h.2.symm.trans hj))) _
    · intro h; exact absurd (Finset.mem_univ j) h
    · exact fun k _ hk => Finset.sum_eq_zero fun l _ =>
        Set.indicator_of_notMem (fun h : X ω = x k ∧ Y ω = y l => hk (hx (h.1.symm.trans hi))) _
    · intro h; exact absurd (Finset.mem_univ i) h
  rw [e, integral_finsetSum _ fun i _ => integrable_finsetSum _ fun j _ => (integrable_const _).indicator (hm i j)]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [integral_finsetSum _ fun j _ => (integrable_const _).indicator (hm i j)]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [integral_indicator_const _ (hm i j), smul_eq_mul, mul_comm]

/-- Dokaz linearnosti s skupno tabelo p_ij (končno vrednosti).
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#linearnost-dokaz
besedilo: »Potem je pričakovana vrednost enaka $\sum_{i,j} (a x_i + b y_j + c)\,p_{ij}$. Vsoto razdelimo na tri. V prvi seštejemo najprej po $j$ in dobimo $\sum_j p_{ij} = P(X = x_i)$, zato je prva vsota $a\,E(X)$. Enako je druga $b\,E(Y)$. Tretja je $c$, ker je vsota vseh $p_{ij}$ enaka 1. $\blacksquare$« -/
theorem linearnost_dokaz {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X Y : Ω → ℝ) (hX : Measurable X)
    (hY : Measurable Y) {m n : ℕ} (x : Fin m → ℝ) (y : Fin n → ℝ) (hx : Function.Injective x) (hy : Function.Injective y)
    (hvx : ∀ ω, ∃ i, X ω = x i) (hvy : ∀ ω, ∃ j, Y ω = y j) (p : Fin m → Fin n → ℝ)
    (hp : ∀ i j, p i j = P.real {ω | X ω = x i ∧ Y ω = y j}) (a b c : ℝ) :
    ∫ ω, (a * X ω + b * Y ω + c) ∂P = ∑ i, ∑ j, (a * x i + b * y j + c) * p i j ∧
    ∑ i, ∑ j, (a * x i + b * y j + c) * p i j =
      ∑ i, ∑ j, a * x i * p i j + ∑ i, ∑ j, b * y j * p i j + ∑ i, ∑ j, c * p i j ∧
    (∀ i, ∑ j, p i j = P.real {ω | X ω = x i}) ∧ ∑ i, ∑ j, a * x i * p i j = a * ∑ i, x i * ∑ j, p i j ∧
    ∑ i, ∑ j, a * x i * p i j = a * ∫ ω, X ω ∂P ∧ ∑ i, ∑ j, b * y j * p i j = b * ∫ ω, Y ω ∂P ∧
    ∑ i, ∑ j, p i j = 1 ∧ ∑ i, ∑ j, c * p i j = c := by
  have hm : ∀ i j, MeasurableSet {ω | X ω = x i ∧ Y ω = y j} := fun i j =>
    (hX (measurableSet_singleton (x i))).inter (hY (measurableSet_singleton (y j)))
  have hE : ∀ g : ℝ → ℝ → ℝ, ∫ ω, g (X ω) (Y ω) ∂P = ∑ i, ∑ j, g (x i) (y j) * p i j := fun g => by
    simp_rw [hp]; exact dvojna P X Y hX hY x y hx hy hvx hvy g
  have h1 : ∑ i, ∑ j, p i j = 1 := by simpa using (hE fun _ _ => 1).symm
  refine ⟨hE fun u v => a * u + b * v + c, ?_, fun i => ?_, ?_, ?_, ?_, h1, ?_⟩
  · simp_rw [add_mul, Finset.sum_add_distrib]
  · simp_rw [hp]
    rw [← measureReal_iUnion_fintype _ fun j => hm i j]
    · congr 1; ext ω
      simp only [mem_iUnion, mem_ofPred_eq]
      exact ⟨fun ⟨_, h, _⟩ => h, fun h => (hvy ω).imp fun _ hj => ⟨h, hj⟩⟩
    · intro j k hjk
      rw [Function.onFun, Set.disjoint_left]
      intro ω h1 h2
      exact hjk (hy (h1.2.symm.trans h2.2))
  · simp_rw [Finset.mul_sum, mul_assoc]
  · rw [hE fun u _ => u]; simp_rw [Finset.mul_sum, mul_assoc]
  · rw [hE fun _ v => v]; simp_rw [Finset.mul_sum, mul_assoc]
  · simp_rw [← Finset.mul_sum]; rw [h1, mul_one]
example := linearnost_dokaz (Measure.dirac ()) (fun _ => 2) (fun _ => 3) measurable_const measurable_const (m := 1) (n := 1)
  (fun _ => 2) (fun _ => 3) (fun _ _ _ => Subsingleton.elim _ _) (fun _ _ _ => Subsingleton.elim _ _) (fun _ => ⟨0, rfl⟩)
  (fun _ => ⟨0, rfl⟩) _ (fun _ _ => rfl) 1 1 1

/-- Robna porazdelitev je vsota skupnih verjetnosti.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#robna
besedilo: »V prvi seštejemo najprej po $j$ in dobimo $\sum_j p_{ij} = P(X = x_i)$« -/
theorem robna {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X Y : Ω → ℝ) (hX : Measurable X)
    (hY : Measurable Y) {n : ℕ} (y : Fin n → ℝ) (hy : Function.Injective y) (hv : ∀ ω, ∃ j, Y ω = y j) (a : ℝ) :
    ∑ j, P.real {ω | X ω = a ∧ Y ω = y j} = P.real {ω | X ω = a} := by
  rw [← measureReal_iUnion_fintype]
  · congr 1; ext ω
    simp only [mem_iUnion, mem_ofPred_eq]
    exact ⟨fun ⟨_, h, _⟩ => h, fun h => (hv ω).imp fun _ hj => ⟨h, hj⟩⟩
  · intro i j hij
    rw [Function.onFun, Set.disjoint_left]
    intro ω h1 h2
    exact hij (hy (h1.2.symm.trans h2.2))
  · exact fun j => (hX (measurableSet_singleton a)).inter (hY (measurableSet_singleton (y j)))
example := robna (Measure.dirac ()) (fun _ => 1) (fun _ => 2) measurable_const measurable_const (n := 1) (fun _ => 2)
  (fun _ _ _ => Subsingleton.elim _ _) (fun _ => ⟨0, rfl⟩) 1

/-- Strežnika: navadni odmiki se izničijo.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#streznika-odmiki
besedilo: »Navadni odmiki od 5 se pri obeh izničijo: $-1 + 0 + 1 = 0$ in $-4 + 0 + 4 = 0$.« -/
theorem streznika_odmiki : (4 + 5 + 6 : ℝ) / 3 = 5 ∧ (1 + 5 + 9 : ℝ) / 3 = 5 ∧ (4 - 5 : ℝ) = -1 ∧ (1 - 5 : ℝ) = -4 ∧
    (-1 + 0 + 1 : ℝ) = 0 ∧ (-4 + 0 + 4 : ℝ) = 0 := by norm_num

/-- Strežnika: povprečji kvadratov.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#streznika-kvadrati
besedilo: »povprečje kvadratov je pri prvem $\frac{2}{3}$, pri drugem $\frac{32}{3}$.« -/
theorem streznika_kvadrati : (((4 - 5) ^ 2 + (5 - 5) ^ 2 + (6 - 5) ^ 2) / 3 : ℝ) = 2 / 3 ∧
    (((1 - 5) ^ 2 + (5 - 5) ^ 2 + (9 - 5) ^ 2) / 3 : ℝ) = 32 / 3 := by norm_num

/-- Definiciji disperzije in standardnega odklona.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#disperzija
besedilo: »$$D(X) = E\big((X - E(X))^2\big)$$  $$\sigma(X) = \sqrt{D(X)}$$« -/
theorem disperzija {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ) (hX : MemLp X 2 P) :
    Var[X; P] = ∫ ω, (X ω - ∫ x, X x ∂P) ^ 2 ∂P ∧ sd P X = √(Var[X; P]) ∧ sd P X ^ 2 = Var[X; P] :=
  ⟨variance_eq_integral hX.aemeasurable, by rw [sd], by rw [sd, Real.sq_sqrt (variance_nonneg _ _)]⟩
example := disperzija _ _ (zIz.L2 fun x => x)

/-- Izpeljava računske oblike disperzije.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#disperzija-racunska
besedilo: »Po linearnosti je  $$\begin{aligned}&E(X^2 - 2\mu X + \mu^2) \\ &\quad = E(X^2) - 2\mu \cdot \mu + \mu^2\end{aligned}$$  torej  $$D(X) = E(X^2) - \big(E(X)\big)^2$$« -/
theorem disperzija_racunska {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : Ω → ℝ)
    (hX : MemLp X 2 P) (μ : ℝ) (hμ : ∫ ω, X ω ∂P = μ) : (∀ ω, (X ω - μ) ^ 2 = X ω ^ 2 - 2 * μ * X ω + μ ^ 2) ∧
    ∫ ω, (X ω ^ 2 - 2 * μ * X ω + μ ^ 2) ∂P = ∫ ω, X ω ^ 2 ∂P - 2 * μ * μ + μ ^ 2 ∧
    Var[X; P] = ∫ ω, X ω ^ 2 ∂P - (∫ ω, X ω ∂P) ^ 2 := by
  have i1 := hX.integrable_sq
  have i2 := (hX.integrable one_le_two).const_mul (2 * μ)
  refine ⟨fun ω => by ring, ?_, D_rac hX⟩
  have i3 : Integrable (fun ω => X ω ^ 2 - 2 * μ * X ω) P := i1.sub i2
  rw [integral_add i3 (integrable_const _), integral_sub i1 i2, integral_const_mul, hμ]; simp
example := disperzija_racunska (Measure.dirac ()) (fun _ => 3) (memLp_const 3) 3 (by simp)

/-- Disperzija je nenegativna, premik je ne spremeni, faktor se kvadrira.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#premik-faktor
besedilo: »$D(X) \ge 0$ in  $$D(aX + b) = a^2\, D(X)$$« -/
theorem premik_faktor {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : Ω → ℝ) (hX : MemLp X 2 P)
    (a b : ℝ) : 0 ≤ Var[X; P] ∧ Var[fun ω => a * X ω + b; P] = a ^ 2 * Var[X; P] := by
  refine ⟨variance_nonneg _ _, ?_⟩
  rw [variance_add_const (hX.const_mul a).aestronglyMeasurable, variance_const_mul]
example := premik_faktor (Measure.dirac ()) (fun _ => 3) (memLp_const 3) 2 1

/-- Dokaz: odmik spremenljivke aX + b je a(X − μ).
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#premik-faktor-dokaz
besedilo: »Odmik spremenljivke $aX + b$ od njene pričakovane vrednosti je $a(X - \mu)$, ker se $b$ odšteje. Kvadrat odmika dobi faktor $a^2$. $\blacksquare$« -/
theorem premik_faktor_dokaz {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : Ω → ℝ)
    (hX : Integrable X P) (a b μ : ℝ) (hμ : ∫ ω, X ω ∂P = μ) (ω : Ω) :
    (a * X ω + b) - ∫ x, (a * X x + b) ∂P = a * (X ω - μ) ∧ (a * (X ω - μ)) ^ 2 = a ^ 2 * (X ω - μ) ^ 2 := by
  rw [integral_add (hX.const_mul a) (integrable_const _), integral_const_mul, hμ]
  simp; constructor <;> ring
example := premik_faktor_dokaz (Measure.dirac ()) (fun _ => 3) (integrable_const 3) 2 1 3 (by simp) ()

/-- Standardni odklon se pomnoži z |a|, premik ga ne spremeni.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#odklon-faktor
besedilo: »Premik torej razpršenosti ne spremeni, faktor $a$ pa standardni odklon pomnoži z $|a|$.« -/
theorem odklon_faktor {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : Ω → ℝ) (hX : MemLp X 2 P)
    (a b : ℝ) : sd P (fun ω => X ω + b) = sd P X ∧ sd P (fun ω => a * X ω + b) = |a| * sd P X := by
  have h1 := (premik_faktor P X hX 1 b).2
  simp only [one_mul, one_pow] at h1
  rw [sd, sd, sd, h1, (premik_faktor P X hX a b).2, Real.sqrt_mul (sq_nonneg a), Real.sqrt_sq_eq_abs]
  exact ⟨rfl, rfl⟩
example := odklon_faktor (Measure.dirac ()) (fun _ => 3) (memLp_const 3) (-2) 1

/-- Definicija kovariance in računska oblika.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#kovarianca
besedilo: »$$K(X, Y) = E\big((X - E(X))(Y - E(Y))\big)$$  Z linearnostjo (oklepaja zmnožimo) dobimo računsko obliko  $$K(X, Y) = E(XY) - E(X)\,E(Y)$$« -/
theorem kovarianca {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X Y : Ω → ℝ) (hX : MemLp X 2 P)
    (hY : MemLp Y 2 P) : cov[X, Y; P] = ∫ ω, (X ω - ∫ x, X x ∂P) * (Y ω - ∫ x, Y x ∂P) ∂P ∧
    cov[X, Y; P] = ∫ ω, X ω * Y ω ∂P - (∫ ω, X ω ∂P) * ∫ ω, Y ω ∂P := ⟨rfl, K_rac hX hY⟩
example := kovarianca (Measure.dirac ()) (fun _ => 3) (fun _ => 4) (memLp_const 3) (memLp_const 4)

/-- Lastnosti kovariance.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#kovarianca-lastnosti
besedilo: »Velja $K(X, X) = D(X)$, $K(X, Y) = K(Y, X)$ in $K(aX + b, cY + d) = ac\,K(X, Y)$.« -/
theorem kovarianca_lastnosti {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X Y : Ω → ℝ)
    (hX : MemLp X 2 P) (hY : MemLp Y 2 P) (a b c d : ℝ) : cov[X, X; P] = Var[X; P] ∧ cov[X, Y; P] = cov[Y, X; P] ∧
    cov[fun ω => a * X ω + b, fun ω => c * Y ω + d; P] = a * c * cov[X, Y; P] := by
  refine ⟨covariance_self hX.aemeasurable, covariance_comm _ _, ?_⟩
  rw [covariance_add_const_left ((hX.integrable one_le_two).const_mul a), covariance_add_const_right
    ((hY.integrable one_le_two).const_mul c), covariance_const_mul_left, covariance_const_mul_right, mul_assoc]
example := kovarianca_lastnosti (Measure.dirac ()) (fun _ => 3) (fun _ => 4) (memLp_const 3) (memLp_const 4) 1 2 3 4

/-- Izrek o disperziji vsote.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#disperzija-vsote
besedilo: »Če imata $X$ in $Y$ disperzijo, je  $$\begin{aligned}D(aX + bY) ={} & a^2 D(X) + b^2 D(Y) \\ & + 2ab\,K(X, Y)\end{aligned}$$« -/
theorem disperzija_vsote {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X Y : Ω → ℝ)
    (hX : MemLp X 2 P) (hY : MemLp Y 2 P) (a b : ℝ) :
    Var[fun ω => a * X ω + b * Y ω; P] = a ^ 2 * Var[X; P] + b ^ 2 * Var[Y; P] + 2 * a * b * cov[X, Y; P] := D_komb hX hY a b
example := disperzija_vsote (Measure.dirac ()) (fun _ => 3) (fun _ => 4) (memLp_const 3) (memLp_const 4) 1 2

/-- Dokaz izreka o disperziji vsote: odmik je aU + bV, njegov kvadrat trije členi.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#disperzija-vsote-dokaz
besedilo: »Odmik spremenljivke $aX + bY$ je $aU + bV$. Njegov kvadrat je $a^2U^2 + 2ab\,UV + b^2V^2$, pričakovana vrednost pa po linearnosti da trditev. $\blacksquare$« -/
theorem disperzija_vsote_dokaz {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X Y : Ω → ℝ)
    (hX : MemLp X 2 P) (hY : MemLp Y 2 P) (a b : ℝ) (U V : Ω → ℝ) (hU : U = fun ω => X ω - ∫ x, X x ∂P)
    (hV : V = fun ω => Y ω - ∫ x, Y x ∂P) : (∀ ω, (a * X ω + b * Y ω) - ∫ x, (a * X x + b * Y x) ∂P = a * U ω + b * V ω) ∧
    (∀ ω, (a * U ω + b * V ω) ^ 2 = a ^ 2 * U ω ^ 2 + 2 * a * b * (U ω * V ω) + b ^ 2 * V ω ^ 2) ∧
    ∫ ω, (a ^ 2 * U ω ^ 2 + 2 * a * b * (U ω * V ω) + b ^ 2 * V ω ^ 2) ∂P =
      a ^ 2 * ∫ ω, U ω ^ 2 ∂P + 2 * a * b * ∫ ω, U ω * V ω ∂P + b ^ 2 * ∫ ω, V ω ^ 2 ∂P ∧
    ∫ ω, U ω ^ 2 ∂P = Var[X; P] ∧ ∫ ω, U ω * V ω ∂P = cov[X, Y; P] ∧ ∫ ω, V ω ^ 2 ∂P = Var[Y; P] := by
  have iX := hX.integrable one_le_two
  have iY := hY.integrable one_le_two
  have lU : MemLp U 2 P := by rw [hU]; exact hX.sub (memLp_const _)
  have lV : MemLp V 2 P := by rw [hV]; exact hY.sub (memLp_const _)
  refine ⟨fun ω => ?_, fun ω => by ring, ?_, ?_, by rw [hU, hV]; rfl, ?_⟩
  · rw [integral_add (iX.const_mul a) (iY.const_mul b), integral_const_mul, integral_const_mul, hU, hV]; ring
  · have j1 := lU.integrable_sq.const_mul (a ^ 2)
    have j2 : Integrable (fun ω => 2 * a * b * (U ω * V ω)) P := (lU.integrable_mul lV).const_mul _
    rw [integral_add (j1.fun_add j2) (lV.integrable_sq.const_mul _), integral_add j1 j2, integral_const_mul,
      integral_const_mul, integral_const_mul]
  · rw [variance_eq_integral hX.aemeasurable, hU]
  · rw [variance_eq_integral hY.aemeasurable, hV]
example := disperzija_vsote_dokaz (Measure.dirac ()) (fun _ => 3) (fun _ => 4) (memLp_const 3) (memLp_const 4) 1 2 _ _ rfl rfl

/-- Elektrarni: disperziji, kovarianca in disperzija vsote.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#elektrarni
besedilo: »Za elektrarni sta disperziji 8 (sonce) in $2{,}8$ (veter), kovarianca je $-4{,}4$. Disperzija vsote je $8 + 2{,}8 - 2 \cdot 4{,}4 = 2$.« -/
theorem elektrarni {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ × ℝ) (h : Por P X dnevi petina) :
    Var[fun ω => (X ω).1; P] = 8 ∧ Var[fun ω => (X ω).2; P] = 2.8 ∧ cov[fun ω => (X ω).1, fun ω => (X ω).2; P] = -4.4 ∧
    Var[fun ω => (X ω).1 + (X ω).2; P] = 8 + 2.8 - 2 * 4.4 ∧ (8 + 2.8 - 2 * 4.4 : ℝ) = 2 := by
  refine ⟨(h.D fun v => v.1).trans ?_, (h.D fun v => v.2).trans ?_, (h.K (fun v => v.1) fun v => v.2).trans ?_,
    (h.D fun v => v.1 + v.2).trans ?_, by norm_num⟩ <;>
    norm_num [dnevi, sonce, veter, petina, Fin.sum_univ_succ]
example := elektrarni _ _ zEl

/-- Izrek o neodvisnosti.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#neodvisnost
besedilo: »Če sta $X$ in $Y$ neodvisni in imata pričakovani vrednosti, je $E(XY) = E(X)\,E(Y)$. Zato je $K(X, Y) = 0$ in, če disperziji obstajata, $D(X + Y) = D(X) + D(Y)$.« -/
theorem neodvisnost {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X Y : Ω → ℝ)
    (hX : Integrable X P) (hY : Integrable Y P) (h : IndepFun X Y P) :
    ∫ ω, X ω * Y ω ∂P = (∫ ω, X ω ∂P) * ∫ ω, Y ω ∂P ∧ cov[X, Y; P] = 0 ∧
    (MemLp X 2 P → MemLp Y 2 P → Var[fun ω => X ω + Y ω; P] = Var[X; P] + Var[Y; P]) :=
  ⟨(neodv hX hY h).1, (neodv hX hY h).2, fun h1 h2 => h.variance_fun_add h1 h2⟩
example := (neodvisnost (mPi 2 ![1 / 2, 1 / 2]) _ _ ((zPm_D 2 1 one_pos 0).1.integrable one_le_two)
  ((zPm_D 2 1 one_pos 1).1.integrable one_le_two) ((zPm 2 1 one_pos).1.indepFun (by decide : (0 : Fin 2) ≠ 1))).2.2
  ((zPm_D 2 1 one_pos 0).1) ((zPm_D 2 1 one_pos 1).1)

/-- Pomožno: pri neodvisnih je p_ij produkt robnih, zato dvojna vsota razpade.
pomozno -/
theorem neodv_tabela {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X Y : Ω → ℝ) (h : IndepFun X Y P) {m n : ℕ}
    (x : Fin m → ℝ) (y : Fin n → ℝ) :
    (∀ i j, P.real {ω | X ω = x i ∧ Y ω = y j} = P.real {ω | X ω = x i} * P.real {ω | Y ω = y j}) ∧
    ∑ i, ∑ j, x i * y j * P.real {ω | X ω = x i ∧ Y ω = y j} =
      (∑ i, x i * P.real {ω | X ω = x i}) * ∑ j, y j * P.real {ω | Y ω = y j} := by
  have h1 : ∀ i j, P.real {ω | X ω = x i ∧ Y ω = y j} = P.real {ω | X ω = x i} * P.real {ω | Y ω = y j} := by
    intro i j
    have h2 := h.measure_inter_preimage_eq_mul {x i} {y j} (measurableSet_singleton _) (measurableSet_singleton _)
    have h3 := congrArg ENNReal.toReal h2
    rw [ENNReal.toReal_mul] at h3
    exact h3
  refine ⟨h1, ?_⟩
  simp_rw [h1, Finset.sum_mul_sum]
  exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by ring

/-- Dokaz izreka o neodvisnosti: E(XY) je dvojna vsota, ta razpade na produkt vsot, ki sta E(X) in E(Y).
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#neodvisnost-dokaz
besedilo: »Zaradi neodvisnosti je $p_{ij} = P(X = x_i)\,P(Y = y_j)$, zato dvojna vsota $\sum_{i,j} x_i y_j\, p_{ij}$ razpade na produkt dveh vsot. $\blacksquare$« -/
theorem neodvisnost_dokaz {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X Y : Ω → ℝ) (hX : Measurable X)
    (hY : Measurable Y) {m n : ℕ} (x : Fin m → ℝ) (y : Fin n → ℝ) (hx : Function.Injective x) (hy : Function.Injective y)
    (hvx : ∀ ω, ∃ i, X ω = x i) (hvy : ∀ ω, ∃ j, Y ω = y j) (h : IndepFun X Y P) :
    (∀ i j, P.real {ω | X ω = x i ∧ Y ω = y j} = P.real {ω | X ω = x i} * P.real {ω | Y ω = y j}) ∧
    ∫ ω, X ω * Y ω ∂P = ∑ i, ∑ j, x i * y j * P.real {ω | X ω = x i ∧ Y ω = y j} ∧
    ∑ i, ∑ j, x i * y j * P.real {ω | X ω = x i ∧ Y ω = y j} =
      (∑ i, x i * P.real {ω | X ω = x i}) * ∑ j, y j * P.real {ω | Y ω = y j} ∧
    ∑ i, x i * P.real {ω | X ω = x i} = ∫ ω, X ω ∂P ∧ ∑ j, y j * P.real {ω | Y ω = y j} = ∫ ω, Y ω ∂P := by
  obtain ⟨a, b⟩ := neodv_tabela P X Y h x y
  have one : ∀ {k : ℕ} (Z : Ω → ℝ) (z : Fin k → ℝ), Measurable Z → Function.Injective z → (∀ ω, ∃ i, Z ω = z i) →
      ∑ i, z i * P.real {ω | Z ω = z i} = ∫ ω, Z ω ∂P := by
    intro k Z z hZ hz hv
    have d := dvojna P Z (fun _ => 0) hZ measurable_const z (fun _ : Fin 1 => 0) hz (fun _ _ _ => Subsingleton.elim _ _) hv
      (fun _ => ⟨0, rfl⟩) fun u _ => u
    simpa using d.symm
  exact ⟨a, dvojna P X Y hX hY x y hx hy hvx hvy fun u v => u * v, b, one X x hX hx hvx, one Y y hY hy hvy⟩
example := by
  have v : ∀ i : Fin 2, ∀ ω : Fin 2 → Fin 2, ∃ j, (![-1, 1] : Fin 2 → ℝ) (ω i) = (![-1, 1] : Fin 2 → ℝ) j := fun i ω => ⟨ω i, rfl⟩
  have q : Function.Injective (![-1, 1] : Fin 2 → ℝ) := by intro i j; fin_cases i <;> fin_cases j <;> norm_num
  exact neodvisnost_dokaz (mPi 2 ![1 / 2, 1 / 2]) _ _ ((measurable_of_finite _).comp (measurable_pi_apply 0))
    ((measurable_of_finite _).comp (measurable_pi_apply 1)) _ _ q q (v 0) (v 1)
    ((zPm 2 1 one_pos).1.indepFun (by decide : (0 : Fin 2) ≠ 1))

/-- Pomožno: protiprimer Y = X², vse količine.
pomozno -/
theorem proti {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X : Ω → ℝ} (h : Por P X xTri tretjina) :
    ∫ ω, X ω ∂P = 0 ∧ ∫ ω, X ω ^ 3 ∂P = 0 ∧ cov[X, fun ω => X ω ^ 2; P] = 0 ∧ P.real {ω | X ω = 0 ∧ X ω ^ 2 = 0} = 1 / 3 ∧
    P.real {ω | X ω = 0} = 1 / 3 ∧ P.real {ω | X ω ^ 2 = 0} = 1 / 3 ∧ ¬ IndepFun X (fun ω => X ω ^ 2) P := by
  classical
  have e1 : P.real {ω | X ω = 0} = 1 / 3 := by
    rw [h.P (fun v => v = 0) (measurableSet_singleton _)]; norm_num [xTri, tretjina, Fin.sum_univ_succ]
  have e2 : {ω | X ω ^ 2 = 0} = {ω | X ω = 0} := by ext ω; simp
  have e3 : {ω | X ω = 0 ∧ X ω ^ 2 = 0} = {ω | X ω = 0} := by
    ext ω; simp only [mem_ofPred_eq]; exact ⟨fun a => a.1, fun a => ⟨a, by rw [a]; norm_num⟩⟩
  refine ⟨(h.E fun x => x).trans ?_, (h.E fun x => x ^ 3).trans ?_, (h.K (fun x => x) fun x => x ^ 2).trans ?_, by rw [e3, e1], e1,
    by rw [e2, e1], fun hi => ?_⟩
  · norm_num [xTri, tretjina, Fin.sum_univ_succ]
  · norm_num [xTri, tretjina, Fin.sum_univ_succ]
  · norm_num [xTri, tretjina, Fin.sum_univ_succ]
  · have h1 := (neodv_tabela P X _ hi (m := 1) (n := 1) (fun _ => 0) (fun _ => 0)).1 0 0
    rw [e3, e2, e1] at h1
    norm_num at h1

/-- Obrat ne velja: Y = X² je nekorelirana z X, a ne neodvisna.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#obrat-ne-velja
besedilo: »Naj $X$ zavzame $-1$, $0$, $1$ z verjetnostjo $\frac{1}{3}$ in naj bo $Y = X^2$. Potem je $E(X) = 0$ in $E(XY) = E(X^3) = 0$, torej je kovarianca 0. Vendar $X$ povsem določa $Y$. Takima spremenljivkama rečemo **nekorelirani**, neodvisni pa nista.« -/
theorem obrat_ne_velja {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ) (h : Por P X xTri tretjina) :
    ∫ ω, X ω ∂P = 0 ∧ (∀ ω, X ω * X ω ^ 2 = X ω ^ 3) ∧ ∫ ω, X ω ^ 3 ∂P = 0 ∧ cov[X, fun ω => X ω ^ 2; P] = 0 ∧
    ¬ IndepFun X (fun ω => X ω ^ 2) P :=
  ⟨(proti h).1, fun ω => by ring, (proti h).2.1, (proti h).2.2.1, (proti h).2.2.2.2.2.2⟩
example := obrat_ne_velja _ _ zTri

/-- Razlika gladin: disperzija je 25.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#razlika-gladin
besedilo: »Pri $a = 1$, $b = -1$ se $b$ kvadrira: $D(X - Y) = D(X) + D(Y) = 25$.« -/
theorem razlika_gladin {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X Y : Ω → ℝ)
    (hX : MemLp X 2 P) (hY : MemLp Y 2 P) (h : IndepFun X Y P) (dX : Var[X; P] = 9) (dY : Var[Y; P] = 16) :
    Var[fun ω => X ω - Y ω; P] = 1 ^ 2 * Var[X; P] + (-1) ^ 2 * Var[Y; P] ∧
    1 ^ 2 * Var[X; P] + (-1) ^ 2 * Var[Y; P] = Var[X; P] + Var[Y; P] ∧ Var[X; P] + Var[Y; P] = 25 := by
  rw [variance_fun_sub hX hY, h.covariance_eq_zero hX hY, dX, dY]; norm_num
example := razlika_gladin (mPi 2 ![1 / 2, 1 / 2]) (fun ω => 3 * (![-1, 1] : Fin 2 → ℝ) (ω 0))
  (fun ω => 4 * (![-1, 1] : Fin 2 → ℝ) (ω 1)) ((zPm_D 2 1 one_pos 0).1.const_mul 3) ((zPm_D 2 1 one_pos 1).1.const_mul 4)
  (((zPm 2 1 one_pos).1.indepFun (by decide : (0 : Fin 2) ≠ 1)).comp
    (show Measurable fun x : ℝ => 3 * x by fun_prop) (show Measurable fun x : ℝ => 4 * x by fun_prop))
  (by rw [variance_const_mul, ((zPm_D 2 1 one_pos 0).2.2)]; norm_num)
  (by rw [variance_const_mul, ((zPm_D 2 1 one_pos 1).2.2)]; norm_num)

/-- Pomožno: K² ≤ D(X)D(Y).
pomozno -/
theorem K_meja {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {X Y : Ω → ℝ} (hX : MemLp X 2 P)
    (hY : MemLp Y 2 P) (h : 0 < Var[Y; P]) : cov[X, Y; P] ^ 2 ≤ Var[X; P] * Var[Y; P] := by
  have h1 := variance_nonneg (fun ω => Var[Y; P] * X ω + -cov[X, Y; P] * Y ω) P
  rw [D_komb hX hY] at h1
  by_contra hc
  have h2 := mul_lt_mul_of_pos_left (not_le.mp hc) h
  nlinarith

/-- Korelacijski koeficient leži med −1 in 1.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#korelacija
besedilo: »za katerega vedno velja $-1 \le \rho \le 1$ (pri $\sigma(X), \sigma(Y) > 0$):  $$\rho(X, Y) = \frac{K(X, Y)}{\sigma(X)\,\sigma(Y)}$$« -/
theorem korelacija {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X Y : Ω → ℝ) (hX : MemLp X 2 P)
    (hY : MemLp Y 2 P) (sX : 0 < sd P X) (sY : 0 < sd P Y) :
    rho P X Y = cov[X, Y; P] / (sd P X * sd P Y) ∧ -1 ≤ rho P X Y ∧ rho P X Y ≤ 1 := by
  have h1 := K_meja hX hY (Real.sqrt_pos.mp sY)
  have h2 : |cov[X, Y; P]| ≤ sd P X * sd P Y := by
    rw [sd, sd, ← Real.sqrt_mul (variance_nonneg _ _)]; exact Real.abs_le_sqrt h1
  refine ⟨by rw [rho], abs_le.mp ?_⟩
  rw [rho, abs_div, abs_of_pos (mul_pos sX sY)]
  exact (div_le_one (mul_pos sX sY)).mpr h2
example := korelacija (mPi 2 ![1 / 2, 1 / 2]) _ _ ((zPm_D 2 1 one_pos 0).1) ((zPm_D 2 1 one_pos 1).1)
  (by rw [sd, ((zPm_D 2 1 one_pos 0).2.2)]; norm_num) (by rw [sd, ((zPm_D 2 1 one_pos 1).2.2)]; norm_num)

/-! ### Znane porazdelitve -/

/-- Pomožno: vsota n neodvisnih indikatorjev z verjetnostjo p.
pomozno -/
theorem indikatorji {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {n : ℕ} {I : Fin n → Ω → ℝ} {p : ℝ}
    (hi : iIndepFun I P) (h : ∀ i, Por P (I i) ![0, 1] ![1 - p, p]) :
    (∀ i, MemLp (I i) 2 P ∧ ∫ ω, I i ω ∂P = p ∧ ∫ ω, I i ω ^ 2 ∂P = p ∧ Var[I i; P] = p - p ^ 2) ∧
    ∫ ω, ∑ i, I i ω ∂P = n * p ∧ Var[fun ω => ∑ i, I i ω; P] = n * (p * (1 - p)) := by
  have h1 : ∀ i, MemLp (I i) 2 P ∧ ∫ ω, I i ω ∂P = p ∧ ∫ ω, I i ω ^ 2 ∂P = p ∧ Var[I i; P] = p - p ^ 2 := by
    intro i
    refine ⟨(h i).L2 fun x => x, ((h i).E fun x => x).trans ?_, ((h i).E fun x => x ^ 2).trans ?_,
      ((h i).D fun x => x).trans ?_⟩ <;> simp [Fin.sum_univ_succ]
  refine ⟨h1, ?_, ?_⟩
  · rw [integral_finsetSum _ fun i _ => (h1 i).1.integrable one_le_two, Finset.sum_congr rfl fun i _ => (h1 i).2.1]; simp
  · rw [D_nekor (fun i => (h1 i).1) fun i j hij => (hi.indepFun hij).covariance_eq_zero (h1 i).1 (h1 j).1,
      Finset.sum_congr rfl fun i _ => (h1 i).2.2.2]
    simp; ring_nf

/-- Pomožno: priča za indikatorje s p = 1/2.
pomozno -/
theorem zInd (n : ℕ) : iIndepFun (fun (i : Fin n) (ω : Fin n → Fin 2) => (![0, 1] : Fin 2 → ℝ) (ω i))
    (mPi n ![1 / 2, 1 / 2]) ∧ ∀ i : Fin n, Por (mPi n ![1 / 2, 1 / 2]) (fun ω => (![0, 1] : Fin 2 → ℝ) (ω i)) ![0, 1]
      ![1 - 1 / 2, 1 / 2] := by
  have h := zPi n ![0, 1] ![1 / 2, 1 / 2] (by intro i j; fin_cases i <;> fin_cases j <;> norm_num)
    (fun i => by fin_cases i <;> norm_num) (by norm_num [Fin.sum_univ_succ])
  exact ⟨h.1, by norm_num at h ⊢; exact h.2⟩

/-- Binomska porazdelitev (število uspehov v n neodvisnih poskusih).
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#tabela-binomska
besedilo: »| binomska $(n, p)$ | $np$ | $np(1-p)$ |« -/
theorem tabela_binomska {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (n : ℕ) (I : Fin n → Ω → ℝ)
    (p : ℝ) (hi : iIndepFun I P) (h : ∀ i, Por P (I i) ![0, 1] ![1 - p, p]) (X : Ω → ℝ) (hX : X = fun ω => ∑ i, I i ω) :
    ∫ ω, X ω ∂P = n * p ∧ Var[X; P] = n * p * (1 - p) := by
  have := indikatorji hi h
  subst hX
  exact ⟨this.2.1, by rw [this.2.2, mul_assoc]⟩
example := tabela_binomska _ 4 _ (1 / 2) ((zInd 4).1) ((zInd 4).2) _ rfl

/-- Izpeljava za binomsko z indikatorji.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#binomska-izpeljava
besedilo: »Velja $E(I_i) = p$. Ker je $I_i^2 = I_i$, je $D(I_i) = p - p^2 = p(1-p)$. Pričakovane vrednosti seštejemo zaradi linearnosti, disperzije zaradi neodvisnosti.« -/
theorem binomska_izpeljava {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (n : ℕ)
    (I : Fin n → Ω → ℝ) (p : ℝ) (hi : iIndepFun I P) (h : ∀ i, Por P (I i) ![0, 1] ![1 - p, p]) :
    (∀ i, ∫ ω, I i ω ∂P = p ∧ ∫ ω, I i ω ^ 2 ∂P = ∫ ω, I i ω ∂P ∧ Var[I i; P] = p - p ^ 2 ∧ p - p ^ 2 = p * (1 - p)) ∧
    ((0 : ℝ) ^ 2 = 0 ∧ (1 : ℝ) ^ 2 = 1) ∧ ∫ ω, ∑ i, I i ω ∂P = ∑ i, ∫ ω, I i ω ∂P ∧
    Var[fun ω => ∑ i, I i ω; P] = ∑ i, Var[I i; P] := by
  have h1 := indikatorji hi h
  refine ⟨fun i => ⟨(h1.1 i).2.1, by rw [(h1.1 i).2.1, (h1.1 i).2.2.1], (h1.1 i).2.2.2, by ring⟩, by norm_num,
    integral_finsetSum _ fun i _ => (h1.1 i).1.integrable one_le_two, ?_⟩
  exact D_nekor (fun i => (h1.1 i).1) fun i j hij => (hi.indepFun hij).covariance_eq_zero (h1.1 i).1 (h1.1 j).1
example := binomska_izpeljava _ 4 _ (1 / 2) ((zInd 4).1) ((zInd 4).2)

/-- Poissonova porazdelitev; r je λ.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#tabela-poissonova
besedilo: »| Poissonova $(\lambda)$ | $\lambda$ | $\lambda$ |« -/
theorem tabela_poissonova {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℕ) (r : ℝ≥0) (h : HasLaw X (poissonMeasure r) P) :
    (∀ k, P.real {ω | X ω = k} = r ^ k / k ! * Real.exp (-r)) ∧ ∫ ω, (X ω : ℝ) ∂P = r ∧ Var[fun ω => (X ω : ℝ); P] = r := by
  have hP : IsProbabilityMeasure P := h.isProbabilityMeasure
  obtain ⟨s1, s2⟩ := poisson_vsoti r
  have m : ∀ g : ℕ → ℝ, ∫ ω, g (X ω) ∂P = ∑' n : ℕ, (Real.exp (-r) * r ^ n / (n ! : ℝ)) * g n := by
    intro g
    rw [← integral_map h.aemeasurable Measurable.of_discrete.aestronglyMeasurable, h.map_eq, integral_poissonMeasure]
    simp only [smul_eq_mul]
  have e1 : ∫ ω, (X ω : ℝ) ∂P = r := by rw [m fun n => (n : ℝ)]; exact s1.tsum_eq
  have e2 : ∫ ω, (X ω : ℝ) ^ 2 ∂P = r ^ 2 + r := by rw [m fun n => (n : ℝ) ^ 2]; exact s2.tsum_eq
  have a : AEMeasurable (fun ω => (X ω : ℝ)) P := (Measurable.of_discrete (f := fun n : ℕ => (n : ℝ))).comp_aemeasurable h.aemeasurable
  have l : MemLp (fun ω => (X ω : ℝ)) 2 P := by
    rw [memLp_two_iff_integrable_sq a.aestronglyMeasurable]
    have i : Integrable (fun n : ℕ => (n : ℝ) ^ 2) (poissonMeasure r) := by
      rw [integrable_poissonMeasure_iff]; simpa using s2.summable
    rw [← h.map_eq] at i
    exact i.comp_aemeasurable h.aemeasurable
  refine ⟨fun k => ?_, e1, by rw [D_rac l, e1, e2]; ring⟩
  have h1 := h.measureReal_eq (p := fun n => n = k) (measurableSet_singleton k)
  rw [h1]
  exact (poissonMeasure_real_singleton r k).trans (by ring)
example := tabela_poissonova (poissonMeasure 4) id 4 HasLaw.id

/-- Enakomerna porazdelitev.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#tabela-enakomerna
besedilo: »| enakomerna $[a, b]$ | $\frac{a+b}{2}$ | $\frac{(b-a)^2}{12}$ |« -/
theorem tabela_enakomerna {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ) (a b : ℝ) (hab : a < b)
    (h : Zvezna P X (fen a b)) : ∫ ω, X ω ∂P = (a + b) / 2 ∧ Var[X; P] = (b - a) ^ 2 / 12 := by
  have h0 : b - a ≠ 0 := (sub_pos.mpr hab).ne'
  have o1 := odsek a b hab.le (fun x => x) (fun _ => 1 / (b - a)) (by fun_prop) (by fun_prop)
  have o2 := odsek a b hab.le (fun x => x ^ 2) (fun _ => 1 / (b - a)) (by fun_prop) (by fun_prop)
  rw [intervalIntegral.integral_mul_const, integral_id] at o1
  rw [intervalIntegral.integral_mul_const, integral_pow] at o2
  constructor
  · rw [h.E (fun x => x) measurable_id]; unfold fen; rw [o1.1]; field_simp; ring
  · rw [(h.D (by unfold fen; exact o2.2)).2]; unfold fen; rw [o1.1, o2.1]; push_cast; field_simp; ring
example := tabela_enakomerna _ _ 0 1 one_pos (zEn 0 1 one_pos)

/-- Eksponentna porazdelitev; l je λ.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#tabela-eksponentna
besedilo: »| eksponentna $(\lambda)$ | $\frac{1}{\lambda}$ | $\frac{1}{\lambda^2}$ |« -/
theorem tabela_eksponentna {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ) (l : ℝ) (hl : 0 < l)
    (h : Zvezna P X (fexp l)) : ∫ ω, X ω ∂P = 1 / l ∧ Var[X; P] = 1 / l ^ 2 := ⟨(exp_ED hl h).1, (exp_ED hl h).2.2⟩
example := tabela_eksponentna _ _ 2 two_pos (zExp 2 two_pos)

/-- Normalna porazdelitev.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#tabela-normalna
besedilo: »| normalna $(\mu, \sigma)$ | $\mu$ | $\sigma^2$ |« -/
theorem tabela_normalna {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ) (μ σ : ℝ) (hσ : 0 < σ)
    (h : Zvezna P X (fnor μ σ)) : ∫ ω, X ω ∂P = μ ∧ Var[X; P] = σ ^ 2 := by
  have z := h.zakon
  rw [fnor_mera μ σ hσ] at z
  constructor
  · rw [← integral_id_gaussianReal (μ := μ) (v := Real.toNNReal (σ ^ 2)), ← z,
      integral_map h.merljiva.aemeasurable (by fun_prop)]
  · rw [← variance_id_map h.merljiva.aemeasurable, z, variance_id_gaussianReal, Real.coe_toNNReal _ (sq_nonneg σ)]
example := tabela_normalna _ _ 5 2 two_pos (zNor 5 2 two_pos)

/-! ## Primer 1: strošek varnostnih izklopov -/

/-- Pomožno: E(X) = 0,75 in D(X) = 0,7875 za izklope.
pomozno -/
theorem izklopi_ED {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X : Ω → ℝ} (h : Por P X xIz pIz) :
    MemLp X 2 P ∧ ∫ ω, X ω ∂P = 0.75 ∧ ∫ ω, X ω ^ 2 ∂P = 1.35 ∧ Var[X; P] = 0.7875 := by
  refine ⟨h.L2 fun x => x, (h.E fun x => x).trans ?_, (h.E fun x => x ^ 2).trans ?_, (h.D fun x => x).trans ?_⟩ <;>
    norm_num [xIz, pIz, Fin.sum_univ_succ]

/-- Formuli primera 1.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#primer1-formuli
besedilo: »$E(aX+b) = a\,E(X) + b$  $D(aX+b) = a^2 D(X)$« -/
theorem primer1_formuli {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : Ω → ℝ)
    (hX : MemLp X 2 P) (a b : ℝ) : ∫ ω, (a * X ω + b) ∂P = a * ∫ ω, X ω ∂P + b ∧
    Var[fun ω => a * X ω + b; P] = a ^ 2 * Var[X; P] := by
  refine ⟨?_, (premik_faktor P X hX a b).2⟩
  rw [integral_add ((hX.integrable one_le_two).const_mul a) (integrable_const _), integral_const_mul]; simp
example := primer1_formuli (Measure.dirac ()) (fun _ => 3) (memLp_const 3) 2 1

/-- Primer 1, korak 1.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#primer1-izklopi
besedilo: »$$\begin{aligned}E(X) &= 0{,}3 \cdot 1 + 0{,}15 \cdot 2 \\ &\quad + 0{,}05 \cdot 3 = 0{,}75\end{aligned}$$« -/
theorem primer1_izklopi {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ) (h : Por P X xIz pIz) :
    ∫ ω, X ω ∂P = 0.3 * 1 + 0.15 * 2 + 0.05 * 3 ∧ (0.3 * 1 + 0.15 * 2 + 0.05 * 3 : ℝ) = 0.75 := by
  rw [(izklopi_ED h).2.1]; norm_num
example := primer1_izklopi _ _ zIz

/-- Primer 1, korak 2.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#primer1-disperzija
besedilo: »Iz $E(X^2) = 1{,}35$ sledi $D(X) = 1{,}35 - 0{,}75^2 = 0{,}7875$.« -/
theorem primer1_disperzija {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ) (h : Por P X xIz pIz) :
    ∫ ω, X ω ^ 2 ∂P = 1.35 ∧ Var[X; P] = 1.35 - 0.75 ^ 2 ∧ (1.35 - 0.75 ^ 2 : ℝ) = 0.7875 := by
  rw [(izklopi_ED h).2.2.1, (izklopi_ED h).2.2.2]; norm_num
example := primer1_disperzija _ _ zIz

/-- Primer 1, korak 3.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#primer1-strosek
besedilo: »Po linearnosti je $E(S) = 200 \cdot 0{,}75 + 50 = 200$.« -/
theorem primer1_strosek {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ) (h : Por P X xIz pIz) :
    ∫ ω, (200 * X ω + 50) ∂P = 200 * 0.75 + 50 ∧ (200 * 0.75 + 50 : ℝ) = 200 := by
  have := h.mera
  rw [(primer1_formuli P X (izklopi_ED h).1 200 50).1, (izklopi_ED h).2.1]; norm_num
example := primer1_strosek _ _ zIz

/-- Primer 1, korak 4.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#primer1-odklon
besedilo: »Stalnih 50 € ne niha, zato $D(S) = 200^2 \cdot 0{,}7875 = 31500$ in $\sigma(S) = \sqrt{31500} \approx 177{,}5$.« -/
theorem primer1_odklon {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ) (h : Por P X xIz pIz) :
    Var[fun ω => 200 * X ω + 50; P] = 200 ^ 2 * 0.7875 ∧ (200 ^ 2 * 0.7875 : ℝ) = 31500 ∧
    sd P (fun ω => 200 * X ω + 50) = √31500 ∧ |√31500 - 177.5| < 0.05 := by
  have := h.mera
  have h1 := (primer1_formuli P X (izklopi_ED h).1 200 50).2
  rw [(izklopi_ED h).2.2.2] at h1
  have k := koren 31500 177.45 177.55 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨h1, by norm_num, by rw [sd, h1]; norm_num, ?_⟩
  rw [abs_lt]; constructor <;> linarith [k.1, k.2]
example := primer1_odklon _ _ zIz

/-- Primer 1, odgovor.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#primer1-odgovor
besedilo: »Odgovor: pričakovani strošek je 200 € na dan, standardni odklon približno 177,5 €.« -/
theorem primer1_odgovor {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ) (h : Por P X xIz pIz) :
    ∫ ω, (200 * X ω + 50) ∂P = 200 ∧ |sd P (fun ω => 200 * X ω + 50) - 177.5| < 0.05 := by
  have h1 := primer1_strosek P X h
  have h2 := primer1_odklon P X h
  exact ⟨h1.1.trans h1.2, by rw [h2.2.2.1]; exact h2.2.2.2⟩
example := primer1_odgovor _ _ zIz

/-! ## Primer 2: serije gojišča -/

/-- Dobiček pri n pripravljenih serijah in x naročenih analizah. -/
noncomputable def dob (n x : ℝ) : ℝ := 50 * min x n - 20 * n

/-- Pomožno: E in D dobička za n = 2 in n = 3.
pomozno -/
theorem dob_ED {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X : Ω → ℝ} (h : Por P X xAn pAn) :
    ∫ ω, dob 2 (X ω) ∂P = 50 ∧ ∫ ω, dob 3 (X ω) ∂P = 50 ∧ Var[fun ω => dob 2 (X ω); P] = 400 ∧
    Var[fun ω => dob 3 (X ω); P] = 1400 := by
  refine ⟨(h.E (dob 2)).trans ?_, (h.E (dob 3)).trans ?_, (h.D (dob 2)).trans ?_, (h.D (dob 3)).trans ?_⟩ <;>
    norm_num [xAn, pAn, dob, Fin.sum_univ_succ, min_def]

/-- Pomožno: P(dobiček = v).
pomozno -/
theorem dob_P {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X : Ω → ℝ} (h : Por P X xAn pAn) (n v : ℝ) :
    P.real {ω | dob n (X ω) = v} = ∑ i, (open Classical in if dob n (xAn i) = v then pAn i else 0) := by
  classical
  exact (h.P (fun x => dob n x = v) (measurableSet_eq_fun (by unfold dob; fun_prop) measurable_const)).trans
    (Finset.sum_congr rfl fun i _ => by congr)

/-- Primer 2, korak 1.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#primer2-dve
besedilo: »Pri $n = 2$ je dobiček 10 € (ena analiza, verjetnost 0,2) ali 60 € (dve naročili ali več, verjetnost 0,8): $$\begin{aligned}E(Z_2) &= 0{,}2 \cdot 10 + 0{,}8 \cdot 60 \\ &= 50\end{aligned}$$« -/
theorem primer2_dve {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ) (h : Por P X xAn pAn) :
    P.real {ω | dob 2 (X ω) = 10} = 0.2 ∧ P.real {ω | dob 2 (X ω) = 60} = 0.8 ∧
    ∫ ω, dob 2 (X ω) ∂P = 0.2 * 10 + 0.8 * 60 ∧ (0.2 * 10 + 0.8 * 60 : ℝ) = 50 := by
  rw [dob_P h, dob_P h, (dob_ED h).1]
  norm_num [xAn, pAn, dob, Fin.sum_univ_succ, min_def]
example := primer2_dve _ _ zAn

/-- Primer 2, korak 2.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#primer2-tri
besedilo: »Pri $n = 3$ je dobiček $-10$ €, 40 € ali 90 € (ena, dve, vsaj tri analize) z verjetnostmi 0,2; 0,4; 0,4: $$\begin{aligned}E(Z_3) &= 0{,}2 \cdot (-10) + 0{,}4 \cdot 40 \\ &\quad + 0{,}4 \cdot 90 \\ &= 50\end{aligned}$$« -/
theorem primer2_tri {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ) (h : Por P X xAn pAn) :
    P.real {ω | dob 3 (X ω) = -10} = 0.2 ∧ P.real {ω | dob 3 (X ω) = 40} = 0.4 ∧ P.real {ω | dob 3 (X ω) = 90} = 0.4 ∧
    ∫ ω, dob 3 (X ω) ∂P = 0.2 * (-10) + 0.4 * 40 + 0.4 * 90 ∧ (0.2 * (-10) + 0.4 * 40 + 0.4 * 90 : ℝ) = 50 := by
  rw [dob_P h, dob_P h, dob_P h, (dob_ED h).2.1]
  norm_num [xAn, pAn, dob, Fin.sum_univ_succ, min_def]
example := primer2_tri _ _ zAn

/-- Primer 2, korak 3.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#primer2-disperzija-dve
besedilo: »$$\begin{aligned}D(Z_2) &= 0{,}2 \cdot 100 + 0{,}8 \cdot 3600 \\ &\quad - 50^2 = 400\end{aligned}$$« -/
theorem primer2_disperzija_dve {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ) (h : Por P X xAn pAn) :
    Var[fun ω => dob 2 (X ω); P] = 0.2 * 100 + 0.8 * 3600 - 50 ^ 2 ∧ (0.2 * 100 + 0.8 * 3600 - 50 ^ 2 : ℝ) = 400 := by
  rw [(dob_ED h).2.2.1]; norm_num
example := primer2_disperzija_dve _ _ zAn

/-- Primer 2, korak 4.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#primer2-disperzija-tri
besedilo: »$$\begin{aligned}D(Z_3) &= 0{,}2 \cdot 100 + 0{,}4 \cdot 1600 \\ &\quad + 0{,}4 \cdot 8100 - 50^2 \\ &= 1400\end{aligned}$$« -/
theorem primer2_disperzija_tri {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ) (h : Por P X xAn pAn) :
    Var[fun ω => dob 3 (X ω); P] = 0.2 * 100 + 0.4 * 1600 + 0.4 * 8100 - 50 ^ 2 ∧
    (0.2 * 100 + 0.4 * 1600 + 0.4 * 8100 - 50 ^ 2 : ℝ) = 1400 := by
  rw [(dob_ED h).2.2.2]; norm_num
example := primer2_disperzija_tri _ _ zAn

/-- Primer 2, odgovor.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#primer2-odgovor
besedilo: »Odgovor: obe možnosti prineseta povprečno 50 €. Pri dveh serijah je standardni odklon 20 €, pri treh približno 37,4 €, zato previden laboratorij pripravi dve.« -/
theorem primer2_odgovor {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ) (h : Por P X xAn pAn) :
    ∫ ω, dob 2 (X ω) ∂P = 50 ∧ ∫ ω, dob 3 (X ω) ∂P = 50 ∧ sd P (fun ω => dob 2 (X ω)) = 20 ∧
    |sd P (fun ω => dob 3 (X ω)) - 37.4| < 0.05 ∧ sd P (fun ω => dob 2 (X ω)) < sd P (fun ω => dob 3 (X ω)) := by
  obtain ⟨a, b, c, d⟩ := dob_ED h
  have k := koren 1400 37.35 37.45 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have e : √(400 : ℝ) = 20 := by rw [show (400 : ℝ) = 20 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  rw [sd, sd, c, d, e]
  exact ⟨a, b, rfl, by rw [abs_lt]; constructor <;> linarith [k.1, k.2], by linarith [k.1]⟩
example := primer2_odgovor _ _ zAn

/-! ## Primer 3: dve naložbi -/

/-- Pomožno: vse količine za skupno tabelo donosov.
pomozno -/
theorem don_ED {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X : Ω → ℝ × ℝ} (h : Por P X xDo pDo) :
    ∫ ω, (X ω).1 ∂P = 2 ∧ Var[fun ω => (X ω).1; P] = 1 ∧ ∫ ω, (X ω).2 ∂P = 2.2 ∧ Var[fun ω => (X ω).2; P] = 2.76 ∧
    ∫ ω, (X ω).1 * (X ω).2 ∂P = 3.8 ∧ cov[fun ω => (X ω).1, fun ω => (X ω).2; P] = -0.6 := by
  refine ⟨(h.E fun v => v.1).trans ?_, (h.D fun v => v.1).trans ?_, (h.E fun v => v.2).trans ?_, (h.D fun v => v.2).trans ?_,
    (h.E fun v => v.1 * v.2).trans ?_, (h.K (fun v => v.1) fun v => v.2).trans ?_⟩ <;>
    norm_num [xDo, pDo, Fin.sum_univ_succ]

/-- Primer 3, formuli.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#primer3-formuli
besedilo: »$D(Z) = w^2 D(X) + (1-w)^2 D(Y) + 2w(1-w)K(X,Y)$« -/
theorem primer3_formuli {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X Y : Ω → ℝ)
    (hX : MemLp X 2 P) (hY : MemLp Y 2 P) (w : ℝ) : Var[fun ω => w * X ω + (1 - w) * Y ω; P] =
    w ^ 2 * Var[X; P] + (1 - w) ^ 2 * Var[Y; P] + 2 * w * (1 - w) * cov[X, Y; P] := D_komb hX hY w (1 - w)
example := primer3_formuli (Measure.dirac ()) (fun _ => 3) (fun _ => 4) (memLp_const 3) (memLp_const 4) 0.5

/-- Primer 3, korak 1: robni porazdelitvi.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#primer3-robni
besedilo: »$X$ je 1 ali 3 z verjetnostma 0,5 in 0,5; $Y$ je 0, 2, 4 z verjetnostmi 0,3; 0,3; 0,4.« -/
theorem primer3_robni {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ × ℝ) (h : Por P X xDo pDo) :
    P.real {ω | (X ω).1 = 1} = 0.5 ∧ P.real {ω | (X ω).1 = 3} = 0.5 ∧ P.real {ω | (X ω).2 = 0} = 0.3 ∧
    P.real {ω | (X ω).2 = 2} = 0.3 ∧ P.real {ω | (X ω).2 = 4} = 0.4 := by
  classical
  have m1 : ∀ a : ℝ, MeasurableSet {v : ℝ × ℝ | v.1 = a} := fun a => measurable_fst (measurableSet_singleton a)
  have m2 : ∀ a : ℝ, MeasurableSet {v : ℝ × ℝ | v.2 = a} := fun a => measurable_snd (measurableSet_singleton a)
  rw [h.P (fun v => v.1 = 1) (m1 1), h.P (fun v => v.1 = 3) (m1 3), h.P (fun v => v.2 = 0) (m2 0),
    h.P (fun v => v.2 = 2) (m2 2), h.P (fun v => v.2 = 4) (m2 4)]
  norm_num [xDo, pDo, Fin.sum_univ_succ]
example := primer3_robni _ _ zDo

/-- Primer 3, korak 2.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#primer3-x
besedilo: »$$E(X) = 0{,}5 \cdot 1 + 0{,}5 \cdot 3 = 2$$ $$\begin{aligned}D(X) &= 0{,}5 \cdot 1 + 0{,}5 \cdot 9 - 2^2 \\ &= 1\end{aligned}$$« -/
theorem primer3_x {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ × ℝ) (h : Por P X xDo pDo) :
    ∫ ω, (X ω).1 ∂P = 0.5 * 1 + 0.5 * 3 ∧ (0.5 * 1 + 0.5 * 3 : ℝ) = 2 ∧
    Var[fun ω => (X ω).1; P] = 0.5 * 1 + 0.5 * 9 - 2 ^ 2 ∧ (0.5 * 1 + 0.5 * 9 - 2 ^ 2 : ℝ) = 1 := by
  rw [(don_ED h).1, (don_ED h).2.1]; norm_num
example := primer3_x _ _ zDo

/-- Primer 3, korak 3.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#primer3-y
besedilo: »$$E(Y) = 0{,}3 \cdot 2 + 0{,}4 \cdot 4 = 2{,}2$$ $$\begin{aligned}D(Y) &= 0{,}3 \cdot 4 + 0{,}4 \cdot 16 \\ &\quad - 2{,}2^2 = 2{,}76\end{aligned}$$« -/
theorem primer3_y {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ × ℝ) (h : Por P X xDo pDo) :
    ∫ ω, (X ω).2 ∂P = 0.3 * 2 + 0.4 * 4 ∧ (0.3 * 2 + 0.4 * 4 : ℝ) = 2.2 ∧
    Var[fun ω => (X ω).2; P] = 0.3 * 4 + 0.4 * 16 - 2.2 ^ 2 ∧ (0.3 * 4 + 0.4 * 16 - 2.2 ^ 2 : ℝ) = 2.76 := by
  rw [(don_ED h).2.2.1, (don_ED h).2.2.2.1]; norm_num
example := primer3_y _ _ zDo

/-- Primer 3, korak 4.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#primer3-produkt
besedilo: »$$\begin{aligned}E(XY) &= 0{,}1 \cdot 2 + 0{,}3 \cdot 4 \\ &\quad + 0{,}2 \cdot 6 + 0{,}1 \cdot 12 \\ &= 3{,}8\end{aligned}$$« -/
theorem primer3_produkt {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ × ℝ) (h : Por P X xDo pDo) :
    ∫ ω, (X ω).1 * (X ω).2 ∂P = 0.1 * 2 + 0.3 * 4 + 0.2 * 6 + 0.1 * 12 ∧
    (0.1 * 2 + 0.3 * 4 + 0.2 * 6 + 0.1 * 12 : ℝ) = 3.8 := by
  rw [(don_ED h).2.2.2.2.1]; norm_num
example := primer3_produkt _ _ zDo

/-- Primer 3, korak 5: kovarianca in korelacijski koeficient.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#primer3-korelacija
besedilo: »$K(X,Y) = 3{,}8 - 2 \cdot 2{,}2 = -0{,}6$ in $\rho = \frac{-0{,}6}{\sqrt{1 \cdot 2{,}76}} \approx -0{,}36$.« -/
theorem primer3_korelacija {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ × ℝ) (h : Por P X xDo pDo) :
    cov[fun ω => (X ω).1, fun ω => (X ω).2; P] = 3.8 - 2 * 2.2 ∧ (3.8 - 2 * 2.2 : ℝ) = -0.6 ∧
    rho P (fun ω => (X ω).1) (fun ω => (X ω).2) = -0.6 / √(1 * 2.76) ∧ |-0.6 / √(1 * 2.76) - (-0.36)| < 0.005 := by
  obtain ⟨-, b, -, d, -, f⟩ := don_ED h
  have k := koren (1 * 2.76) 1.66 1.67 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have p : 0 < √(1 * 2.76 : ℝ) := by linarith [k.1]
  refine ⟨by rw [f]; norm_num, by norm_num, ?_, ?_⟩
  · rw [rho, sd, sd, b, d, f, ← Real.sqrt_mul zero_le_one]
  · rw [abs_lt]
    constructor
    · rw [lt_sub_iff_add_lt, lt_div_iff₀ p]; linarith [k.1, k.2]
    · rw [sub_lt_iff_lt_add, div_lt_iff₀ p]; linarith [k.1, k.2]
example := primer3_korelacija _ _ zDo

/-- Primer 3, korak 6.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#primer3-polinom
besedilo: »$$D(Z) = 4{,}96w^2 - 6{,}72w + 2{,}76$$« -/
theorem primer3_polinom {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ × ℝ) (h : Por P X xDo pDo) (w : ℝ) :
    Var[fun ω => w * (X ω).1 + (1 - w) * (X ω).2; P] = 4.96 * w ^ 2 - 6.72 * w + 2.76 := by
  have := h.mera
  rw [primer3_formuli P _ _ (h.L2 fun v => v.1) (h.L2 fun v => v.2), (don_ED h).2.1, (don_ED h).2.2.2.1, (don_ED h).2.2.2.2.2]
  ring
example := primer3_polinom _ _ zDo 0.5

/-- Primer 3, korak 7: ničla odvoda in minimum.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#primer3-minimum
besedilo: »Odvod $9{,}92w - 6{,}72$ je nič pri $w = \frac{6{,}72}{9{,}92} \approx 0{,}677$. Vodilni koeficient je pozitiven, zato je to minimum.« -/
theorem primer3_minimum : (∀ w : ℝ, HasDerivAt (fun w : ℝ => 4.96 * w ^ 2 - 6.72 * w + 2.76) (9.92 * w - 6.72) w) ∧
    (∀ w : ℝ, 9.92 * w - 6.72 = 0 ↔ w = 6.72 / 9.92) ∧ |(6.72 / 9.92 : ℝ) - 0.677| < 0.0005 ∧
    ∀ w : ℝ, 4.96 * (6.72 / 9.92 : ℝ) ^ 2 - 6.72 * (6.72 / 9.92) + 2.76 ≤ 4.96 * w ^ 2 - 6.72 * w + 2.76 := by
  refine ⟨fun w => ?_, fun w => ?_, by rw [abs_lt]; norm_num, fun w => ?_⟩
  · refine ((((hasDerivAt_pow 2 w).const_mul 4.96).fun_sub ((hasDerivAt_id' w).const_mul 6.72)).add_const 2.76).congr_deriv ?_
    norm_num; ring
  · rw [eq_div_iff (by norm_num)]; constructor <;> intro h <;> linarith
  · nlinarith [sq_nonneg (w - 6.72 / 9.92)]

/-- Primer 3, odgovor.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#primer3-odgovor
besedilo: »Odgovor: v $X$ vložimo približno 67,7 % denarja. Disperzija je takrat približno 0,48, manj kot pri kateri koli posamezni naložbi (1 in 2,76).« -/
theorem primer3_odgovor {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ × ℝ) (h : Por P X xDo pDo) :
    (0 ≤ (6.72 / 9.92 : ℝ) ∧ (6.72 / 9.92 : ℝ) ≤ 1 ∧ |(6.72 / 9.92 : ℝ) - 0.677| < 0.0005) ∧
    |Var[fun ω => (6.72 / 9.92) * (X ω).1 + (1 - 6.72 / 9.92) * (X ω).2; P] - 0.48| < 0.005 ∧
    Var[fun ω => (6.72 / 9.92) * (X ω).1 + (1 - 6.72 / 9.92) * (X ω).2; P] < Var[fun ω => (X ω).1; P] ∧
    Var[fun ω => (X ω).1; P] = 1 ∧ Var[fun ω => (X ω).2; P] = 2.76 ∧
    ∀ w : ℝ, Var[fun ω => (6.72 / 9.92) * (X ω).1 + (1 - 6.72 / 9.92) * (X ω).2; P] ≤
      Var[fun ω => w * (X ω).1 + (1 - w) * (X ω).2; P] := by
  refine ⟨by rw [abs_lt]; norm_num, ?_, ?_, (don_ED h).2.1, (don_ED h).2.2.2.1, fun w => ?_⟩
  · rw [primer3_polinom P X h, abs_lt]; norm_num
  · rw [primer3_polinom P X h, (don_ED h).2.1]; norm_num
  · rw [primer3_polinom P X h, primer3_polinom P X h]; exact primer3_minimum.2.2.2 w
example := primer3_odgovor _ _ zDo

/-! ## Primer 4: zadrževalnik -/

/-- Pomožno: E(X), E(X²), D(X) za gostoto 2x.
pomozno -/
theorem lin_ED {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X : Ω → ℝ} (h : Zvezna P X flin) :
    MemLp X 2 P ∧ (∀ m : ℕ, ∫ ω, X ω ^ m ∂P = ∫ x in (0 : ℝ)..1, x ^ m * (2 * x)) ∧ Var[X; P] = 1 / 18 := by
  have e : ∀ m : ℕ, ∫ ω, X ω ^ m ∂P = ∫ x in (0 : ℝ)..1, x ^ m * (2 * x) := by
    intro m
    rw [h.E (fun x => x ^ m) (by fun_prop)]
    exact (odsek 0 1 zero_le_one (fun x => x ^ m) (fun x => 2 * x) (by fun_prop) (by fun_prop)).1
  have l := (h.D (odsek 0 1 zero_le_one (fun x => x ^ 2) (fun x => 2 * x) (by fun_prop) (by fun_prop)).2).1
  have := h.mera
  refine ⟨l, e, ?_⟩
  have e1 := e 1
  have q : ∀ m : ℕ, ∫ x in (0 : ℝ)..1, x ^ m * (2 * x) = 2 / (m + 2) := by
    intro m
    have : ∀ x : ℝ, x ^ m * (2 * x) = 2 * x ^ (m + 1) := fun x => by ring
    simp_rw [this]
    rw [intervalIntegral.integral_const_mul, integral_pow]; push_cast
    have : (m : ℝ) + 1 + 1 ≠ 0 := by positivity
    simp; ring
  simp only [pow_one] at e1
  rw [D_rac l, e 2, e1, show (∫ x in (0 : ℝ)..1, x * (2 * x)) = ∫ x in (0 : ℝ)..1, x ^ 1 * (2 * x) by simp only [pow_one], q, q]
  norm_num

/-- Primer 4, formula za momente.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#primer4-formula
besedilo: »$E(X^m) = \int_0^1 x^m f(x)\,dx$« -/
theorem primer4_formula {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ) (h : Zvezna P X flin) (m : ℕ) :
    ∫ ω, X ω ^ m ∂P = ∫ x in (0 : ℝ)..1, x ^ m * flin x := by
  rw [(lin_ED h).2.1 m]
  refine intervalIntegral.integral_congr fun x hx => ?_
  rw [uIcc_of_le zero_le_one] at hx
  simp only [flin, ite_eq_left (show 0 ≤ x ∧ x ≤ 1 from hx)]
example := primer4_formula _ _ zLin 2

/-- Primer 4, korak 1.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#primer4-e
besedilo: »$E(X) = \int_0^1 2x^2\,dx = \frac{2}{3}$, ker vrednost $x$ utežimo z gostoto.« -/
theorem primer4_e {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ) (h : Zvezna P X flin) :
    ∫ ω, X ω ∂P = ∫ x in (0 : ℝ)..1, 2 * x ^ 2 ∧ ∫ x in (0 : ℝ)..1, 2 * x ^ 2 = 2 / 3 := by
  have := (lin_ED h).2.1 1
  simp only [pow_one] at this
  refine ⟨by rw [this]; congr 1; ext x; ring, ?_⟩
  rw [intervalIntegral.integral_const_mul, integral_pow]; norm_num
example := primer4_e _ _ zLin

/-- Primer 4, korak 2.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#primer4-e2
besedilo: »$E(X^2) = \int_0^1 2x^3\,dx = \frac{1}{2}$.« -/
theorem primer4_e2 {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ) (h : Zvezna P X flin) :
    ∫ ω, X ω ^ 2 ∂P = ∫ x in (0 : ℝ)..1, 2 * x ^ 3 ∧ ∫ x in (0 : ℝ)..1, 2 * x ^ 3 = 1 / 2 := by
  refine ⟨by rw [(lin_ED h).2.1 2]; congr 1; ext x; ring, ?_⟩
  rw [intervalIntegral.integral_const_mul, integral_pow]; norm_num
example := primer4_e2 _ _ zLin

/-- Primer 4, disperzija deleža.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#primer4-d
besedilo: »$D(X) = \frac{1}{2} - \left(\frac{2}{3}\right)^2 = \frac{1}{18}$.« -/
theorem primer4_d {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ) (h : Zvezna P X flin) :
    Var[X; P] = 1 / 2 - (2 / 3) ^ 2 ∧ (1 / 2 - (2 / 3) ^ 2 : ℝ) = 1 / 18 := by
  rw [(lin_ED h).2.2]; norm_num
example := primer4_d _ _ zLin

/-- Primer 4, prostornina.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#primer4-z
besedilo: »$E(Z) = 900 \cdot \frac{2}{3} - 400 = 200$ in $D(Z) = 900^2 \cdot \frac{1}{18} = 45000$.« -/
theorem primer4_z {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ) (h : Zvezna P X flin) :
    ∫ ω, (900 * X ω - 400) ∂P = 900 * (2 / 3) - 400 ∧ (900 * (2 / 3) - 400 : ℝ) = 200 ∧
    Var[fun ω => 900 * X ω - 400; P] = 900 ^ 2 * (1 / 18) ∧ (900 ^ 2 * (1 / 18) : ℝ) = 45000 := by
  have := h.mera
  have f := primer1_formuli P X (lin_ED h).1 900 (-400)
  simp only [← sub_eq_add_neg] at f
  rw [f.1, f.2, (primer4_e P X h).1, (primer4_e P X h).2, (lin_ED h).2.2]; norm_num
example := primer4_z _ _ zLin

/-- Primer 4, odgovor; verjetnost primanjkljaja.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#primer4-odgovor
besedilo: »Pričakujemo 200 m³ vode za namakanje, standardni odklon pa je $\sqrt{45000} \approx 212{,}1$ m³. Primanjkljaj ni redek: nastane pri $X < \frac{4}{9}$, torej z verjetnostjo $\left(\frac{4}{9}\right)^2 \approx 0{,}20$.« -/
theorem primer4_odgovor {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ) (h : Zvezna P X flin) :
    ∫ ω, (900 * X ω - 400) ∂P = 200 ∧ sd P (fun ω => 900 * X ω - 400) = √45000 ∧ |√45000 - 212.1| < 0.05 ∧
    (∀ ω, 900 * X ω - 400 < 0 ↔ X ω < 4 / 9) ∧ P.real {ω | 900 * X ω - 400 < 0} = (4 / 9) ^ 2 ∧ |((4 / 9) ^ 2 : ℝ) - 0.20| < 0.005 := by
  have z := primer4_z P X h
  have k := koren 45000 212.05 212.15 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨z.1.trans z.2.1, by rw [sd, z.2.2.1, z.2.2.2], by rw [abs_lt]; constructor <;> linarith [k.1, k.2],
    fun ω => ⟨fun h => by linarith, fun h => by linarith⟩, ?_, by norm_num [abs_lt]⟩
  have := h.mera
  have hs : MeasurableSet {ω | 900 * X ω - 400 < 0} := measurableSet_lt ((h.merljiva.const_mul 900).sub_const 400) measurable_const
  have m : Measurable fun x : ℝ => if 900 * x - 400 < 0 then (1 : ℝ) else 0 :=
    Measurable.ite (measurableSet_lt (by fun_prop) measurable_const) measurable_const measurable_const
  have e := h.E _ m
  have e1 : (fun ω => if 900 * X ω - 400 < 0 then (1 : ℝ) else 0) = {ω | 900 * X ω - 400 < 0}.indicator 1 := by
    ext ω
    by_cases hq : 900 * X ω - 400 < 0
    · rw [ite_eq_left hq]; exact (Set.indicator_of_mem (show ω ∈ {ω | 900 * X ω - 400 < 0} from hq) (1 : Ω → ℝ)).symm
    · rw [ite_eq_right hq]; exact (Set.indicator_of_notMem (show ω ∉ {ω | 900 * X ω - 400 < 0} from hq) (1 : Ω → ℝ)).symm
  rw [e1, integral_indicator_one hs] at e
  rw [e]
  have e2 : (fun x : ℝ => (if 900 * x - 400 < 0 then (1 : ℝ) else 0) * flin x) =ᵐ[volume]
      fun x => 1 * (if 0 ≤ x ∧ x ≤ 4 / 9 then 2 * x else 0) := by
    have h0 : ∀ᵐ x : ℝ, x ≠ 4 / 9 := by simp [ae_iff]
    filter_upwards [h0] with x hx
    unfold flin
    rcases lt_or_gt_of_ne hx with h1 | h1
    · rw [ite_eq_left (by linarith : 900 * x - 400 < 0)]
      by_cases h2 : 0 ≤ x
      · rw [ite_eq_left ⟨h2, by linarith⟩, ite_eq_left ⟨h2, h1.le⟩]
      · rw [ite_eq_right fun a => h2 a.1, ite_eq_right fun a => h2 a.1]
    · rw [ite_eq_right (by linarith : ¬ 900 * x - 400 < 0), zero_mul, ite_eq_right fun a => absurd a.2 (not_le.mpr h1), mul_zero]
  rw [integral_congr_ae e2, (odsek 0 (4 / 9) (by norm_num) (fun _ => 1) (fun x => 2 * x) (by fun_prop) (by fun_prop)).1]
  simp only [one_mul]
  rw [intervalIntegral.integral_const_mul, integral_id]; norm_num
example := primer4_odgovor _ _ zLin

/-! ## Pogoste napake in povzetek -/

/-- Pogosta napaka: seštevajo se disperzije, ne odkloni.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#napaka-odkloni
besedilo: »Seštevajo se disperzije: $9 + 16 = 25$, odklon je 5.« -/
theorem napaka_odkloni {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X Y : Ω → ℝ) (hX : MemLp X 2 P)
    (hY : MemLp Y 2 P) (h : IndepFun X Y P) (dX : sd P X = 3) (dY : sd P Y = 4) :
    Var[fun ω => X ω + Y ω; P] = 9 + 16 ∧ (9 + 16 : ℝ) = 25 ∧ sd P (fun ω => X ω + Y ω) = 5 := by
  have e1 : Var[X; P] = 9 := by rw [← (disperzija P X hX).2.2, dX]; norm_num
  have e2 : Var[Y; P] = 16 := by rw [← (disperzija P Y hY).2.2, dY]; norm_num
  have e3 : Var[fun ω => X ω + Y ω; P] = 9 + 16 := by rw [h.variance_fun_add hX hY, e1, e2]
  exact ⟨e3, by norm_num, by rw [sd, e3, show (9 + 16 : ℝ) = 5 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]⟩
example := napaka_odkloni (mPi 2 ![1 / 2, 1 / 2]) (fun ω => 3 * (![-1, 1] : Fin 2 → ℝ) (ω 0))
  (fun ω => 4 * (![-1, 1] : Fin 2 → ℝ) (ω 1)) ((zPm_D 2 1 one_pos 0).1.const_mul 3) ((zPm_D 2 1 one_pos 1).1.const_mul 4)
  (((zPm 2 1 one_pos).1.indepFun (by decide : (0 : Fin 2) ≠ 1)).comp
    (show Measurable fun x : ℝ => 3 * x by fun_prop) (show Measurable fun x : ℝ => 4 * x by fun_prop))
  (by rw [sd, variance_const_mul, ((zPm_D 2 1 one_pos 0).2.2), one_pow, mul_one, Real.sqrt_sq (by norm_num)])
  (by rw [sd, variance_const_mul, ((zPm_D 2 1 one_pos 1).2.2), one_pow, mul_one, Real.sqrt_sq (by norm_num)])

/-- Pogosta napaka: disperzija razlike.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#napaka-razlika
besedilo: »Minus pred $Y$ se kvadrira, zato pri neodvisnih $D(X-Y) = D(X) + D(Y)$.« -/
theorem napaka_razlika {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X Y : Ω → ℝ) (hX : MemLp X 2 P)
    (hY : MemLp Y 2 P) (h : IndepFun X Y P) : Var[fun ω => X ω - Y ω; P] = Var[X; P] + Var[Y; P] := by
  rw [variance_fun_sub hX hY, h.covariance_eq_zero hX hY]; ring
example := napaka_razlika (mPi 2 ![1 / 2, 1 / 2]) _ _ ((zPm_D 2 1 one_pos 0).1) ((zPm_D 2 1 one_pos 1).1)
  ((zPm 2 1 one_pos).1.indepFun (by decide : (0 : Fin 2) ≠ 1))

/-- Pogosta napaka: faktor brez kvadrata.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#napaka-faktor
besedilo: »Pravilno je $D(2X) = 4D(X)$.« -/
theorem napaka_faktor {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ) :
    Var[fun ω => 2 * X ω; P] = 4 * Var[X; P] := by rw [variance_const_mul]; norm_num
example := napaka_faktor (mD pIz) xIz

/-- Pogosta napaka: iz kovariance 0 ne sledi neodvisnost.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#napaka-kovarianca
besedilo: »Pri $Y = X^2$ iz razlage je 0, spremenljivki pa sta odvisni.« -/
theorem napaka_kovarianca {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ) (h : Por P X xTri tretjina) :
    cov[X, fun ω => X ω ^ 2; P] = 0 ∧ ¬ IndepFun X (fun ω => X ω ^ 2) P := ⟨(proti h).2.2.1, (proti h).2.2.2.2.2.2⟩
example := napaka_kovarianca _ _ zTri

/-- Povzetek: računska oblika disperzije.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#povzetek-disperzija
besedilo: »$$D(X) = E(X^2) - \big(E(X)\big)^2$$ - **Premik in faktor:** $D(aX+b) = a^2 D(X)$.« -/
theorem povzetek_disperzija {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : Ω → ℝ)
    (hX : MemLp X 2 P) (a b : ℝ) : Var[X; P] = ∫ ω, X ω ^ 2 ∂P - (∫ ω, X ω ∂P) ^ 2 ∧
    Var[fun ω => a * X ω + b; P] = a ^ 2 * Var[X; P] := ⟨D_rac hX, (premik_faktor P X hX a b).2⟩
example := povzetek_disperzija (Measure.dirac ()) (fun _ => 3) (memLp_const 3) 2 1

/-- Povzetek: disperzija vsote.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#povzetek-vsota
besedilo: »**Disperzija vsote** vsebuje kovarianco: $$\begin{aligned}D(X+Y) ={} & D(X) + D(Y) \\ & + 2K(X,Y)\end{aligned}$$« -/
theorem povzetek_vsota {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X Y : Ω → ℝ) (hX : MemLp X 2 P)
    (hY : MemLp Y 2 P) : Var[fun ω => X ω + Y ω; P] = Var[X; P] + Var[Y; P] + 2 * cov[X, Y; P] := by
  rw [variance_fun_add hX hY]; ring
example := povzetek_vsota (Measure.dirac ()) (fun _ => 3) (fun _ => 4) (memLp_const 3) (memLp_const 4)

/-! ## Naloga 1: detektorji brez vračanja

Izid je vložitev e : Fin 4 ↪ Fin 10 (zaporedje štirih različnih detektorjev); pokvarjeni so detektorji 0, 1, 2. -/

/-- Vsa zaporedja štirih različnih detektorjev izmed desetih. -/
abbrev Izbor : Type := Fin 4 ↪ Fin 10

/-- Pričakovana vrednost pri enako verjetnih izborih. -/
noncomputable def Ez (T : Izbor → ℝ) : ℝ := (∑ e, T e) / Fintype.card Izbor

/-- Disperzija pri enako verjetnih izborih. -/
noncomputable def Dz (T : Izbor → ℝ) : ℝ := Ez fun e => (T e - Ez T) ^ 2

/-- Kovarianca pri enako verjetnih izborih. -/
noncomputable def Kz (T U : Izbor → ℝ) : ℝ := Ez fun e => (T e - Ez T) * (U e - Ez U)

/-- Indikator: i-ti izbrani detektor je pokvarjen. -/
noncomputable def ind (i : Fin 4) (e : Izbor) : ℝ := if e i < 3 then 1 else 0

/-- Število pokvarjenih med izbranimi. -/
noncomputable def stp (e : Izbor) : ℝ := ∑ i, ind i e

/-- Pomožno: vseh izborov je 10 · 9 · 8 · 7.
pomozno -/
theorem izbor_card : Fintype.card Izbor = 5040 := by
  rw [Fintype.card_embedding_eq, Fintype.card_fin, Fintype.card_fin]; decide

/-- Pomožno: vsak urejen par različnih detektorjev je na mestih i, j enako pogost.
pomozno -/
theorem par_pogost (i j : Fin 4) (q r : Fin 10 × Fin 10) (hq : q.1 ≠ q.2) (hr : r.1 ≠ r.2) :
    (Finset.univ.filter fun e : Izbor => (e i, e j) = q).card = (Finset.univ.filter fun e : Izbor => (e i, e j) = r).card := by
  obtain ⟨s, h1, h2⟩ : ∃ s : Equiv.Perm (Fin 10), s q.1 = r.1 ∧ s q.2 = r.2 := by
    have h3 : Equiv.swap q.1 r.1 q.2 ≠ r.1 := by
      intro h
      have h4 : Equiv.swap q.1 r.1 q.2 = Equiv.swap q.1 r.1 q.1 := by rw [h, Equiv.swap_apply_left]
      exact hq ((Equiv.swap q.1 r.1).injective h4).symm
    refine ⟨(Equiv.swap q.1 r.1).trans (Equiv.swap (Equiv.swap q.1 r.1 q.2) r.2), ?_, ?_⟩
    · rw [Equiv.trans_apply, Equiv.swap_apply_left, Equiv.swap_apply_of_ne_of_ne h3.symm hr]
    · rw [Equiv.trans_apply, Equiv.swap_apply_left]
  refine Finset.card_bij' (fun e _ => e.trans s.toEmbedding) (fun e _ => e.trans s.symm.toEmbedding) ?_ ?_ ?_ ?_
  · intro e he
    have h := (Finset.mem_filter.mp he).2
    refine Finset.mem_filter.mpr ⟨Finset.mem_univ _, ?_⟩
    change (s (e i), s (e j)) = r
    rw [show e i = q.1 from congrArg Prod.fst h, show e j = q.2 from congrArg Prod.snd h, h1, h2]
  · intro e he
    have h := (Finset.mem_filter.mp he).2
    refine Finset.mem_filter.mpr ⟨Finset.mem_univ _, ?_⟩
    change (s.symm (e i), s.symm (e j)) = q
    rw [show e i = r.1 from congrArg Prod.fst h, show e j = r.2 from congrArg Prod.snd h, ← h1, ← h2]
    simp
  · intro e _; ext x; simp
  · intro e _; ext x; simp

/-- Pomožno: število izborov z lastnostjo Q para (e i, e j) je 56-krat število parov.
pomozno -/
theorem st_parov (i j : Fin 4) (hij : i ≠ j) (Q : Fin 10 × Fin 10 → Prop) [DecidablePred Q] :
    (Finset.univ.filter fun e : Izbor => Q (e i, e j)).card = 56 * ((Finset.univ : Finset (Fin 10)).offDiag.filter Q).card := by
  have h : ∀ (R : Fin 10 × Fin 10 → Prop) [DecidablePred R], (Finset.univ.filter fun e : Izbor => R (e i, e j)).card =
      ((Finset.univ : Finset (Fin 10)).offDiag.filter R).card * (Finset.univ.filter fun e : Izbor => (e i, e j) = (0, 1)).card := by
    intro R _
    rw [Finset.card_eq_sum_card_fiberwise (f := fun e : Izbor => (e i, e j)) (t := (Finset.univ : Finset (Fin 10)).offDiag.filter R)]
    · rw [Finset.sum_congr rfl (g := fun _ => (Finset.univ.filter fun e : Izbor => (e i, e j) = (0, 1)).card), Finset.sum_const,
        smul_eq_mul]
      intro q hq
      have h1 := Finset.mem_filter.mp hq
      rw [Finset.filter_filter, ← par_pogost i j q (0, 1) (Finset.mem_offDiag.mp h1.1).2.2 (by decide)]
      congr 1; ext e
      simp only [Finset.mem_filter, Finset.mem_univ, true_and]
      exact ⟨fun a => a.2, fun a => ⟨by rw [a]; exact h1.2, a⟩⟩
    · intro e he
      have h2 := (Finset.mem_filter.mp (Finset.mem_coe.mp he)).2
      exact Finset.mem_coe.mpr (Finset.mem_filter.mpr
        ⟨Finset.mem_offDiag.mpr ⟨Finset.mem_univ _, Finset.mem_univ _, fun a => hij (e.injective a)⟩, h2⟩)
  have h3 := h fun _ => True
  have h4 : ((Finset.univ : Finset (Fin 10)).offDiag.filter fun _ => True).card = 90 := by decide +kernel
  have h5 := izbor_card
  rw [h4, Finset.filter_true, Finset.card_univ, h5] at h3
  rw [h Q, mul_comm]
  congr 1
  omega

/-- Pomožno: vsota indikatorja lastnosti para.
pomozno -/
theorem Ez_par (i j : Fin 4) (hij : i ≠ j) (Q : Fin 10 × Fin 10 → Prop) [DecidablePred Q] :
    Ez (fun e => if Q (e i, e j) then 1 else 0) = ((Finset.univ : Finset (Fin 10)).offDiag.filter Q).card / 90 := by
  rw [Ez, Finset.sum_boole, st_parov i j hij Q, izbor_card]; push_cast; ring

/-- Pomožno: E(I_i) = 0,3 in E(I_i I_j) = 1/15.
pomozno -/
theorem Ez_ind : (∀ i, Ez (ind i) = 0.3) ∧ ∀ i j, i ≠ j → Ez (fun e => ind i e * ind j e) = 1 / 15 := by
  constructor
  · intro i
    obtain ⟨j, hj⟩ : ∃ j, i ≠ j := ⟨i + 1, by revert i; decide⟩
    have h := Ez_par i j hj fun q => q.1 < 3
    rw [show ((Finset.univ : Finset (Fin 10)).offDiag.filter fun q => q.1 < 3).card = 27 by decide +kernel] at h
    refine Eq.trans h (by norm_num)
  · intro i j hj
    have h := Ez_par i j hj fun q => q.1 < 3 ∧ q.2 < 3
    rw [show ((Finset.univ : Finset (Fin 10)).offDiag.filter fun q => q.1 < 3 ∧ q.2 < 3).card = 6 by decide +kernel] at h
    refine Eq.trans ?_ (h.trans (by norm_num))
    congr 1; ext e
    simp only [ind]
    by_cases h1 : e i < 3 <;> by_cases h2 : e j < 3 <;> simp [h1, h2]

/-- Pomožno: linearnost pri enako verjetnih izborih.
pomozno -/
theorem Ez_lin (T U : Izbor → ℝ) (a b c : ℝ) : Ez (fun e => a * T e + b * U e + c) = a * Ez T + b * Ez U + c := by
  have h : (Fintype.card Izbor : ℝ) ≠ 0 := by rw [izbor_card]; norm_num
  rw [Ez, Ez, Ez, Finset.sum_add_distrib, Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum, Finset.sum_const,
    Finset.card_univ, nsmul_eq_mul]
  field_simp

/-- Pomožno: E vsote je vsota E.
pomozno -/
theorem Ez_vsota {ι : Type*} (s : Finset ι) (T : ι → Izbor → ℝ) : Ez (fun e => ∑ i ∈ s, T i e) = ∑ i ∈ s, Ez (T i) := by
  simp only [Ez]; rw [Finset.sum_comm, Finset.sum_div]

/-- Pomožno: računski obliki.
pomozno -/
theorem Kz_rac (T U : Izbor → ℝ) : Kz T U = Ez (fun e => T e * U e) - Ez T * Ez U ∧ Dz T = Kz T T := by
  refine ⟨?_, by rw [Dz, Kz]; congr 1; ext e; ring⟩
  have h1 := Ez_lin (fun e => T e * U e) (fun e => -Ez U * T e + -Ez T * U e + 0) 1 1 (Ez T * Ez U)
  rw [Ez_lin T U] at h1
  rw [Kz]
  refine Eq.trans ?_ (h1.trans (by ring))
  congr 1; ext e; ring

/-- Naloga 1, korak 1.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#naloga1-e
besedilo: »Vsako mesto ima enako možnost: $E(I_i) = 0{,}3$. Zato je $E(X) = 4 \cdot 0{,}3 = 1{,}2$, čeprav so indikatorji odvisni.« -/
theorem naloga1_e : (∀ i, Ez (ind i) = 0.3) ∧ Ez stp = 4 * 0.3 ∧ (4 * 0.3 : ℝ) = 1.2 ∧ ∀ i j, i ≠ j → Kz (ind i) (ind j) ≠ 0 := by
  refine ⟨Ez_ind.1, ?_, by norm_num, fun i j h => ?_⟩
  · unfold stp
    rw [Ez_vsota, Finset.sum_congr rfl fun i _ => Ez_ind.1 i]; norm_num
  · rw [(Kz_rac _ _).1, Ez_ind.2 i j h, Ez_ind.1, Ez_ind.1]; norm_num
example := naloga1_e.2.2.2 0 1 (by decide)

/-- Naloga 1, korak 2.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#naloga1-d-ind
besedilo: »$D(I_i) = 0{,}3 \cdot 0{,}7 = 0{,}21$.« -/
theorem naloga1_d_ind (i : Fin 4) : Dz (ind i) = 0.3 * 0.7 ∧ (0.3 * 0.7 : ℝ) = 0.21 := by
  refine ⟨?_, by norm_num⟩
  have h : (fun e => ind i e * ind i e) = ind i := by ext e; simp only [ind]; split_ifs <;> norm_num
  rw [(Kz_rac _ (ind i)).2, (Kz_rac _ _).1, h, Ez_ind.1]; norm_num

/-- Naloga 1, korak 3: kovarianca različnih indikatorjev.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#naloga1-kovarianca
besedilo: »Za $i \ne j$ je $E(I_iI_j) = \frac{3}{10} \cdot \frac{2}{9} = \frac{1}{15}$, torej $K(I_i, I_j) = \frac{1}{15} - \frac{9}{100} = -\frac{7}{300}$.« -/
theorem naloga1_kovarianca (i j : Fin 4) (h : i ≠ j) : Ez (fun e => ind i e * ind j e) = 3 / 10 * (2 / 9) ∧
    (3 / 10 * (2 / 9) : ℝ) = 1 / 15 ∧ Kz (ind i) (ind j) = 1 / 15 - 9 / 100 ∧ (1 / 15 - 9 / 100 : ℝ) = -(7 / 300) := by
  rw [(Kz_rac _ _).1, Ez_ind.2 i j h, Ez_ind.1, Ez_ind.1]; norm_num
example := naloga1_kovarianca 0 1 (by decide)

/-- Naloga 1, korak 4: disperzija števila pokvarjenih.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#naloga1-d
besedilo: »Takih urejenih parov je $4 \cdot 3 = 12$, zato $$\begin{aligned}D(X) &= 4 \cdot 0{,}21 + 12 \cdot \left(-\frac{7}{300}\right) \\ &= 0{,}56\end{aligned}$$« -/
theorem naloga1_d : (Finset.univ : Finset (Fin 4)).offDiag.card = 4 * 3 ∧ (4 * 3 : ℕ) = 12 ∧
    Dz stp = ∑ i, Dz (ind i) + ∑ q ∈ (Finset.univ : Finset (Fin 4)).offDiag, Kz (ind q.1) (ind q.2) ∧
    Dz stp = 4 * 0.21 + 12 * (-(7 / 300)) ∧ (4 * 0.21 + 12 * (-(7 / 300)) : ℝ) = 0.56 := by
  have c : (Finset.univ : Finset (Fin 4)).offDiag.card = 12 := by decide
  have a : ∑ i, Dz (ind i) = 4 * 0.21 := by
    rw [Finset.sum_congr rfl fun i _ => (naloga1_d_ind i).1.trans (naloga1_d_ind i).2]; norm_num
  have b : ∑ q ∈ (Finset.univ : Finset (Fin 4)).offDiag, Kz (ind q.1) (ind q.2) = 12 * (-(7 / 300)) := by
    rw [Finset.sum_congr rfl (g := fun _ => (-(7 / 300) : ℝ)), Finset.sum_const, c]
    · norm_num
    · intro q hq
      have h := naloga1_kovarianca q.1 q.2 (Finset.mem_offDiag.mp hq).2.2
      exact h.2.2.1.trans h.2.2.2
  have d : Dz stp = 0.56 := by
    have e : (fun e => stp e * stp e) = fun e => ∑ i, ∑ j, ind i e * ind j e := by ext e; rw [stp, Finset.sum_mul_sum]
    have f : ∀ i j, Ez (fun e => ind i e * ind j e) = 1 / 15 + if i = j then 7 / 30 else 0 := by
      intro i j
      split_ifs with h
      · subst h
        have h : (fun e => ind i e * ind i e) = ind i := by ext e; simp only [ind]; split_ifs <;> norm_num
        rw [h, Ez_ind.1]; norm_num
      · rw [Ez_ind.2 i j h, add_zero]
    rw [(Kz_rac _ stp).2, (Kz_rac _ _).1, e, Ez_vsota]
    simp_rw [Ez_vsota, f]
    rw [naloga1_e.2.1]
    simp_rw [Finset.sum_add_distrib, Finset.sum_ite_eq]
    norm_num
  refine ⟨c, by norm_num, ?_, ?_, by norm_num⟩
  · rw [a, b, d]; norm_num
  · rw [d]; norm_num

/-- Naloga 1, korak 5 in odgovor: strošek.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#naloga1-strosek
besedilo: »Strošek je $S = 30X + 10$: $E(S) = 30 \cdot 1{,}2 + 10 = 46$ in $\sigma(S) = 30 \cdot \sqrt{0{,}56} \approx 22{,}4$.« -/
theorem naloga1_strosek : Ez (fun e => 30 * stp e + 10) = 30 * 1.2 + 10 ∧ (30 * 1.2 + 10 : ℝ) = 46 ∧
    √(Dz fun e => 30 * stp e + 10) = 30 * √0.56 ∧ |30 * √0.56 - 22.4| < 0.05 := by
  have h1 : Ez (fun e => 30 * stp e + 10) = 30 * 1.2 + 10 := by
    have h := Ez_lin stp stp 30 0 10
    rw [naloga1_e.2.1] at h
    refine Eq.trans ?_ (h.trans (by norm_num))
    congr 1; ext e; ring
  have h2 : Dz (fun e => 30 * stp e + 10) = 30 ^ 2 * Dz stp := by
    rw [Dz, h1, Dz, naloga1_e.2.1]
    have h := Ez_lin (fun e => (stp e - 4 * 0.3) ^ 2) stp (30 ^ 2) 0 0
    refine Eq.trans ?_ (h.trans (by ring))
    congr 1; ext e; ring
  have k := koren 0.56 0.7483 0.748332 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨h1, by norm_num, ?_, by rw [abs_lt]; constructor <;> linarith [k.1, k.2]⟩
  rw [h2, Real.sqrt_mul (by norm_num), Real.sqrt_sq (by norm_num), naloga1_d.2.2.2.1, naloga1_d.2.2.2.2]

/-- Naloga 1, korak 6: z vračanjem je disperzija večja.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#naloga1-vracanje
besedilo: »Z vračanjem je $X$ binomska in $D(X) = 4 \cdot 0{,}3 \cdot 0{,}7 = 0{,}84$. Brez vračanja je disperzija manjša« -/
theorem naloga1_vracanje {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (I : Fin 4 → Ω → ℝ)
    (hi : iIndepFun I P) (h : ∀ i, Por P (I i) ![0, 1] ![1 - 0.3, 0.3]) : Var[fun ω => ∑ i, I i ω; P] = 4 * 0.3 * 0.7 ∧
    (4 * 0.3 * 0.7 : ℝ) = 0.84 ∧ Dz stp < Var[fun ω => ∑ i, I i ω; P] := by
  have h1 := (indikatorji hi h).2.2
  rw [h1, naloga1_d.2.2.2.1]; norm_num
example := by
  have h := zPi 4 ![0, 1] ![1 - 0.3, 0.3] (by intro i j; fin_cases i <;> fin_cases j <;> norm_num)
    (fun i => by fin_cases i <;> norm_num) (by norm_num [Fin.sum_univ_succ])
  have := (h.2 0).mera
  exact naloga1_vracanje _ _ h.1 h.2

/-- Naloga 1, odgovor.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#naloga1-odgovor
besedilo: »Odgovor: pričakovani strošek je 46 €, standardni odklon približno 22,4 €.« -/
theorem naloga1_odgovor : Ez (fun e => 30 * stp e + 10) = 46 ∧ |√(Dz fun e => 30 * stp e + 10) - 22.4| < 0.05 :=
  ⟨naloga1_strosek.1.trans naloga1_strosek.2.1, by rw [naloga1_strosek.2.2.1]; exact naloga1_strosek.2.2.2⟩

/-! ## Naloga 2 -/

/-- Naloga 2, izrek o disperziji vsote.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#naloga2-izrek
besedilo: »Izrek: če $E(X^2)$ in $E(Y^2)$ obstajata, je $$\begin{aligned}D(X+Y) ={} & D(X) + D(Y) \\ & + 2K(X,Y)\end{aligned}$$« -/
theorem naloga2_izrek {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X Y : Ω → ℝ) (mX : AEStronglyMeasurable X P)
    (mY : AEStronglyMeasurable Y P) (hX : Integrable (fun ω => X ω ^ 2) P) (hY : Integrable (fun ω => Y ω ^ 2) P) :
    Var[fun ω => X ω + Y ω; P] = Var[X; P] + Var[Y; P] + 2 * cov[X, Y; P] :=
  povzetek_vsota P X Y ((memLp_two_iff_integrable_sq mX).mpr hX) ((memLp_two_iff_integrable_sq mY).mpr hY)
example := naloga2_izrek (Measure.dirac ()) (fun _ => 3) (fun _ => 4) aestronglyMeasurable_const aestronglyMeasurable_const
  (integrable_const _) (integrable_const _)

/-- Naloga 2, dokaz.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#naloga2-dokaz
besedilo: »Po linearnosti je $X + Y - E(X+Y) = U + V$. 3. Zato je $$\begin{aligned}D(X+Y) &= E((U+V)^2) \\ &= E(U^2) + 2E(UV) \\ &\quad + E(V^2)\end{aligned}$$ Po definicijah so to $D(X)$, $2K(X,Y)$ in $D(Y)$.« -/
theorem naloga2_dokaz {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X Y : Ω → ℝ) (hX : MemLp X 2 P)
    (hY : MemLp Y 2 P) (U V : Ω → ℝ) (hU : U = fun ω => X ω - ∫ x, X x ∂P) (hV : V = fun ω => Y ω - ∫ x, Y x ∂P) :
    (∀ ω, X ω + Y ω - ∫ x, (X x + Y x) ∂P = U ω + V ω) ∧ Var[fun ω => X ω + Y ω; P] = ∫ ω, (U ω + V ω) ^ 2 ∂P ∧
    ∫ ω, (U ω + V ω) ^ 2 ∂P = ∫ ω, U ω ^ 2 ∂P + 2 * ∫ ω, U ω * V ω ∂P + ∫ ω, V ω ^ 2 ∂P ∧
    ∫ ω, U ω ^ 2 ∂P = Var[X; P] ∧ 2 * ∫ ω, U ω * V ω ∂P = 2 * cov[X, Y; P] ∧ ∫ ω, V ω ^ 2 ∂P = Var[Y; P] := by
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := disperzija_vsote_dokaz P X Y hX hY 1 1 U V hU hV
  simp only [one_mul, mul_one, one_pow] at h1 h2 h3
  refine ⟨h1, ?_, ?_, h4, by rw [h5], h6⟩
  · rw [variance_eq_integral (X := fun ω => X ω + Y ω) (hX.add hY).aemeasurable]
    exact integral_congr_ae (ae_of_all _ fun ω => by simp only [h1 ω])
  · rw [← h3]; exact integral_congr_ae (ae_of_all _ fun ω => by simp only [h2 ω])
example := naloga2_dokaz (Measure.dirac ()) (fun _ => 3) (fun _ => 4) (memLp_const 3) (memLp_const 4) _ _ rfl rfl

/-- Naloga 2, korak 4.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#naloga2-nekoreliranost
besedilo: »Enakost $D(X+Y) = D(X) + D(Y)$ pomeni natanko $K(X,Y) = 0$, torej nekoreliranost.« -/
theorem naloga2_nekoreliranost {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X Y : Ω → ℝ)
    (hX : MemLp X 2 P) (hY : MemLp Y 2 P) : Var[fun ω => X ω + Y ω; P] = Var[X; P] + Var[Y; P] ↔ cov[X, Y; P] = 0 := by
  rw [povzetek_vsota P X Y hX hY]; constructor <;> intro h <;> linarith
example := naloga2_nekoreliranost (Measure.dirac ()) (fun _ => 3) (fun _ => 4) (memLp_const 3) (memLp_const 4)

/-- Naloga 2, protiprimer.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#naloga2-protiprimer
besedilo: »Protiprimer: $X \in \{-1, 0, 1\}$ z verjetnostmi $\frac{1}{3}$ in $Y = X^2$. Kovarianca je 0, vendar je $P(X = 0, Y = 0) = \frac{1}{3}$, produkt $P(X=0)P(Y=0)$ pa $\frac{1}{9}$.« -/
theorem naloga2_protiprimer {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ) (h : Por P X xTri tretjina) :
    cov[X, fun ω => X ω ^ 2; P] = 0 ∧ Var[fun ω => X ω + X ω ^ 2; P] = Var[X; P] + Var[fun ω => X ω ^ 2; P] ∧
    P.real {ω | X ω = 0 ∧ X ω ^ 2 = 0} = 1 / 3 ∧ P.real {ω | X ω = 0} * P.real {ω | X ω ^ 2 = 0} = 1 / 9 ∧
    ¬ IndepFun X (fun ω => X ω ^ 2) P := by
  have := h.mera
  obtain ⟨-, -, c, d, e, f, g⟩ := proti h
  exact ⟨c, (naloga2_nekoreliranost P _ _ (h.L2 fun x => x) (h.L2 fun x => x ^ 2)).mpr c, d, by rw [e, f]; norm_num, g⟩
example := naloga2_protiprimer _ _ zTri

/-! ## Naloga 3: napajalnik -/

/-- Naloga 3, korak 1: integracija po delih (robni člen je 0 in limita v neskončnosti).
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#naloga3-po-delih
besedilo: »$E(X) = \left[-x e^{-\lambda x}\right]_0^\infty + \int_0^\infty e^{-\lambda x}dx$. 2. Prvi člen je 0, ker eksponentna funkcija prevlada nad $x$. Ostane $E(X) = \frac{1}{\lambda}$.« -/
theorem naloga3_po_delih {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ) (l : ℝ) (hl : 0 < l)
    (h : Zvezna P X (fexp l)) : (∀ x, HasDerivAt (fun x => -Real.exp (-(l * x))) (l * Real.exp (-(l * x))) x) ∧
    Tendsto (fun x => -x * Real.exp (-(l * x))) atTop (𝓝 0) ∧
    ∫ ω, X ω ∂P = 0 - (-0 * Real.exp (-(l * 0))) + ∫ x in Ioi (0 : ℝ), Real.exp (-(l * x)) ∧
    ∫ x in Ioi (0 : ℝ), Real.exp (-(l * x)) = 1 / l ∧ ∫ ω, X ω ∂P = 1 / l := by
  refine ⟨fun x => ?_, ?_, ?_, exp_nic l hl, (exp_ED hl h).1⟩
  · exact (((hasDerivAt_id' x).const_mul l).fun_neg.exp).fun_neg.congr_deriv (by ring)
  · have := (exp_lim l hl 1).neg
    simpa using this
  · rw [(exp_ED hl h).1, exp_nic l hl]; ring
example := naloga3_po_delih _ _ 2 two_pos (zExp 2 two_pos)

/-- Naloga 3, korak 3.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#naloga3-e2
besedilo: »$$\begin{aligned}E(X^2) &= 2\int_0^\infty x e^{-\lambda x}dx \\ &= \frac{2}{\lambda} \cdot E(X) = \frac{2}{\lambda^2}\end{aligned}$$« -/
theorem naloga3_e2 {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ) (l : ℝ) (hl : 0 < l)
    (h : Zvezna P X (fexp l)) : ∫ ω, X ω ^ 2 ∂P = 2 * ∫ x in Ioi (0 : ℝ), x * Real.exp (-(l * x)) ∧
    2 * ∫ x in Ioi (0 : ℝ), x * Real.exp (-(l * x)) = 2 / l * ∫ ω, X ω ∂P ∧ 2 / l * ∫ ω, X ω ∂P = 2 / l ^ 2 := by
  have e := exp_ED hl h
  have a := exp_delno l hl 1
  simp only [pow_one, Nat.cast_one] at a
  have b : ∫ ω, X ω ^ 2 ∂P = 2 * ∫ x in Ioi (0 : ℝ), x * Real.exp (-(l * x)) := by
    rw [h.E (fun x => x ^ 2) (by fun_prop), (fexp_E l fun x => x ^ 2).2, show (2 : ℕ) = 1 + 1 from rfl, a]; ring
  have c : 2 / l * ∫ ω, X ω ∂P = 2 / l ^ 2 := by rw [e.1]; field_simp
  exact ⟨b, by rw [← b, c, e.2.1], c⟩
example := naloga3_e2 _ _ 2 two_pos (zExp 2 two_pos)

/-- Naloga 3, korak 4: standardni odklon je enak pričakovani vrednosti, pri 50 000 h torej 50 000 h.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#naloga3-disperzija
besedilo: »$D(X) = \frac{2}{\lambda^2} - \frac{1}{\lambda^2} = \frac{1}{\lambda^2}$. Standardni odklon je enak pričakovani vrednosti, torej 50 000 ur.« -/
theorem naloga3_disperzija {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ) (l : ℝ) (hl : 0 < l)
    (h : Zvezna P X (fexp l)) : Var[X; P] = 2 / l ^ 2 - 1 / l ^ 2 ∧ 2 / l ^ 2 - 1 / l ^ 2 = 1 / l ^ 2 ∧
    sd P X = ∫ ω, X ω ∂P ∧ (∫ ω, X ω ∂P = 50000 → sd P X = 50000) := by
  have e := exp_ED hl h
  have a : sd P X = ∫ ω, X ω ∂P := by
    rw [sd, e.2.2, e.1, show 1 / l ^ 2 = (1 / l) ^ 2 by ring, Real.sqrt_sq (by positivity)]
  exact ⟨by rw [e.2.2]; ring, by ring, a, fun b => a.trans b⟩
example := (naloga3_disperzija _ _ (1 / 50000) (by norm_num) (zExp _ (by norm_num))).2.2.2
  (by rw [(exp_ED (by norm_num) (zExp (1 / 50000) (by norm_num))).1]; norm_num)

/-- Naloga 3, korak 5: delež, ki preživi pričakovani čas.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#naloga3-prezivi
besedilo: »Preživi delež $P(X > \frac{1}{\lambda}) = e^{-1} \approx 0{,}368$. Pričakovani čas torej ni zajamčena življenjska doba: dočaka ga le dobra tretjina napajalnikov.« -/
theorem naloga3_prezivi {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ) (l : ℝ) (hl : 0 < l)
    (h : Zvezna P X (fexp l)) : P.real {ω | X ω > 1 / l} = Real.exp (-1) ∧ |Real.exp (-1) - 0.368| < 0.0005 ∧
    1 / 3 < Real.exp (-1) := by
  have := h.mera
  have hs : MeasurableSet {ω | X ω > 1 / l} := h.merljiva measurableSet_Ioi
  have e := h.E ((Ioi (1 / l)).indicator 1) (measurable_one.indicator measurableSet_Ioi)
  have e1 : (fun ω => (Ioi (1 / l)).indicator (1 : ℝ → ℝ) (X ω)) = {ω | X ω > 1 / l}.indicator 1 := by
    ext ω; simp only [Set.indicator, mem_Ioi, mem_ofPred_eq, Pi.one_apply, gt_iff_lt]
  have e2 : (fun x => (Ioi (1 / l)).indicator (1 : ℝ → ℝ) x * fexp l x) =
      (Ioi (1 / l)).indicator fun x => l * Real.exp (-(l * x)) := by
    ext x
    by_cases hx : x ∈ Ioi (1 / l)
    · have : 0 ≤ x := le_trans (by positivity) (le_of_lt hx)
      rw [Set.indicator_of_mem hx, Set.indicator_of_mem hx, fexp, ite_eq_left this]; simp
    · rw [Set.indicator_of_notMem hx, Set.indicator_of_notMem hx, zero_mul]
  have hd : ∀ x ∈ Ici (1 / l), HasDerivAt (fun x => -Real.exp (-(l * x))) (l * Real.exp (-(l * x))) x := fun x _ =>
    (((hasDerivAt_id' x).const_mul l).fun_neg.exp).fun_neg.congr_deriv (by ring)
  have hi : IntegrableOn (fun x => l * Real.exp (-(l * x))) (Ioi (1 / l)) := by
    have h1 := (exp_int l hl 0).const_mul l
    simp only [pow_zero, one_mul] at h1
    exact IntegrableOn.mono_set h1 (Ioi_subset_Ioi (by positivity))
  have hf := integral_Ioi_of_hasDerivAt_of_tendsto' hd hi (by simpa using (exp_lim l hl 0).neg)
  rw [e1, integral_indicator_one hs, e2, integral_indicator measurableSet_Ioi, hf] at e
  have b1 := Real.exp_one_gt_d9
  have b2 := Real.exp_one_lt_d9
  have b3 : 0 < Real.exp 1 := Real.exp_pos 1
  refine ⟨by rw [e]; field_simp; simp, ?_, ?_⟩
  · rw [Real.exp_neg, inv_eq_one_div, abs_lt]
    constructor
    · rw [lt_sub_iff_add_lt, lt_div_iff₀ b3]; linarith
    · rw [sub_lt_iff_lt_add, div_lt_iff₀ b3]; linarith
  · rw [Real.exp_neg, inv_eq_one_div]; exact one_div_lt_one_div_of_lt b3 (by linarith)
example := naloga3_prezivi _ _ 2 two_pos (zExp 2 two_pos)

/-! ## Drugače: korak za korakom s številkami -/

/-- Vrstice tabele odmikov u, v in produktov.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#koraki-tabela
besedilo: »| 1 | 2 | −2 | −4 | | 2 | −4 | 2 | −8 | | 3 | 0 | 1 | 0 | | 4 | −2 | 1 | −2 | | 5 | 4 | −2 | −8 |« -/
theorem koraki_tabela : (fun i => sonce i - 6) = ![2, -4, 0, -2, 4] ∧ (fun i => veter i - 5) = ![-2, 2, 1, 1, -2] ∧
    (fun i => (sonce i - 6) * (veter i - 5)) = ![-4, -8, 0, -2, -8] := by
  refine ⟨?_, ?_, ?_⟩ <;> ext i <;> fin_cases i <;> norm_num [sonce, veter]

/-- Koraka 1 in 2: disperziji.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#koraki-disperziji
besedilo: »Disperzija sonca: $\frac{4 + 16 + 0 + 4 + 16}{5} = 8$. 2. Disperzija vetra: $\frac{4 + 4 + 1 + 1 + 4}{5} = 2{,}8$.« -/
theorem koraki_disperziji : (∑ i, (sonce i - 6) ^ 2) / 5 = (4 + 16 + 0 + 4 + 16) / 5 ∧ ((4 + 16 + 0 + 4 + 16) / 5 : ℝ) = 8 ∧
    (∑ i, (veter i - 5) ^ 2) / 5 = (4 + 4 + 1 + 1 + 4) / 5 ∧ ((4 + 4 + 1 + 1 + 4) / 5 : ℝ) = 2.8 := by
  norm_num [sonce, veter, Fin.sum_univ_succ]

/-- Koraka 3 in 4: kovarianca in napoved.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#koraki-kovarianca
besedilo: »Kovarianca: $\frac{-4 - 8 + 0 - 2 - 8}{5} = -4{,}4$. 4. Napoved za vsoto: $8 + 2{,}8 + 2 \cdot (-4{,}4) = 2$.« -/
theorem koraki_kovarianca : (∑ i, (sonce i - 6) * (veter i - 5)) / 5 = (-4 - 8 + 0 - 2 - 8) / 5 ∧
    ((-4 - 8 + 0 - 2 - 8) / 5 : ℝ) = -4.4 ∧ (8 + 2.8 + 2 * (-4.4) : ℝ) = 2 := by
  norm_num [sonce, veter, Fin.sum_univ_succ]

/-- Korak 5: neposredni račun disperzije vsote.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#koraki-neposredno
besedilo: »Neposredno: vsote 11, 9, 12, 10, 13 imajo odmike $0$, $-2$, $1$, $-1$, $2$ in disperzijo $\frac{0 + 4 + 1 + 1 + 4}{5} = 2$.« -/
theorem koraki_neposredno : (fun i => sonce i + veter i - 11) = ![0, -2, 1, -1, 2] ∧
    (∑ i, (sonce i + veter i - 11) ^ 2) / 5 = (0 + 4 + 1 + 1 + 4) / 5 ∧ ((0 + 4 + 1 + 1 + 4) / 5 : ℝ) = 2 := by
  refine ⟨?_, by norm_num [sonce, veter, Fin.sum_univ_succ], by norm_num⟩
  ext i; fin_cases i <;> norm_num [sonce, veter]

/-- Korak 6: korelacijski koeficient elektrarn.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#koraki-korelacija
besedilo: »Korelacijski koeficient: $\frac{-4{,}4}{\sqrt{8 \cdot 2{,}8}} \approx -0{,}93$, torej močna nasprotna povezanost.« -/
theorem koraki_korelacija {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ × ℝ) (h : Por P X dnevi petina) :
    rho P (fun ω => (X ω).1) (fun ω => (X ω).2) = -4.4 / √(8 * 2.8) ∧ |-4.4 / √(8 * 2.8) - (-0.93)| < 0.005 := by
  obtain ⟨a, b, c, -⟩ := elektrarni P X h
  have k := koren (8 * 2.8) 4.732 4.733 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have p : 0 < √(8 * 2.8 : ℝ) := by linarith [k.1]
  refine ⟨by rw [rho, sd, sd, a, b, c, ← Real.sqrt_mul (by norm_num)], ?_⟩
  rw [abs_lt]
  constructor
  · rw [lt_sub_iff_add_lt, lt_div_iff₀ p]; linarith [k.1, k.2]
  · rw [sub_lt_iff_lt_add, div_lt_iff₀ p]; linarith [k.1, k.2]
example := koraki_korelacija _ _ zEl

/-! ## Drugače: uporaba in bolj natančno -/

/-- Moč šuma s pričakovano vrednostjo 0 je disperzija; pri neodvisnih virih se moči seštejejo.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#moc-suma
besedilo: »Neodvisnim virom šuma zato seštevamo moči, ne napetosti.« -/
theorem moc_suma {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X Y : Ω → ℝ) (hX : MemLp X 2 P)
    (hY : MemLp Y 2 P) (h : IndepFun X Y P) (eX : ∫ ω, X ω ∂P = 0) (eY : ∫ ω, Y ω ∂P = 0) :
    ∫ ω, X ω ^ 2 ∂P = Var[X; P] ∧ ∫ ω, (X ω + Y ω) ^ 2 ∂P = ∫ ω, X ω ^ 2 ∂P + ∫ ω, Y ω ^ 2 ∂P := by
  have a := D_rac hX
  have b := D_rac hY
  have c := D_rac (X := fun ω => X ω + Y ω) (hX.add hY)
  rw [integral_add (hX.integrable one_le_two) (hY.integrable one_le_two), eX, eY, h.variance_fun_add hX hY] at c
  rw [eX] at a
  rw [eY] at b
  constructor <;> linarith
example := moc_suma (mPi 2 ![1 / 2, 1 / 2]) _ _ ((zPm_D 2 1 one_pos 0).1) ((zPm_D 2 1 one_pos 1).1)
  ((zPm 2 1 one_pos).1.indepFun (by decide : (0 : Fin 2) ≠ 1)) ((zPm_D 2 1 one_pos 0).2.1) ((zPm_D 2 1 one_pos 1).2.1)

/-- Dokaz |ρ| ≤ 1: diskriminanta nenegativne kvadratne funkcije.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#korelacija-dokaz
besedilo: »Za vsako število $t$ je $D(X + tY) \ge 0$, torej $D(X) + 2t\,K(X,Y) + t^2D(Y) \ge 0$. Kvadratna funkcija spremenljivke $t$, ki ni nikjer negativna, nima pozitivne diskriminante: $4K(X,Y)^2 - 4D(X)D(Y) \le 0$. Od tod $|K(X,Y)| \le \sigma(X)\sigma(Y)$.« -/
theorem korelacija_dokaz {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X Y : Ω → ℝ) (hX : MemLp X 2 P)
    (hY : MemLp Y 2 P) (h : 0 < Var[Y; P]) :
    (∀ t : ℝ, 0 ≤ Var[fun ω => X ω + t * Y ω; P] ∧
      Var[fun ω => X ω + t * Y ω; P] = Var[X; P] + 2 * t * cov[X, Y; P] + t ^ 2 * Var[Y; P]) ∧
    4 * cov[X, Y; P] ^ 2 - 4 * Var[X; P] * Var[Y; P] ≤ 0 ∧ |cov[X, Y; P]| ≤ sd P X * sd P Y := by
  refine ⟨fun t => ⟨variance_nonneg _ _, ?_⟩, by linarith [K_meja hX hY h], ?_⟩
  · have := D_komb hX hY 1 t
    simp only [one_mul, one_pow, mul_one] at this
    rw [this]; ring
  · rw [sd, sd, ← Real.sqrt_mul (variance_nonneg _ _)]; exact Real.abs_le_sqrt (K_meja hX hY h)
example := korelacija_dokaz (mPi 2 ![1 / 2, 1 / 2]) _ _ ((zPm_D 2 1 one_pos 0).1) ((zPm_D 2 1 one_pos 1).1)
  (by rw [((zPm_D 2 1 one_pos 1).2.2)]; norm_num)

/-- Enakost pri |ρ| ≤ 1 nastopi natanko pri linearni zvezi.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#korelacija-enakost
besedilo: »Enakost nastopi natanko tedaj, ko je $X + tY$ za neki $t$ z verjetnostjo 1 konstanta, torej pri linearni zvezi.« -/
theorem korelacija_enakost {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X Y : Ω → ℝ) (hX : MemLp X 2 P)
    (hY : MemLp Y 2 P) (h : 0 < Var[Y; P]) :
    |cov[X, Y; P]| = sd P X * sd P Y ↔ ∃ t c : ℝ, ∀ᵐ ω ∂P, X ω + t * Y ω = c := by
  have hd := fun t => (korelacija_dokaz P X Y hX hY h).1 t
  have e : |cov[X, Y; P]| = sd P X * sd P Y ↔ cov[X, Y; P] ^ 2 = Var[X; P] * Var[Y; P] := by
    rw [sd, sd, ← Real.sqrt_mul (variance_nonneg _ _), ← Real.sqrt_sq_eq_abs,
      Real.sqrt_inj (sq_nonneg _) (mul_nonneg (variance_nonneg _ _) (variance_nonneg _ _))]
  rw [e]
  constructor
  · intro h1
    refine ⟨-cov[X, Y; P] / Var[Y; P], _, ae_eq_integral_of_variance_eq_zero (hX.add (hY.const_mul _)) ?_⟩
    have h2 := (hd (-cov[X, Y; P] / Var[Y; P])).2
    refine Eq.trans h2 ?_
    field_simp
    linarith
  · rintro ⟨t, c, hc⟩
    have h3 : Var[fun ω => X ω + t * Y ω; P] = 0 := by
      rw [variance_congr (Y := fun _ => c) hc, variance_eq_integral aemeasurable_const]; simp
    rw [(hd t).2] at h3
    have h4 := K_meja hX hY h
    have h5 : (t * Var[Y; P] + cov[X, Y; P]) ^ 2 = cov[X, Y; P] ^ 2 - Var[X; P] * Var[Y; P] := by
      linear_combination Var[Y; P] * h3
    have h6 := sq_nonneg (t * Var[Y; P] + cov[X, Y; P])
    linarith
example := korelacija_enakost (mPi 2 ![1 / 2, 1 / 2]) _ _ ((zPm_D 2 1 one_pos 0).1) ((zPm_D 2 1 one_pos 1).1)
  (by rw [((zPm_D 2 1 one_pos 1).2.2)]; norm_num)

/-- Disperzija vsote več členov.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#vec-clenov
besedilo: »$$D\Big(\sum_i X_i\Big) = \sum_i D(X_i) + 2\sum_{i<j} K(X_i, X_j)$$« -/
theorem vec_clenov {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (n : ℕ) (X : Fin n → Ω → ℝ)
    (hX : ∀ i, MemLp (X i) 2 P) : Var[fun ω => ∑ i, X i ω; P] =
    ∑ i, Var[X i; P] + 2 * ∑ i, ∑ j ∈ Finset.univ.filter (i < ·), cov[X i, X j; P] := D_vec hX
example := vec_clenov (mPi 3 ![1 / 2, 1 / 2]) 3 _ fun i => ((zPm_D 3 1 one_pos i).1)

/-- Za seštevanje disperzij zadošča paroma nekoreliranost.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#nekorelirane
besedilo: »Za seštevanje disperzij torej zadošča, da so spremenljivke paroma nekorelirane.« -/
theorem nekorelirane {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (n : ℕ) (X : Fin n → Ω → ℝ)
    (hX : ∀ i, MemLp (X i) 2 P) (h : ∀ i j, i ≠ j → cov[X i, X j; P] = 0) :
    Var[fun ω => ∑ i, X i ω; P] = ∑ i, Var[X i; P] := D_nekor hX h
example := nekorelirane (mPi 3 ![1 / 2, 1 / 2]) 3 _ (fun i => ((zPm_D 3 1 one_pos i).1)) fun i j h =>
  ((zPm 3 1 one_pos).1.indepFun h).covariance_eq_zero ((zPm_D 3 1 one_pos i).1) ((zPm_D 3 1 one_pos j).1)

/-- Pomožno: priča za Cauchyjevo porazdelitev.
pomozno -/
theorem zCau : Zvezna (volume.withDensity fun x => ENNReal.ofReal (fcau x)) (fun x => x) fcau := by
  have p := Real.pi_pos
  refine zZ _ (by unfold fcau; fun_prop) (fun x => by unfold fcau; positivity) ?_
  have : ∀ x : ℝ, fcau x = Real.pi⁻¹ * (1 + x ^ 2)⁻¹ := fun x => by rw [fcau, one_div, mul_inv]
  simp_rw [this]
  rw [integral_const_mul, integral_univ_inv_one_add_sq]; field_simp

/-- Cauchyjeva porazdelitev nima pričakovane vrednosti.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#cauchy
besedilo: »Cauchyjeva gostota $\frac{1}{\pi(1+x^2)}$ je simetrična okrog 0, a integral $\int |x| f(x)\,dx$ divergira. Zato $E(X)$ ne obstaja; simetrija sama ne zadošča.« -/
theorem cauchy {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ) (h : Zvezna P X fcau) :
    (∀ x, fcau (-x) = fcau x) ∧ ¬ Integrable (fun x => |x| * fcau x) ∧ ¬ Integrable X P := by
  have p := Real.pi_pos
  have h1 : ¬ Integrable fun x => |x| * fcau x := by
    intro hi
    refine not_integrableOn_Ioi_inv (a := 1) ?_
    have h2 : IntegrableOn (fun x => 2 * Real.pi * (|x| * fcau x)) (Ioi 1) := (hi.const_mul _).integrableOn
    refine Integrable.mono' h2 (by fun_prop) ?_
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
    have hx1 : (1 : ℝ) < x := hx
    have hx0 : 0 < x := by linarith
    rw [Real.norm_eq_abs, abs_of_pos (inv_pos.mpr hx0), abs_of_pos hx0, fcau]
    have : 2 * Real.pi * (x * (1 / (Real.pi * (1 + x ^ 2)))) = 2 * x / (1 + x ^ 2) := by field_simp
    rw [this, inv_eq_one_div, div_le_div_iff₀ hx0 (by positivity)]
    nlinarith
  refine ⟨fun x => by rw [fcau, fcau, neg_sq], h1, fun hi => h1 ?_⟩
  have e := e_zvezna P X fcau h
  exact e.2.2.mp (e.2.1.mp hi)
example := cauchy _ _ zCau

/-! ## Preveri se -/

/-- Vrednosti in verjetnosti incidentov s slike. -/
noncomputable def pInc : Fin 4 → ℝ := ![0.2, 0.3, 0.4, 0.1]

/-- Pomožno: priča za incidente.
pomozno -/
theorem zInc : Por (mD pInc) xIz xIz pInc := by
  refine zD _ _ ?_ ?_ (by norm_num [pInc, Fin.sum_univ_succ])
  · intro i j; fin_cases i <;> fin_cases j <;> norm_num [xIz]
  · intro i; fin_cases i <;> norm_num [pInc]

/-- Kviz 1: E(X) = 1,4; vrednost 2,8 je E(X²).
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#kviz-incidenti
besedilo: »$E(X) = 0{,}3 \cdot 1 + 0{,}4 \cdot 2 + 0{,}1 \cdot 3 = 1{,}4$.« -/
theorem kviz_incidenti {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ) (h : Por P X xIz pInc) :
    ∫ ω, X ω ∂P = 0.3 * 1 + 0.4 * 2 + 0.1 * 3 ∧ (0.3 * 1 + 0.4 * 2 + 0.1 * 3 : ℝ) = 1.4 ∧ ∫ ω, X ω ^ 2 ∂P = 2.8 := by
  refine ⟨(h.E fun x => x).trans ?_, by norm_num, (h.E fun x => x ^ 2).trans ?_⟩ <;> norm_num [xIz, pInc, Fin.sum_univ_succ]
example := kviz_incidenti _ _ zInc

/-- Kviz 2: odklon vsote 100 dni.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#kviz-podatki
besedilo: »Disperzija vsote je $100 \cdot 12^2 = 14400$, njen koren je 120 GB.« -/
theorem kviz_podatki {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : Fin 100 → Ω → ℝ)
    (hX : ∀ i, MemLp (X i) 2 P) (hi : iIndepFun X P) (h : ∀ i, sd P (X i) = 12) :
    Var[fun ω => ∑ i, X i ω; P] = 100 * 12 ^ 2 ∧ (100 * 12 ^ 2 : ℝ) = 14400 ∧ sd P (fun ω => ∑ i, X i ω) = 120 := by
  have e : Var[fun ω => ∑ i, X i ω; P] = 100 * 12 ^ 2 := by
    rw [D_nekor hX fun i j hij => (hi.indepFun hij).covariance_eq_zero (hX i) (hX j),
      Finset.sum_congr rfl fun i _ => (by rw [← (disperzija P (X i) (hX i)).2.2, h i] : Var[X i; P] = 12 ^ 2)]
    simp
  exact ⟨e, by norm_num, by rw [sd, e, show (100 * 12 ^ 2 : ℝ) = 120 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]⟩
example := kviz_podatki (mPi 100 ![1 / 2, 1 / 2]) _ (fun i => ((zPm_D 100 12 (by norm_num) i).1)) ((zPm 100 12 (by norm_num)).1)
  fun i => by rw [sd, ((zPm_D 100 12 (by norm_num) i).2.2), Real.sqrt_sq (by norm_num)]

/-- Kviz 3, povratna informacija: povprečni odmik je vedno 0.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#kviz-odmiki
besedilo: »Odmiki od pričakovane vrednosti imajo vedno povprečje 0.« -/
theorem kviz_odmiki {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : Ω → ℝ) (hX : Integrable X P) :
    ∫ ω, (X ω - ∫ x, X x ∂P) ∂P = 0 := by rw [integral_sub hX (integrable_const _)]; simp
example := kviz_odmiki (Measure.dirac ()) (fun _ => 3) (integrable_const 3)

/-- Kviz 4: kovarianca iz disperzije vsote.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#kviz-kovarianca
besedilo: »$7 = 4 + 9 + 2K(X,Y)$, torej $K(X,Y) = -3$.« -/
theorem kviz_kovarianca {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X Y : Ω → ℝ) (hX : MemLp X 2 P)
    (hY : MemLp Y 2 P) (dX : Var[X; P] = 4) (dY : Var[Y; P] = 9) (dS : Var[fun ω => X ω + Y ω; P] = 7) :
    7 = 4 + 9 + 2 * cov[X, Y; P] ∧ cov[X, Y; P] = -3 := by
  have h := povzetek_vsota P X Y hX hY
  rw [dX, dY, dS] at h
  exact ⟨h, by linarith⟩
example := by
  have a := (zPm_D 2 1 one_pos 0)
  have b := (zPm_D 2 1 one_pos 1)
  have c := ((zPm 2 1 one_pos).1.indepFun (by decide : (0 : Fin 2) ≠ 1)).covariance_eq_zero a.1 b.1
  have m := (a.1.const_mul (-(3 / 2))).add (b.1.const_mul (√(27 / 4)))
  have s : √(27 / 4 : ℝ) ^ 2 = 27 / 4 := Real.sq_sqrt (by norm_num)
  have e : (fun ω : Fin 2 → Fin 2 => 2 * (![-1, 1] : Fin 2 → ℝ) (ω 0) + (-(3 / 2) * (![-1, 1] : Fin 2 → ℝ) (ω 0) +
      √(27 / 4) * (![-1, 1] : Fin 2 → ℝ) (ω 1))) =
      fun ω => 1 / 2 * (![-1, 1] : Fin 2 → ℝ) (ω 0) + √(27 / 4) * (![-1, 1] : Fin 2 → ℝ) (ω 1) := by ext ω; ring
  exact kviz_kovarianca (mPi 2 ![1 / 2, 1 / 2]) (fun ω => 2 * (![-1, 1] : Fin 2 → ℝ) (ω 0))
    (fun ω => -(3 / 2) * (![-1, 1] : Fin 2 → ℝ) (ω 0) + √(27 / 4) * (![-1, 1] : Fin 2 → ℝ) (ω 1)) (a.1.const_mul 2) m
    (by rw [variance_const_mul, a.2.2]; norm_num) (by rw [D_komb a.1 b.1, a.2.2, b.2.2, c, s]; norm_num)
    (by rw [e, D_komb a.1 b.1, a.2.2, b.2.2, c, s]; norm_num)

/-- Kviz 5: vrstni red disperzij.
trditev: UNI-ULFKKT-STATVAR/pricakovana-vrednost-in-disperzija#kviz-vrstni-red
besedilo: »Disperzije so 2, 4, 8 in 16 mg².« -/
theorem kviz_vrstni_red {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X Y : Ω → ℝ) (hX : MemLp X 2 P)
    (hY : MemLp Y 2 P) (h : IndepFun X Y P) (dX : Var[X; P] = 4) (dY : Var[Y; P] = 4) :
    Var[fun ω => 1 / 2 * (X ω + Y ω); P] = 2 ∧ Var[X; P] = 4 ∧ Var[fun ω => X ω + Y ω; P] = 8 ∧ Var[fun ω => 2 * X ω; P] = 16 := by
  rw [variance_const_mul, variance_const_mul, h.variance_fun_add hX hY, dX, dY]; norm_num
example := kviz_vrstni_red (mPi 2 ![1 / 2, 1 / 2]) _ _ ((zPm_D 2 2 two_pos 0).1) ((zPm_D 2 2 two_pos 1).1)
  ((zPm 2 2 two_pos).1.indepFun (by decide : (0 : Fin 2) ≠ 1)) (by rw [((zPm_D 2 2 two_pos 0).2.2)]; norm_num)
  (by rw [((zPm_D 2 2 two_pos 1).2.2)]; norm_num)

end Evklid.Lekcije.UNI_ULFKKT_STATVAR.PricakovanaVrednostInDisperzija
