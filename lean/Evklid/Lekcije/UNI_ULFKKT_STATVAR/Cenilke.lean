/-
vir: content/lessons/UNI-ULFKKT-STATVAR/cenilke.md
sha256: 6bd62237758535f4535aaf3ad25dfa952133640da24ae27cabd899a2f6b2f2b6
Model: P je verjetnostna mera, E(T) = ∫ T dP, D(T) = `Var[T; P]`. Enostavni slučajni vzorec je struktura `Vzorec P X μ v`
(neodvisne X_i s končnim drugim momentom, E(X_i) = μ, D(X_i) = v; v je σ²). `pov` je povprečje, `SK` vsota kvadratov odmikov
od povprečja; σ̂² = SK/n, s² = SK/(n − 1). Tombola: `izvl N k` so vse k-elementne podmnožice {1, …, N} (enako verjetne),
`naj` je največja številka, `EM N k` njena pričakovana vrednost; zaporedna izvlečenja brez vračanja so vložitve `Fin k ↪ Fin N`.
`Pbin n p k` je P(X = k) za število uspehov v n neodvisnih poskusih. Verjetja so produkti verjetnosti oziroma gostot.
Formula verjetja L(θ) = ∏ f(x_i; θ) je dokazana za diskretni primer (P(X₁ = x₁, …) = ∏ f(x_i)); pri zveznih je definicija.
Enote so izpuščene. Približki imajo mejo polovice zadnjega mesta (ali manjšo), razen kjer izrek pove drugače.
Ni v Leanu: zgodovina, zgodba, razlage z besedami, navodila; formuli D(N̂) in D(Ñ) za tombolo, E(1/S) = λ/(n − 1) in
D(s²) = 2σ⁴/(n − 1) lekcija navaja kot znane (izreki jih imajo za podatek); da pri normalnem vzorcu s ni konstanta; MLE za p
pri k = 0 in k = n.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFKKT_STATVAR.Cenilke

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

/-- Pomožno: približek za e^(−y) z delnimi vsotami.
pomozno -/
theorem exp_pribl (m : ℕ) (y lo hi : ℝ) (hy : 0 ≤ y) (h1 : lo < ∑ k ∈ Finset.range (2 * m), (-y) ^ k / (k ! : ℝ))
    (h2 : ∑ k ∈ Finset.range (2 * m + 1), (-y) ^ k / (k ! : ℝ) < hi) : lo < Real.exp (-y) ∧ Real.exp (-y) < hi :=
  ⟨h1.trans_le (exp_meje m y hy).1, (exp_meje m y hy).2.trans_lt h2⟩

/-- Pristranskost cenilke T za parameter θ. -/
noncomputable def prist {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (T : Ω → ℝ) (θ : ℝ) : ℝ := ∫ ω, T ω ∂P - θ

/-- Srednja kvadratna napaka. -/
noncomputable def MSE {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (T : Ω → ℝ) (θ : ℝ) : ℝ := ∫ ω, (T ω - θ) ^ 2 ∂P

/-- Pomožno: MSE = D + b².
pomozno -/
theorem mse {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {T : Ω → ℝ} (hT : MemLp T 2 P) (θ : ℝ) :
    2 * prist P T θ * ∫ ω, (T ω - ∫ x, T x ∂P) ∂P = 0 ∧ MSE P T θ = Var[T; P] + prist P T θ ^ 2 := by
  have hi := hT.integrable one_le_two
  have h0 : ∫ ω, (T ω - ∫ x, T x ∂P) ∂P = 0 := by rw [integral_sub hi (integrable_const _)]; simp
  refine ⟨by rw [h0, mul_zero], ?_⟩
  have e : ∀ ω, (T ω - θ) ^ 2 = (T ω - ∫ x, T x ∂P) ^ 2 + 2 * prist P T θ * (T ω - ∫ x, T x ∂P) + prist P T θ ^ 2 := by
    intro ω; rw [prist]; ring
  have i1 : Integrable (fun ω => (T ω - ∫ x, T x ∂P) ^ 2) P := (hT.sub (memLp_const _)).integrable_sq
  have i2 : Integrable (fun ω => 2 * prist P T θ * (T ω - ∫ x, T x ∂P)) P := (hi.sub (integrable_const _)).const_mul _
  rw [MSE]; simp_rw [e]
  rw [integral_add (i1.fun_add i2) (integrable_const _), integral_add i1 i2, integral_const_mul, h0, E_odmik hT rfl]
  simp

/-- Vsi izidi žrebanja k listkov izmed N. -/
def izvl (N k : ℕ) : Finset (Finset ℕ) := Finset.powersetCard k (Finset.Icc 1 N)

/-- Največja izvlečena številka. -/
def naj (s : Finset ℕ) : ℕ := s.sup id

/-- Pričakovana vrednost največje številke. -/
def EM (N k : ℕ) : ℚ := (∑ s ∈ izvl N k, (naj s : ℚ)) / (izvl N k).card

/-- Pomožno: vseh izidov je C(N, k).
pomozno -/
theorem izvl_card (N k : ℕ) : (izvl N k).card = N.choose k := by simp [izvl]

/-- Pomožno: največja številka je kvečjemu N.
pomozno -/
theorem naj_le (N k : ℕ) (s : Finset ℕ) (hs : s ∈ izvl N k) : naj s ≤ N :=
  Finset.sup_le fun _ hx => (Finset.mem_Icc.mp ((Finset.mem_powersetCard.mp hs).1 hx)).2

/-- Pomožno: izidi z N + 1 listki.
pomozno -/
theorem vsota_korak (N k : ℕ) (f : Finset ℕ → ℤ) : ∑ s ∈ izvl (N + 1) (k + 1), f s =
    ∑ s ∈ izvl N (k + 1), f s + ∑ s ∈ izvl N k, f (insert (N + 1) s) := by
  have hN : N + 1 ∉ Finset.Icc 1 N := by simp
  have e : Finset.Icc 1 (N + 1) = insert (N + 1) (Finset.Icc 1 N) := by
    ext x; rw [Finset.mem_insert, Finset.mem_Icc, Finset.mem_Icc]; omega
  have hn : ∀ s ∈ izvl N k, N + 1 ∉ s := fun s hs h => hN ((Finset.mem_powersetCard.mp hs).1 h)
  rw [izvl, e, Finset.powersetCard_succ_insert hN, Finset.sum_union, Finset.sum_image]
  · rfl
  · intro s hs t ht h
    rw [← Finset.erase_insert (hn s hs), ← Finset.erase_insert (hn t ht), h]
  · rw [Finset.disjoint_left]
    intro s hs h
    obtain ⟨t, -, rfl⟩ := Finset.mem_image.mp h
    exact hN ((Finset.mem_powersetCard.mp hs).1 (Finset.mem_insert_self _ _))

/-- Pomožno: vsota največjih številk po vseh izidih.
pomozno -/
theorem vsota_naj (N k : ℕ) : ((k : ℤ) + 1) * ∑ s ∈ izvl N k, (naj s : ℤ) = k * (N + 1) * N.choose k := by
  induction N generalizing k with
  | zero =>
    cases k with
    | zero => simp [izvl, naj]
    | succ k => rw [show izvl 0 (k + 1) = ∅ from Finset.powersetCard_eq_empty.mpr (by simp)]; simp
  | succ N ih =>
    cases k with
    | zero => simp [izvl, naj]
    | succ k =>
      have h1 : ∑ s ∈ izvl N k, (naj (insert (N + 1) s) : ℤ) = N.choose k * (N + 1) := by
        rw [Finset.sum_congr rfl (g := fun _ => (N : ℤ) + 1), Finset.sum_const, izvl_card, nsmul_eq_mul]
        intro s hs
        have := naj_le N k s hs
        have e : naj (insert (N + 1) s) = N + 1 := by
          rw [naj, Finset.sup_insert, id]; exact sup_eq_left.mpr (this.trans N.le_succ)
        rw [e]; push_cast; rfl
      have h2 := ih (k + 1)
      have h3 : (N.choose (k + 1) : ℤ) * (k + 1) = N.choose k * (N - k) := by
        rcases le_or_gt k N with h | h
        · have := Nat.choose_succ_right_eq N k
          rw [← Nat.cast_sub h]; exact_mod_cast this
        · rw [Nat.choose_eq_zero_of_lt h, Nat.choose_eq_zero_of_lt (by omega)]; simp
      rw [vsota_korak, h1, Nat.choose_succ_succ]
      push_cast at h2 ⊢
      linear_combination h2 - h3

/-- Pomožno: E(M) = k(N + 1)/(k + 1).
pomozno -/
theorem EM_eq (N k : ℕ) (hk : k ≤ N) : EM N k = k * (N + 1) / (k + 1) := by
  have h1 : (N.choose k : ℚ) ≠ 0 := by exact_mod_cast (Nat.choose_pos hk).ne'
  have h2 : (k : ℚ) + 1 ≠ 0 := by positivity
  have h3 : ((k : ℚ) + 1) * ∑ s ∈ izvl N k, (naj s : ℚ) = k * (N + 1) * N.choose k := by exact_mod_cast vsota_naj N k
  rw [EM, izvl_card, div_eq_div_iff h1 h2]; linarith

/-- Pomožno: število izidov z M ≤ j.
pomozno -/
theorem st_naj (N k j : ℕ) (hj : j ≤ N) : ((izvl N k).filter fun s => naj s ≤ j).card = j.choose k := by
  rw [← izvl_card j k]
  congr 1
  ext s
  rw [Finset.mem_filter, izvl, izvl, Finset.mem_powersetCard, Finset.mem_powersetCard, naj]
  constructor
  · rintro ⟨⟨h1, h2⟩, h3⟩
    exact ⟨fun x hx => Finset.mem_Icc.mpr ⟨(Finset.mem_Icc.mp (h1 hx)).1, (Finset.le_sup (f := id) hx).trans h3⟩, h2⟩
  · rintro ⟨h1, h2⟩
    exact ⟨⟨h1.trans (Finset.Icc_subset_Icc_right hj), h2⟩, Finset.sup_le fun x hx => (Finset.mem_Icc.mp (h1 hx)).2⟩

/-- Številka i-tega izvlečenega listka (zaporedno brez vračanja). -/
def listek {N k : ℕ} (i : Fin k) (e : Fin k ↪ Fin N) : ℚ := (e i : ℕ) + 1

/-- Pričakovana vrednost pri enako verjetnih zaporedjih izvlečenj. -/
noncomputable def Ez {N k : ℕ} (T : (Fin k ↪ Fin N) → ℚ) : ℚ := (∑ e, T e) / Fintype.card (Fin k ↪ Fin N)

/-- Pomožno: vsak listek je na i-tem mestu enako pogost.
pomozno -/
theorem enako_pogost {N k : ℕ} (i : Fin k) (v : Fin N) :
    N * (Finset.univ.filter fun e : Fin k ↪ Fin N => e i = v).card = Fintype.card (Fin k ↪ Fin N) := by
  have h : ∀ w : Fin N, (Finset.univ.filter fun e : Fin k ↪ Fin N => e i = w).card =
      (Finset.univ.filter fun e : Fin k ↪ Fin N => e i = v).card := by
    intro w
    refine Finset.card_bij' (fun e _ => e.trans (Equiv.swap w v).toEmbedding) (fun e _ => e.trans (Equiv.swap w v).toEmbedding)
      ?_ ?_ ?_ ?_
    · intro e he; simp only [Finset.mem_filter, Finset.mem_univ, true_and] at he ⊢; simp [he]
    · intro e he; simp only [Finset.mem_filter, Finset.mem_univ, true_and] at he ⊢; simp [he]
    · intro e _; ext x; simp
    · intro e _; ext x; simp
  have h2 := Finset.card_eq_sum_card_fiberwise (f := fun e : Fin k ↪ Fin N => e i) (s := Finset.univ) (t := Finset.univ)
    fun _ _ => Finset.mem_coe.mpr (Finset.mem_univ _)
  rw [Finset.card_univ, Finset.sum_congr rfl fun w _ => h w, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
    smul_eq_mul] at h2
  exact h2.symm

/-- Pomožno: E(X_i) = (N + 1)/2.
pomozno -/
theorem E_listek {N k : ℕ} (hk : k ≤ N) (i : Fin k) : Ez (listek (N := N) i) = (N + 1) / 2 := by
  have hc : (Fintype.card (Fin k ↪ Fin N) : ℚ) ≠ 0 := by
    have : Nonempty (Fin k ↪ Fin N) := ⟨Fin.castLEEmb hk⟩
    exact_mod_cast Fintype.card_ne_zero
  have hN : (N : ℚ) ≠ 0 := by have := i.pos; exact_mod_cast (by omega : N ≠ 0)
  have h1 : (N : ℚ) * ∑ e : Fin k ↪ Fin N, listek i e = Fintype.card (Fin k ↪ Fin N) * ∑ v : Fin N, ((v : ℕ) + 1 : ℚ) := by
    rw [← Finset.sum_fiberwise_of_maps_to (t := Finset.univ) (g := fun e : Fin k ↪ Fin N => e i)
      (fun _ _ => Finset.mem_univ _), Finset.mul_sum, Finset.mul_sum]
    refine Finset.sum_congr rfl fun v _ => ?_
    rw [Finset.sum_congr rfl (g := fun _ => ((v : ℕ) + 1 : ℚ)), Finset.sum_const, nsmul_eq_mul, ← mul_assoc]
    · congr 1; exact_mod_cast enako_pogost i v
    · intro e he; rw [listek, (Finset.mem_filter.mp he).2]
  have h2 : ∑ v : Fin N, ((v : ℕ) + 1 : ℚ) = N * (N + 1) / 2 := by
    rw [Fin.sum_univ_eq_sum_range (fun x => (x : ℚ) + 1) N]
    clear h1 hN hc hk
    induction N with
    | zero => simp
    | succ N ih => rw [Finset.sum_range_succ, ih]; push_cast; ring
  rw [h2] at h1
  rw [Ez, div_eq_div_iff hc two_ne_zero]
  have h3 : (N : ℚ) * ((∑ e : Fin k ↪ Fin N, listek i e) * 2) = N * ((N + 1) * Fintype.card (Fin k ↪ Fin N)) := by linarith
  exact mul_left_cancel₀ hN h3

/-- Pomožno: verjetje za delež je največje pri k/n.
pomozno -/
theorem max_delez (n k : ℕ) (hk : 0 < k) (hkn : k < n) (p : ℝ) (h0 : 0 ≤ p) (h1 : p ≤ 1) :
    p ^ k * (1 - p) ^ (n - k) ≤ (k / n : ℝ) ^ k * (1 - k / n) ^ (n - k) := by
  have hn : (0 : ℝ) < n := by exact_mod_cast hk.trans hkn
  have hk' : (0 : ℝ) < k := by exact_mod_cast hk
  have hkn' : (k : ℝ) < n := by exact_mod_cast hkn
  have q0 : (0 : ℝ) < k / n := by positivity
  have q1 : (0 : ℝ) < 1 - k / n := by rw [sub_pos, div_lt_one hn]; exact hkn'
  rcases h0.eq_or_lt with rfl | h0
  · rw [zero_pow hk.ne', zero_mul]; positivity
  rcases h1.eq_or_lt with rfl | h1
  · rw [sub_self, zero_pow (by omega), mul_zero]; positivity
  have h1' : 0 < 1 - p := by linarith
  rw [← Real.log_le_log_iff (by positivity) (by positivity), Real.log_mul (by positivity) (by positivity),
    Real.log_mul (by positivity) (by positivity), Real.log_pow, Real.log_pow, Real.log_pow, Real.log_pow,
    Nat.cast_sub hkn.le]
  have a1 := Real.log_le_sub_one_of_pos (div_pos h0 q0)
  have a2 := Real.log_le_sub_one_of_pos (div_pos h1' q1)
  rw [Real.log_div h0.ne' q0.ne'] at a1
  rw [Real.log_div h1'.ne' q1.ne'] at a2
  have b1 := mul_le_mul_of_nonneg_left a1 hk'.le
  have b2 := mul_le_mul_of_nonneg_left a2 (sub_pos.mpr hkn').le
  have c1 : (k : ℝ) * (p / (k / n) - 1) = n * p - k := by field_simp
  have c2 : ((n : ℝ) - k) * ((1 - p) / (1 - k / n) - 1) = n * (1 - p) - (n - k) := by
    have : (n : ℝ) - k ≠ 0 := (sub_pos.mpr hkn').ne'
    rw [one_sub_div hn.ne']; field_simp
  rw [c1] at b1
  rw [c2] at b2
  linarith

/-- Vektorji za zglede izpolnljivosti. -/
def w13 : Fin 2 → ℝ := ![1, 3]
/-- Vektor za zglede izpolnljivosti. -/
def w12r : Fin 2 → ℝ := ![1, 2]
/-- Vektor za zglede izpolnljivosti. -/
def w12 : Fin 2 → ℕ := ![1, 2]

/-! ## Razlaga -/

/-- Največja številka je vedno ≤ N; enaka je N le, če izvlečemo zadnji listek; ocena v povprečju podceni N.
trditev: UNI-ULFKKT-STATVAR/cenilke#podceni
besedilo: »Večja od $N$ ne more biti nikoli, enaka $N$ pa le, če slučajno izvlečemo prav zadnji listek. Največja številka je torej vedno $\le N$ in pogosto manjša. Ocena zato v povprečju **podceni** $N$; greši sistematično v eno smer.« -/
theorem podceni (N k : ℕ) (hk : 0 < k) (hkN : k < N) : (∀ s ∈ izvl N k, naj s ≤ N ∧ (naj s = N ↔ N ∈ s)) ∧
    (∃ s ∈ izvl N k, naj s < N) ∧ EM N k < N := by
  refine ⟨fun s hs => ⟨naj_le N k s hs, fun h => ?_, fun h => le_antisymm (naj_le N k s hs) (Finset.le_sup (f := id) h)⟩, ?_, ?_⟩
  · have hne : s.Nonempty := Finset.card_pos.mp (by rw [(Finset.mem_powersetCard.mp hs).2]; exact hk)
    obtain ⟨x, hx, h2⟩ := Finset.exists_mem_eq_sup s hne id
    have : N = x := h.symm.trans h2
    rwa [this]
  · refine ⟨Finset.Icc 1 k, Finset.mem_powersetCard.mpr ⟨Finset.Icc_subset_Icc_right hkN.le, by simp⟩, ?_⟩
    exact lt_of_le_of_lt (Finset.sup_le fun x hx => (Finset.mem_Icc.mp hx).2) hkN
  · have h1 : (k : ℚ) < N := by exact_mod_cast hkN
    rw [EM_eq N k hkN.le, div_lt_iff₀ (by positivity)]; linarith
example := podceni 75 4 (by norm_num) (by norm_num)

/-- Pri tomboli je vsaka X_i enakomerno porazdeljena, čeprav izvlečenja niso neodvisna.
trditev: UNI-ULFKKT-STATVAR/cenilke#simetrija-tombole
besedilo: »vsaka $X_i$ enakomerno porazdeljena na $\{1, \dots, N\}$« -/
theorem simetrija_tombole (N k : ℕ) (hk : k ≤ N) (i : Fin k) (v : Fin N) :
    ((Finset.univ.filter fun e : Fin k ↪ Fin N => listek i e = (v : ℕ) + 1).card : ℚ) / Fintype.card (Fin k ↪ Fin N) = 1 / N := by
  have hc : (Fintype.card (Fin k ↪ Fin N) : ℚ) ≠ 0 := by
    have : Nonempty (Fin k ↪ Fin N) := ⟨Fin.castLEEmb hk⟩
    exact_mod_cast Fintype.card_ne_zero
  have hN : (N : ℚ) ≠ 0 := by have := i.pos; exact_mod_cast (by omega : N ≠ 0)
  have e : (Finset.univ.filter fun e : Fin k ↪ Fin N => listek i e = (v : ℕ) + 1) =
      Finset.univ.filter fun e : Fin k ↪ Fin N => e i = v := by
    refine Finset.filter_congr fun e _ => ?_
    rw [listek, add_left_inj, Nat.cast_inj, Fin.ext_iff]
  have h : (N : ℚ) * (Finset.univ.filter fun e : Fin k ↪ Fin N => e i = v).card = Fintype.card (Fin k ↪ Fin N) := by
    exact_mod_cast enako_pogost i v
  rw [e, div_eq_div_iff hc hN]; linarith
example := simetrija_tombole 75 4 (by norm_num) 0 ⟨60, by norm_num⟩

/-- Pristranskost.
trditev: UNI-ULFKKT-STATVAR/cenilke#pristranskost
besedilo: »$$b(\hat{\theta}) = E(\hat{\theta}) - \theta$$« -/
theorem pristranskost {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (T : Ω → ℝ) (θ : ℝ) :
    prist P T θ = ∫ ω, T ω ∂P - θ := by rw [prist]
example := pristranskost (mP 5) (fun ω => ω 0) 0

/-- Nepristranska cenilka: E(T) = θ za vsak θ (družina mer P θ) je isto kot pristranskost 0.
trditev: UNI-ULFKKT-STATVAR/cenilke#nepristranska
besedilo: »Cenilka je **nepristranska**, če je $E(\hat{\theta}) = \theta$ za vsako možno vrednost $\theta$.« -/
theorem nepristranska {Ω : Type*} [MeasurableSpace Ω] (P : ℝ → Measure Ω) (T : Ω → ℝ) :
    (∀ θ, ∫ ω, T ω ∂P θ = θ) ↔ ∀ θ, prist (P θ) T θ = 0 := by simp only [prist, sub_eq_zero]
example := nepristranska (fun _ => mP 5) (fun ω => ω 0)

/-- Izrek o vzorčnem povprečju.
trditev: UNI-ULFKKT-STATVAR/cenilke#povprecje
besedilo: »**Izrek (vzorčno povprečje).** Naj bodo $X_1, \dots, X_n$ neodvisne z $E(X_i) = \mu$ in $D(X_i) = \sigma^2$. Potem za vzorčno povprečje $\bar X = \frac{1}{n}\sum X_i$ velja $E(\bar X) = \mu$ in $D(\bar X) = \frac{\sigma^2}{n}$.« -/
theorem povprecje {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (n : ℕ) (hn : 0 < n)
    (X : Fin n → Ω → ℝ) (μ σ : ℝ) (h : Vzorec P X μ (σ ^ 2)) : ∫ ω, pov (fun i => X i ω) ∂P = μ ∧
    Var[fun ω => pov (fun i => X i ω); P] = σ ^ 2 / n :=
  ⟨E_pov P hn X μ (fun i => (h.kvadrat i).integrable one_le_two) h.pricakovana, h.D_pov hn⟩
example := povprecje (mP 5) 5 (by norm_num) _ 0 1 (by rw [one_pow]; exact vP 5)

/-- Dokaz izreka o vzorčnem povprečju.
trditev: UNI-ULFKKT-STATVAR/cenilke#povprecje-dokaz
besedilo: »*Dokaz.* Pričakovana vrednost je linearna: $E(\bar X) = \frac{1}{n}\sum E(X_i) = \frac{1}{n} \cdot n\mu = \mu$. Disperzija neodvisnih spremenljivk je aditivna in $D(aY) = a^2 D(Y)$, zato $D(\bar X) = \frac{1}{n^2} \cdot n\sigma^2 = \frac{\sigma^2}{n}$. $\square$« -/
theorem povprecje_dokaz {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (n : ℕ) (hn : 0 < n)
    (X : Fin n → Ω → ℝ) (μ σ : ℝ) (h : Vzorec P X μ (σ ^ 2)) :
    (∫ ω, pov (fun i => X i ω) ∂P = 1 / n * ∑ i, ∫ ω, X i ω ∂P ∧ 1 / n * ∑ i, ∫ ω, X i ω ∂P = 1 / n * (n * μ) ∧
      1 / n * (n * μ) = μ) ∧ Var[∑ i, X i; P] = ∑ i, Var[X i; P] ∧
    (∀ (a : ℝ) (Y : Ω → ℝ), Var[fun ω => a * Y ω; P] = a ^ 2 * Var[Y; P]) ∧
    Var[fun ω => pov (fun i => X i ω); P] = 1 / n ^ 2 * (n * σ ^ 2) ∧ 1 / n ^ 2 * (n * σ ^ 2) = σ ^ 2 / n := by
  have h0 : (n : ℝ) ≠ 0 := by positivity
  have h1 : 1 / (n : ℝ) * (n * μ) = μ := by field_simp
  have h2 : 1 / (n : ℝ) ^ 2 * (n * σ ^ 2) = σ ^ 2 / n := by field_simp
  have h3 : 1 / (n : ℝ) * ∑ i, ∫ ω, X i ω ∂P = 1 / n * (n * μ) := by
    rw [Finset.sum_congr rfl fun i _ => h.pricakovana i]; simp
  refine ⟨⟨?_, h3, h1⟩, IndepFun.variance_sum (fun i _ => h.kvadrat i) fun i _ j _ hij => h.neodvisne.indepFun hij,
    fun a Y => variance_const_mul a Y P, by rw [h2, h.D_pov hn], h2⟩
  rw [h3, h1]; exact (povprecje P n hn X μ σ h).1
example := povprecje_dokaz (mP 5) 5 (by norm_num) _ 0 1 (by rw [one_pow]; exact vP 5)

/-- Za E(X̄) = μ neodvisnosti ne potrebujemo.
trditev: UNI-ULFKKT-STATVAR/cenilke#linearnost
besedilo: »Za $E(\bar X) = \mu$ zadošča linearnost« -/
theorem linearnost {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (n : ℕ) (hn : 0 < n) (X : Fin n → Ω → ℝ) (μ : ℝ)
    (hi : ∀ i, Integrable (X i) P) (hE : ∀ i, ∫ ω, X i ω ∂P = μ) : ∫ ω, pov (fun i => X i ω) ∂P = μ := E_pov P hn X μ hi hE
example := linearnost (mP 5) 5 (by norm_num) _ 0 (fun i => ((vP 5).kvadrat i).integrable one_le_two) (vP 5).pricakovana

/-- Pričakovana vrednost največje številke.
trditev: UNI-ULFKKT-STATVAR/cenilke#tombola-em
besedilo: »$$E(M) = \frac{k(N+1)}{k+1} < N.$$« -/
theorem tombola_EM (N k : ℕ) (hkN : k < N) : EM N k = k * (N + 1) / (k + 1) ∧ (k * (N + 1) / (k + 1) : ℚ) < N := by
  have h1 : (k : ℚ) < N := by exact_mod_cast hkN
  exact ⟨EM_eq N k hkN.le, by rw [div_lt_iff₀ (by positivity)]; linarith⟩
example := tombola_EM 75 4 (by norm_num)

/-- Popravljena cenilka je nepristranska.
trditev: UNI-ULFKKT-STATVAR/cenilke#popravljena
besedilo: »Popravljena cenilka $\hat N = M \cdot \dfrac{k+1}{k} - 1$ je nepristranska: ko vstavimo $E(M)$, dobimo $(N+1) - 1 = N$.« -/
theorem popravljena (N k : ℕ) (hk : 0 < k) (hkN : k ≤ N) :
    (∑ s ∈ izvl N k, ((naj s : ℚ) * ((k + 1) / k) - 1)) / (izvl N k).card = EM N k * ((k + 1) / k) - 1 ∧
    EM N k * ((k + 1) / k) - 1 = (N + 1) - 1 ∧ ((N : ℚ) + 1) - 1 = N := by
  have h0 : (k : ℚ) ≠ 0 := by positivity
  have h1 : ((izvl N k).card : ℚ) ≠ 0 := by rw [izvl_card]; exact_mod_cast (Nat.choose_pos hkN).ne'
  refine ⟨?_, by rw [EM_eq N k hkN]; field_simp, by ring⟩
  rw [Finset.sum_sub_distrib, ← Finset.sum_mul, Finset.sum_const, nsmul_eq_mul, mul_one, sub_div, div_self h1, EM]; ring
example := popravljena 75 4 (by norm_num) (by norm_num)

/-- Verjetnost izida »8 od 10«.
trditev: UNI-ULFKKT-STATVAR/cenilke#osem-od-deset
besedilo: »Verjetnost tega izida pri deležu zadetkov $p$ je $\binom{10}{8}p^8(1-p)^2$« -/
theorem osem_od_deset (p : ℝ) : Pbin 10 p 8 = Nat.choose 10 8 * p ^ 8 * (1 - p) ^ 2 := bin 10 8 p

/-- Tabela: p = 0,5.
trditev: UNI-ULFKKT-STATVAR/cenilke#tabela-05
besedilo: »| $0{,}5$ | $0{,}044$ |« -/
theorem tabela_05 : |Pbin 10 0.5 8 - 0.044| < 0.0005 := by
  rw [bin, show Nat.choose 10 8 = 45 by decide, abs_lt]; norm_num

/-- Tabela: p = 0,6.
trditev: UNI-ULFKKT-STATVAR/cenilke#tabela-06
besedilo: »| $0{,}6$ | $0{,}121$ |« -/
theorem tabela_06 : |Pbin 10 0.6 8 - 0.121| < 0.0005 := by
  rw [bin, show Nat.choose 10 8 = 45 by decide, abs_lt]; norm_num

/-- Tabela: p = 0,7.
trditev: UNI-ULFKKT-STATVAR/cenilke#tabela-07
besedilo: »| $0{,}7$ | $0{,}233$ |« -/
theorem tabela_07 : |Pbin 10 0.7 8 - 0.233| < 0.0005 := by
  rw [bin, show Nat.choose 10 8 = 45 by decide, abs_lt]; norm_num

/-- Tabela: p = 0,8.
trditev: UNI-ULFKKT-STATVAR/cenilke#tabela-08
besedilo: »| $0{,}8$ | $0{,}302$ |« -/
theorem tabela_08 : |Pbin 10 0.8 8 - 0.302| < 0.0005 := by
  rw [bin, show Nat.choose 10 8 = 45 by decide, abs_lt]; norm_num

/-- Tabela: p = 0,9.
trditev: UNI-ULFKKT-STATVAR/cenilke#tabela-09
besedilo: »| $0{,}9$ | $0{,}194$ |« -/
theorem tabela_09 : |Pbin 10 0.9 8 - 0.194| < 0.0005 := by
  rw [bin, show Nat.choose 10 8 = 45 by decide, abs_lt]; norm_num

/-- Verjetje je največje pri p = 0,8 (med vsemi p, ne le v tabeli).
trditev: UNI-ULFKKT-STATVAR/cenilke#najvecja
besedilo: »Največja je pri $p = 0{,}8$« -/
theorem najvecja (p : ℝ) (h0 : 0 ≤ p) (h1 : p ≤ 1) : Pbin 10 p 8 ≤ Pbin 10 0.8 8 := by
  have h := max_delez 10 8 (by norm_num) (by norm_num) p h0 h1
  rw [bin, bin, mul_assoc, mul_assoc]
  refine mul_le_mul_of_nonneg_left (h.trans (le_of_eq ?_)) (by positivity)
  norm_num
example := najvecja 0.5 (by norm_num) (by norm_num)

/-- Funkcija verjetja neodvisnih podatkov je produkt; dokazano za diskretni primer (f je verjetnostna funkcija).
trditev: UNI-ULFKKT-STATVAR/cenilke#verjetje
besedilo: »**Funkcija verjetja.** Za neodvisne podatke $x_1, \dots, x_n$ z gostoto ali verjetnostno funkcijo $f(x;\theta)$ je  $$L(\theta) = \prod_{i=1}^{n} f(x_i;\theta).$$« -/
theorem verjetje {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (n : ℕ) (X : Fin n → Ω → ℝ) (h : iIndepFun X P)
    (f : ℝ → ℝ) (hf : ∀ i x, P.real {ω | X i ω = x} = f x) (x : Fin n → ℝ) :
    P.real {ω | ∀ i, X i ω = x i} = ∏ i, f (x i) := by
  have h1 := h.measure_inter_preimage_eq_mul Finset.univ (sets := fun i => {x i}) fun i _ => measurableSet_singleton _
  have e : {ω | ∀ i, X i ω = x i} = ⋂ i ∈ (Finset.univ : Finset (Fin n)), X i ⁻¹' {x i} := by ext ω; simp
  rw [e, Measure.real, h1, ENNReal.toReal_prod]
  exact Finset.prod_congr rfl fun i _ => hf i (x i)
example := verjetje (mP 2) 2 _ ((vP 2).neodvisne) (fun _ => 0) (mP_tocka 2) w13

/-- Funkcija verjetja, sama formula: verjetnost neodvisnih podatkov; dokazano za diskretni primer (f je verjetnostna funkcija).
trditev: UNI-ULFKKT-STATVAR/cenilke#verjetje-formula
besedilo: »$$L(\theta) = \prod_{i=1}^{n} f(x_i;\theta).$$« -/
theorem verjetje_formula {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (n : ℕ) (X : Fin n → Ω → ℝ) (h : iIndepFun X P)
    (f : ℝ → ℝ) (hf : ∀ i x, P.real {ω | X i ω = x} = f x) (x : Fin n → ℝ) :
    P.real {ω | ∀ i, X i ω = x i} = ∏ i, f (x i) := verjetje P n X h f hf x
example := verjetje_formula (mP 2) 2 _ ((vP 2).neodvisne) (fun _ => 0) (mP_tocka 2) w13

/-- Logaritem je naraščajoč in produkt spremeni v vsoto.
trditev: UNI-ULFKKT-STATVAR/cenilke#logaritem
besedilo: »Ker je logaritem naraščajoč, je laže maksimizirati $\ell(\theta) = \ln L(\theta)$: produkt postane vsota« -/
theorem logaritem {Θ : Type*} (n : ℕ) (f : Fin n → Θ → ℝ) (hf : ∀ i θ, 0 < f i θ) (t : Θ) :
    (∀ θ, Real.log (∏ i, f i θ) = ∑ i, Real.log (f i θ)) ∧
    ((∀ θ, ∏ i, f i θ ≤ ∏ i, f i t) ↔ ∀ θ, Real.log (∏ i, f i θ) ≤ Real.log (∏ i, f i t)) := by
  have hp : ∀ θ, 0 < ∏ i, f i θ := fun θ => Finset.prod_pos fun i _ => hf i θ
  exact ⟨fun θ => Real.log_prod fun i _ => (hf i θ).ne', forall_congr' fun θ => (Real.log_le_log_iff (hp θ) (hp t)).symm⟩
example := logaritem 2 (fun _ θ => Real.exp θ) (fun _ θ => Real.exp_pos θ) 0

/-- Invariantnost MLE: verjetje v parametru η = g(θ) je L(g⁻¹(η)).
trditev: UNI-ULFKKT-STATVAR/cenilke#invariantnost
besedilo: »**Invariantnost.** Če je $\hat\theta$ MLE za $\theta$ in je $g$ bijektivna, je $g(\hat\theta)$ MLE za $g(\theta)$: verjetje, zapisano s parametrom $g(\theta)$, zavzame iste vrednosti, zato je največje pri $g(\hat\theta)$.« -/
theorem invariantnost {Θ H : Type*} (g : Θ ≃ H) (L : Θ → ℝ) (t : Θ) (h : ∀ θ, L θ ≤ L t) :
    Set.range (fun η => L (g.symm η)) = Set.range L ∧ ∀ η, L (g.symm η) ≤ L (g.symm (g t)) :=
  ⟨g.symm.surjective.range_comp L, fun η => by rw [Equiv.symm_apply_apply]; exact h _⟩
example := invariantnost (Equiv.refl ℝ) (fun x => -x ^ 2) 0 (fun x => by nlinarith [sq_nonneg x])

/-- Logaritem verjetja normalnega vzorca (v = σ²). -/
noncomputable def ellN {n : ℕ} (x : Fin n → ℝ) (μ v : ℝ) : ℝ :=
  -(n / 2) * Real.log (2 * Real.pi * v) - 1 / (2 * v) * ∑ i, (x i - μ) ^ 2

/-- MLE pri normalni porazdelitvi: logaritem verjetja, odvoda in njuni ničli.
trditev: UNI-ULFKKT-STATVAR/cenilke#normalna-mle
besedilo: »$\ell(\mu, \sigma^2) = -\frac{n}{2}\ln(2\pi\sigma^2) - \frac{1}{2\sigma^2}\sum (x_i - \mu)^2$. Enačba $\frac{\partial \ell}{\partial \mu} = \frac{1}{\sigma^2}\sum (x_i - \mu) = 0$ da $\hat\mu = \bar x$. Enačba $\frac{\partial \ell}{\partial \sigma^2} = -\frac{n}{2\sigma^2} + \frac{1}{2\sigma^4}\sum (x_i - \mu)^2 = 0$ pri $\mu = \bar x$ da $\sigma^2 = \frac{1}{n}\sum (x_i - \bar x)^2$.« -/
theorem normalna_mle (n : ℕ) (hn : 0 < n) (x : Fin n → ℝ) (μ v : ℝ) (hv : 0 < v) :
    Real.log (∏ i, 1 / √(2 * Real.pi * v) * Real.exp (-(x i - μ) ^ 2 / (2 * v))) = ellN x μ v ∧
    HasDerivAt (fun m => ellN x m v) (1 / v * ∑ i, (x i - μ)) μ ∧ (1 / v * ∑ i, (x i - μ) = 0 ↔ μ = pov x) ∧
    HasDerivAt (fun w => ellN x μ w) (-(n / (2 * v)) + 1 / (2 * v ^ 2) * ∑ i, (x i - μ) ^ 2) v ∧
    (-(n / (2 * v)) + 1 / (2 * v ^ 2) * ∑ i, (x i - pov x) ^ 2 = 0 ↔ v = 1 / n * ∑ i, (x i - pov x) ^ 2) := by
  have h0 : (n : ℝ) ≠ 0 := by positivity
  have hs : ∑ i, (x i - μ) = n * (pov x - μ) := by rw [Finset.sum_sub_distrib, vsota_pov hn x]; simp; ring
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · have h1 : ∀ i, Real.log (1 / √(2 * Real.pi * v) * Real.exp (-(x i - μ) ^ 2 / (2 * v))) =
        -(1 / 2) * Real.log (2 * Real.pi * v) - 1 / (2 * v) * (x i - μ) ^ 2 := by
      intro i
      rw [Real.log_mul (by positivity) (Real.exp_ne_zero _), Real.log_exp, one_div, Real.log_inv,
        Real.log_sqrt (by positivity)]
      ring
    rw [Real.log_prod fun i _ => by positivity, Finset.sum_congr rfl fun i _ => h1 i, Finset.sum_sub_distrib,
      Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, ← Finset.mul_sum, ellN]
    ring
  · have h1 : HasDerivAt (fun m => ∑ i, (x i - m) ^ 2) (∑ i, -(2 * (x i - μ))) μ := by
      refine HasDerivAt.fun_sum fun i _ => ?_
      exact (((hasDerivAt_id' μ).const_sub (x i)).fun_pow 2).congr_deriv (by simp)
    have h2 := (h1.const_mul (1 / (2 * v))).const_sub (-(n / 2 : ℝ) * Real.log (2 * Real.pi * v))
    have e : (fun m => ellN x m v) = fun m => -(n / 2 : ℝ) * Real.log (2 * Real.pi * v) - 1 / (2 * v) * ∑ i, (x i - m) ^ 2 := by
      ext m; rw [ellN]
    rw [e]
    refine h2.congr_deriv ?_
    rw [Finset.sum_neg_distrib, ← Finset.mul_sum]
    generalize ∑ i, (x i - μ) = S
    field_simp
  · rw [hs]; constructor
    · intro h; have : pov x - μ = 0 := by simpa [hv.ne', h0] using h
      linarith
    · rintro rfl; simp
  · have h1 : HasDerivAt (fun w : ℝ => Real.log (2 * Real.pi * w)) (1 / v) v := by
      refine (((hasDerivAt_id' v).const_mul (2 * Real.pi)).log (by positivity)).congr_deriv ?_
      field_simp
    have h2 : HasDerivAt (fun w : ℝ => 1 / (2 * w)) (-(1 / (2 * v ^ 2))) v := by
      have := ((hasDerivAt_id' v).const_mul 2).fun_inv (by positivity)
      simp only [← one_div] at this
      refine this.congr_deriv ?_
      field_simp
    have e : (fun w => ellN x μ w) = fun w => -(n / 2 : ℝ) * Real.log (2 * Real.pi * w) - 1 / (2 * w) * ∑ i, (x i - μ) ^ 2 := by
      ext m; rw [ellN]
    rw [e]
    generalize ∑ i, (x i - μ) ^ 2 = S
    refine ((h1.const_mul (-(n / 2 : ℝ))).fun_sub (h2.mul_const S)).congr_deriv ?_
    field_simp; ring
  · rw [← SK]; field_simp; constructor <;> intro h <;> linarith
example := normalna_mle 2 (by norm_num) w13 2 1 one_pos

/-- Pomožno: normalno verjetje je največje pri (x̄, σ̂²).
pomozno -/
theorem normalna_max (n : ℕ) (hn : 0 < n) (x : Fin n → ℝ) (hs : 0 < SK x) (μ v : ℝ) (hv : 0 < v) :
    ellN x μ v ≤ ellN x (pov x) (SK x / n) := by
  have h0 : (0 : ℝ) < n := by exact_mod_cast hn
  have hw : 0 < SK x / n := by positivity
  have r := razcep hn x μ
  have h1 := Real.log_le_sub_one_of_pos (div_pos hw hv)
  rw [Real.log_div hw.ne' hv.ne'] at h1
  have h2 : 1 / (2 * (SK x / n)) * SK x = n / 2 := by field_simp
  rw [ellN, ellN, ← SK, h2, Real.log_mul (by positivity) hv.ne', Real.log_mul (by positivity) hw.ne']
  have h3 : SK x ≤ ∑ i, (x i - μ) ^ 2 := by rw [r]; nlinarith [sq_nonneg (pov x - μ)]
  have h4 : 1 / (2 * v) * SK x ≤ 1 / (2 * v) * ∑ i, (x i - μ) ^ 2 := mul_le_mul_of_nonneg_left h3 (by positivity)
  have h5 : 1 / (2 * v) * SK x = n / 2 * (SK x / n / v) := by field_simp
  have h6 := mul_le_mul_of_nonneg_left h1 (by positivity : (0 : ℝ) ≤ n / 2)
  linarith

/-- MLE za σ² je σ̂²: pri (x̄, σ̂²) je verjetje res največje.
trditev: UNI-ULFKKT-STATVAR/cenilke#sigma-mle
besedilo: »$$\hat{\sigma}^2 = \frac1n \sum_{i=1}^{n} (X_i - \bar X)^2.$$« -/
theorem sigma_mle (n : ℕ) (hn : 0 < n) (x : Fin n → ℝ) (hs : 0 < SK x) :
    SK x / n = 1 / n * ∑ i, (x i - pov x) ^ 2 ∧ ∀ μ v, 0 < v → ellN x μ v ≤ ellN x (pov x) (1 / n * ∑ i, (x i - pov x) ^ 2) := by
  have e : SK x / n = 1 / n * ∑ i, (x i - pov x) ^ 2 := by rw [SK]; ring
  exact ⟨e, fun μ v hv => e ▸ normalna_max n hn x hs μ v hv⟩
example := (sigma_mle 2 (by norm_num) w13 (by norm_num [SK, pov, w13, Fin.sum_univ_succ])).2 0 1 one_pos

/-- X̄ je nepristranska, σ̂² pa ne.
trditev: UNI-ULFKKT-STATVAR/cenilke#sigma-pristranska
besedilo: »$\bar X$ je nepristranska, $\hat{\sigma}^2$ pa ne: $E(\hat{\sigma}^2) = \dfrac{n-1}{n}\sigma^2$.« -/
theorem sigma_pristranska {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (n : ℕ) (hn : 0 < n)
    (X : Fin n → Ω → ℝ) (μ σ : ℝ) (hσ : 0 < σ) (h : Vzorec P X μ (σ ^ 2)) : ∫ ω, pov (fun i => X i ω) ∂P = μ ∧
    ∫ ω, SK (fun i => X i ω) / n ∂P = (n - 1) / n * σ ^ 2 ∧ ∫ ω, SK (fun i => X i ω) / n ∂P ≠ σ ^ 2 := by
  have h0 : (0 : ℝ) < n := by exact_mod_cast hn
  have h1 : ∫ ω, SK (fun i => X i ω) / n ∂P = (n - 1) / n * σ ^ 2 := by rw [integral_div, (h.E_SK hn).2.2]; ring
  refine ⟨(povprecje P n hn X μ σ h).1, h1, ?_⟩
  rw [h1]
  have : (n - 1) / n * σ ^ 2 = σ ^ 2 - σ ^ 2 / n := by field_simp
  have h2 : 0 < σ ^ 2 / n := by positivity
  linarith
example := sigma_pristranska (mP 5) 5 (by norm_num) _ 0 1 one_pos (by rw [one_pow]; exact vP 5)

/-- Vzorčna disperzija je nepristranska.
trditev: UNI-ULFKKT-STATVAR/cenilke#s2
besedilo: »Nepristranska je **vzorčna disperzija** z delitvijo z $n-1$:  $$s^2 = \frac{1}{n-1}\sum_{i=1}^{n}(X_i - \bar X)^2.$$« -/
theorem s2 {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (n : ℕ) (hn : 2 ≤ n)
    (X : Fin n → Ω → ℝ) (μ σ : ℝ) (h : Vzorec P X μ (σ ^ 2)) :
    ∫ ω, 1 / ((n : ℝ) - 1) * ∑ i, (X i ω - pov fun i => X i ω) ^ 2 ∂P = σ ^ 2 := by
  have h0 : (0 : ℝ) < n - 1 := by have : (2 : ℝ) ≤ n := by exact_mod_cast hn
                                  linarith
  have := (h.E_SK (by omega)).2.2
  simp only [SK] at this
  rw [integral_const_mul, this]; field_simp
example := s2 (mP 5) 5 (by norm_num) _ 0 1 (by rw [one_pow]; exact vP 5)

/-- Vzorčna disperzija, sama formula: nepristranska je.
trditev: UNI-ULFKKT-STATVAR/cenilke#s2-formula
besedilo: »$$s^2 = \frac{1}{n-1}\sum_{i=1}^{n}(X_i - \bar X)^2.$$« -/
theorem s2_formula {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (n : ℕ) (hn : 2 ≤ n)
    (X : Fin n → Ω → ℝ) (μ σ : ℝ) (h : Vzorec P X μ (σ ^ 2)) : (∀ ω, SK (fun i => X i ω) / ((n : ℝ) - 1) =
      1 / ((n : ℝ) - 1) * ∑ i, (X i ω - pov fun i => X i ω) ^ 2) ∧
    ∫ ω, 1 / ((n : ℝ) - 1) * ∑ i, (X i ω - pov fun i => X i ω) ^ 2 ∂P = σ ^ 2 :=
  ⟨fun ω => by rw [SK]; ring, s2 P n hn X μ σ h⟩
example := s2_formula (mP 5) 5 (by norm_num) _ 0 1 (by rw [one_pow]; exact vP 5)

/-- Izrek o E(s²) in E(σ̂²).
trditev: UNI-ULFKKT-STATVAR/cenilke#izrek-s2
besedilo: »**Izrek.** Naj bodo $X_1, \dots, X_n$ ($n \ge 2$) neodvisne z $E(X_i) = \mu$ in $D(X_i) = \sigma^2$. Potem je $E(s^2) = \sigma^2$ in $E(\hat\sigma^2) = \frac{n-1}{n}\sigma^2$. Normalnost ni potrebna.« -/
theorem izrek_s2 {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (n : ℕ) (hn : 2 ≤ n)
    (X : Fin n → Ω → ℝ) (μ σ : ℝ) (h : Vzorec P X μ (σ ^ 2)) : ∫ ω, SK (fun i => X i ω) / (n - 1) ∂P = σ ^ 2 ∧
    ∫ ω, SK (fun i => X i ω) / n ∂P = (n - 1) / n * σ ^ 2 := by
  have h0 : (0 : ℝ) < n - 1 := by have : (2 : ℝ) ≤ n := by exact_mod_cast hn
                                  linarith
  have h1 := (h.E_SK (by omega)).2.2
  constructor
  · rw [integral_div, h1]; field_simp
  · rw [integral_div, h1]; ring
example := izrek_s2 (mP 5) 5 (by norm_num) _ 0 1 (by rw [one_pow]; exact vP 5)

/-- Dokaz izreka o s².
trditev: UNI-ULFKKT-STATVAR/cenilke#izrek-s2-dokaz
besedilo: »*Dokaz.* Velja identiteta $\sum (X_i - \bar X)^2 = \sum (X_i - \mu)^2 - n(\bar X - \mu)^2$ (izpeljava v »Bolj natančno«). Prvi člen ima pričakovano vrednost $n\sigma^2$, drugi $n\,D(\bar X) = \sigma^2$. Skupaj je $E\big[\sum (X_i - \bar X)^2\big] = (n-1)\sigma^2$; deljeno z $n - 1$ da $\sigma^2$, deljeno z $n$ pa $\frac{n-1}{n}\sigma^2$. $\square$« -/
theorem izrek_s2_dokaz {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (n : ℕ) (hn : 2 ≤ n)
    (X : Fin n → Ω → ℝ) (μ σ : ℝ) (h : Vzorec P X μ (σ ^ 2)) :
    (∀ ω, SK (fun i => X i ω) = ∑ i, (X i ω - μ) ^ 2 - n * (pov (fun i => X i ω) - μ) ^ 2) ∧
    ∫ ω, ∑ i, (X i ω - μ) ^ 2 ∂P = n * σ ^ 2 ∧
    ∫ ω, n * (pov (fun i => X i ω) - μ) ^ 2 ∂P = n * Var[fun ω => pov (fun i => X i ω); P] ∧
    n * Var[fun ω => pov (fun i => X i ω); P] = σ ^ 2 ∧ ∫ ω, SK (fun i => X i ω) ∂P = (n - 1) * σ ^ 2 ∧
    (n - 1) * σ ^ 2 / (n - 1) = σ ^ 2 ∧ (n - 1) * σ ^ 2 / n = (n - 1) / n * σ ^ 2 := by
  have h0 : (0 : ℝ) < n - 1 := by have : (2 : ℝ) ≤ n := by exact_mod_cast hn
                                  linarith
  have h2 : (n : ℝ) ≠ 0 := by linarith
  obtain ⟨a, b, c⟩ := h.E_SK (by omega)
  have d : n * Var[fun ω => pov (fun i => X i ω); P] = σ ^ 2 := by rw [h.D_pov (by omega)]; field_simp
  exact ⟨fun ω => razcep (by omega) _ μ, a, by rw [b, d], d, c, by field_simp, by ring⟩
example := izrek_s2_dokaz (mP 5) 5 (by norm_num) _ 0 1 (by rw [one_pow]; exact vP 5)

/-- Vsota kvadratov odmikov je najmanjša pri c = x̄.
trditev: UNI-ULFKKT-STATVAR/cenilke#najmanjsa
besedilo: »Vsota $\sum (x_i - c)^2$ je najmanjša prav pri $c = \bar x$.« -/
theorem najmanjsa (n : ℕ) (hn : 0 < n) (x : Fin n → ℝ) (c : ℝ) : SK x ≤ ∑ i, (x i - c) ^ 2 ∧
    (∑ i, (x i - c) ^ 2 = SK x ↔ c = pov x) := by
  have h0 : (0 : ℝ) < n := by exact_mod_cast hn
  have r := razcep hn x c
  refine ⟨by rw [r]; nlinarith [sq_nonneg (pov x - c)], fun h => ?_, fun h => by rw [r, h]; ring⟩
  have h1 : (n : ℝ) * (pov x - c) ^ 2 = 0 := by linarith
  have h2 : pov x - c = 0 := by simpa [h0.ne'] using h1
  linarith
example := najmanjsa 2 (by norm_num) w13 0

/-- Pristranskost σ̂² je −σ²/n in gre proti 0.
trditev: UNI-ULFKKT-STATVAR/cenilke#asimptoticno
besedilo: »Pristranskost $\hat{\sigma}^2$ je $-\sigma^2/n$ in gre proti $0$, ko $n$ raste« -/
theorem asimptoticno {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (σ : ℝ) :
    (∀ (n : ℕ) (X : Fin n → Ω → ℝ) (μ : ℝ), 0 < n → Vzorec P X μ (σ ^ 2) →
      prist P (fun ω => SK (fun i => X i ω) / n) (σ ^ 2) = -σ ^ 2 / n) ∧
    Tendsto (fun n : ℕ => -σ ^ 2 / (n : ℝ)) atTop (𝓝 0) := by
  refine ⟨fun n X μ hn h => ?_, tendsto_const_div_atTop_nhds_zero_nat _⟩
  have h0 : (n : ℝ) ≠ 0 := by positivity
  rw [prist, integral_div, (h.E_SK hn).2.2]; field_simp; ring
example := (asimptoticno (mP 5) 1).1 5 _ 0 (by norm_num) (by rw [one_pow]; exact vP 5)

/-- Srednja kvadratna napaka je disperzija plus kvadrat pristranskosti.
trditev: UNI-ULFKKT-STATVAR/cenilke#mse-razcep
besedilo: »$\mathrm{MSE}(\hat\theta) = E\big[(\hat\theta - \theta)^2\big]$ in velja $\mathrm{MSE}(\hat\theta) = D(\hat\theta) + b(\hat\theta)^2$. *Dokaz:* $\hat\theta - \theta = \big(\hat\theta - E(\hat\theta)\big) + b$; po kvadriranju in pričakovani vrednosti je mešani člen $2b\,E\big(\hat\theta - E(\hat\theta)\big) = 0$. Pri nepristranski cenilki je MSE kar disperzija.« -/
theorem mse_razcep {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (T : Ω → ℝ) (θ : ℝ)
    (hT : MemLp T 2 P) : MSE P T θ = ∫ ω, (T ω - θ) ^ 2 ∂P ∧ MSE P T θ = Var[T; P] + prist P T θ ^ 2 ∧
    (∀ ω, T ω - θ = (T ω - ∫ x, T x ∂P) + prist P T θ) ∧ 2 * prist P T θ * ∫ ω, (T ω - ∫ x, T x ∂P) ∂P = 0 ∧
    (prist P T θ = 0 → MSE P T θ = Var[T; P]) := by
  obtain ⟨h1, h2⟩ := mse hT θ
  exact ⟨by rw [MSE], h2, fun ω => by rw [prist]; ring, h1, fun h => by rw [h2, h]; ring⟩
example := (mse_razcep (mP 5) (fun ω => ω 0) 0 ((vP 5).kvadrat 0)).2.2.2.2 (by rw [prist, (vP 5).pricakovana 0, sub_zero])

/-- Doslednost sledi iz MSE → 0; vzorčno povprečje je dosledno.
trditev: UNI-ULFKKT-STATVAR/cenilke#dosledna
besedilo: »Zadošča, da gre $\mathrm{MSE}(\hat\theta_n)$ proti $0$, saj po neenakosti Markova, uporabljeni na $(\hat\theta_n - \theta)^2$, velja $P(|\hat\theta_n - \theta| \ge \varepsilon) \le \frac{\mathrm{MSE}(\hat\theta_n)}{\varepsilon^2}$. Zato je $\bar X$ dosledna cenilka za $\mu$: $\mathrm{MSE} = \frac{\sigma^2}{n} \to 0$.« -/
theorem dosledna {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (θ : ℝ) :
    (∀ (T : Ω → ℝ) (ε : ℝ), MemLp T 2 P → 0 < ε → P.real {ω | ε ≤ |T ω - θ|} ≤ MSE P T θ / ε ^ 2) ∧
    (∀ (T : ℕ → Ω → ℝ) (ε : ℝ), (∀ n, MemLp (T n) 2 P) → 0 < ε → Tendsto (fun n => MSE P (T n) θ) atTop (𝓝 0) →
      Tendsto (fun n => P.real {ω | ε ≤ |T n ω - θ|}) atTop (𝓝 0)) ∧
    (∀ (n : ℕ) (X : Fin n → Ω → ℝ) (σ : ℝ), 0 < n → Vzorec P X θ (σ ^ 2) →
      MSE P (fun ω => pov fun i => X i ω) θ = σ ^ 2 / n) ∧ ∀ σ : ℝ, Tendsto (fun n : ℕ => σ ^ 2 / (n : ℝ)) atTop (𝓝 0) := by
  have h1 : ∀ (T : Ω → ℝ) (ε : ℝ), MemLp T 2 P → 0 < ε → P.real {ω | ε ≤ |T ω - θ|} ≤ MSE P T θ / ε ^ 2 := by
    intro T ε hT hε
    have h2 := mul_meas_ge_le_integral_of_nonneg (μ := P) (f := fun ω => (T ω - θ) ^ 2)
      (Filter.Eventually.of_forall fun ω => sq_nonneg _) ((hT.sub (memLp_const θ)).integrable_sq) (ε ^ 2)
    have e : {ω | ε ≤ |T ω - θ|} = {ω | ε ^ 2 ≤ (T ω - θ) ^ 2} := by
      ext ω; simp only [Set.mem_ofPred_eq]
      rw [← sq_abs (T ω - θ)]; exact (pow_le_pow_iff_left₀ hε.le (abs_nonneg _) two_ne_zero).symm
    rw [e, le_div_iff₀ (by positivity), mul_comm]; exact h2
  refine ⟨h1, fun T ε hT hε h => ?_, fun n X σ hn h => ?_, fun σ => tendsto_const_div_atTop_nhds_zero_nat _⟩
  · have h3 := h.div_const (ε ^ 2)
    rw [zero_div] at h3
    exact squeeze_zero (fun _ => measureReal_nonneg) (fun n => h1 (T n) ε (hT n) hε) h3
  · rw [(mse (pov_L2 h.kvadrat) θ).2, h.D_pov hn, prist, (povprecje P n hn X θ σ h).1]; ring
example := (dosledna (mP 5) 0).1 (fun ω => ω 0) 1 ((vP 5).kvadrat 0) one_pos
example := (dosledna (mP 5) 0).2.1 (fun _ _ => 0) 1 (fun _ => memLp_const 0) one_pos (by simp [MSE])
example := (dosledna (mP 5) 0).2.2.1 5 _ 1 (by norm_num) (by rw [one_pow]; exact vP 5)

/-- Mera neskončnega zaporedja neodvisnih standardnih normalnih spremenljivk, za zglede izpolnljivosti. -/
noncomputable def mI : Measure (ℕ → ℝ) := Measure.infinitePi fun _ => gaussianReal 0 1
instance : IsProbabilityMeasure mI := by unfold mI; infer_instance

/-- Pomožno: priča za neskončni vzorec.
pomozno -/
theorem vI (n : ℕ) : Vzorec mI (fun (i : Fin n) (ω : ℕ → ℝ) => ω i) 0 (1 ^ 2) := by
  have hp : ∀ i : ℕ, MeasurePreserving (fun ω : ℕ → ℝ => ω i) mI (gaussianReal 0 1) :=
    fun i => measurePreserving_eval_infinitePi (fun _ => gaussianReal 0 1) i
  have hi : iIndepFun (fun (i : ℕ) (ω : ℕ → ℝ) => ω i) mI := iIndepFun_infinitePi (X := fun _ x => x) fun _ => measurable_id
  refine ⟨hi.precomp (g := fun i : Fin n => (i : ℕ)) Fin.val_injective, fun i => ?_, fun i => ?_, fun i => ?_⟩
  · exact (memLp_id_gaussianReal' 2 (by norm_num)).comp_measurePreserving (hp i)
  · have := integral_map (hp i).measurable.aemeasurable (f := fun x : ℝ => x) (by rw [(hp i).map_eq]; fun_prop)
    rw [(hp i).map_eq, integral_id_gaussianReal] at this
    exact this.symm
  · have := (hp i).variance_fun_comp (f := fun x : ℝ => x) aemeasurable_id
    rw [variance_fun_id_gaussianReal] at this
    rw [one_pow]; exact this

/-- Povprečje prvih n členov neskončnega zaporedja vzorčnih vrednosti je dosledna cenilka za μ (tu θ).
trditev: UNI-ULFKKT-STATVAR/cenilke#povprecje-dosledno
besedilo: »Zato je $\bar X$ dosledna cenilka za $\mu$« -/
theorem povprecje_dosledno {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (θ σ : ℝ) (X : ℕ → Ω → ℝ)
    (h : ∀ n, Vzorec P (fun i : Fin n => X i) θ (σ ^ 2)) (ε : ℝ) (hε : 0 < ε) :
    Tendsto (fun n : ℕ => P.real {ω | ε ≤ |pov (fun i : Fin n => X i ω) - θ|}) atTop (𝓝 0) := by
  have d := dosledna P θ
  refine d.2.1 (fun n ω => pov fun i : Fin n => X i ω) ε (fun n => ?_) hε ?_
  · have := memLp_finsetSum Finset.univ fun i (_ : i ∈ Finset.univ) => (h n).kvadrat i
    exact (this.const_mul (1 / (n : ℝ))).ae_eq (ae_of_all _ fun ω => by simp only [pov]; ring)
  · refine (d.2.2.2 σ).congr' ?_
    filter_upwards [eventually_gt_atTop 0] with n hn
    exact (d.2.2.1 n _ σ hn (h n)).symm
example := povprecje_dosledno mI 0 1 (fun i ω => ω i) vI 0.1 (by norm_num)

/-! ## Primer 1: prosti meti -/

/-- Pomožno: odvod logaritma verjetja za delež.
pomozno -/
theorem odvod_delez (k m p : ℝ) (h0 : 0 < p) (h1 : p < 1) :
    HasDerivAt (fun p => k * Real.log p + m * Real.log (1 - p)) (k / p - m / (1 - p)) p := by
  have h2 := ((hasDerivAt_id' p).const_sub 1).log (by linarith)
  exact (((Real.hasDerivAt_log h0.ne').const_mul k).fun_add (h2.const_mul m)).congr_deriv (by ring)

/-- Formula primera 1: logaritem verjetja.
trditev: UNI-ULFKKT-STATVAR/cenilke#primer1-formula
besedilo: »$\ell(p) = k \ln p + (n-k)\ln(1-p)$« -/
theorem primer1_formula (n k : ℕ) (hk : k ≤ n) (p : ℝ) (h0 : 0 < p) (h1 : p < 1) :
    Real.log (p ^ k * (1 - p) ^ (n - k)) = k * Real.log p + (n - k) * Real.log (1 - p) := by
  have h2 : 0 < 1 - p := by linarith
  rw [Real.log_mul (by positivity) (by positivity), Real.log_pow, Real.log_pow, Nat.cast_sub hk]
example := primer1_formula 40 34 (by norm_num) 0.5 (by norm_num) (by norm_num)

/-- Primer 1: konstanta C(n, k) ne premakne maksimuma.
trditev: UNI-ULFKKT-STATVAR/cenilke#primer1-verjetje
besedilo: »Verjetje (brez konstante $\binom{n}{k}$, ki ne premakne maksimuma): $L(p) = p^{k}(1-p)^{n-k}$.« -/
theorem primer1_verjetje (n k : ℕ) (hk : k ≤ n) (p q : ℝ) :
    Pbin n p k = n.choose k * (p ^ k * (1 - p) ^ (n - k)) ∧
    (Pbin n p k ≤ Pbin n q k ↔ p ^ k * (1 - p) ^ (n - k) ≤ q ^ k * (1 - q) ^ (n - k)) := by
  have h : (0 : ℝ) < n.choose k := by exact_mod_cast Nat.choose_pos hk
  rw [bin, bin, mul_assoc, mul_assoc]
  exact ⟨rfl, mul_le_mul_iff_right₀ h⟩
example := primer1_verjetje 40 34 (by norm_num) 0.5 0.85

/-- Primer 1: odvod.
trditev: UNI-ULFKKT-STATVAR/cenilke#primer1-odvod
besedilo: »Odvod: $\ell'(p) = \dfrac{k}{p} - \dfrac{n-k}{1-p} = 0$.« -/
theorem primer1_odvod (n k : ℕ) (p : ℝ) (h0 : 0 < p) (h1 : p < 1) :
    HasDerivAt (fun p => k * Real.log p + (n - k) * Real.log (1 - p)) (k / p - (n - k) / (1 - p)) p :=
  odvod_delez k (n - k) p h0 h1
example := primer1_odvod 40 34 0.5 (by norm_num) (by norm_num)

/-- Primer 1: rešitev enačbe.
trditev: UNI-ULFKKT-STATVAR/cenilke#primer1-resitev
besedilo: »Pomnožimo s $p(1-p)$: $k(1-p) = (n-k)p$, torej $\hat p = \dfrac{k}{n}$.« -/
theorem primer1_resitev (n k : ℕ) (hn : 0 < n) (p : ℝ) (h0 : 0 < p) (h1 : p < 1) :
    ((k : ℝ) / p - (n - k) / (1 - p) = 0 ↔ k * (1 - p) = (n - k) * p) ∧ (k * (1 - p) = (n - k) * p ↔ p = k / n) := by
  have hn' : (n : ℝ) ≠ 0 := by positivity
  have h2 : 1 - p ≠ 0 := by linarith
  refine ⟨by rw [sub_eq_zero, div_eq_div_iff h0.ne' h2], ?_⟩
  rw [eq_div_iff hn']; constructor <;> intro h <;> linarith
example := primer1_resitev 40 34 (by norm_num) 0.5 (by norm_num) (by norm_num)

/-- Primer 1: ocena; verjetje je tam res največje.
trditev: UNI-ULFKKT-STATVAR/cenilke#primer1-ocena
besedilo: »$\hat p = \dfrac{34}{40} = 0{,}85$.« -/
theorem primer1_ocena : (34 / 40 : ℝ) = 0.85 ∧ ∀ p : ℝ, 0 ≤ p → p ≤ 1 → Pbin 40 p 34 ≤ Pbin 40 (34 / 40) 34 := by
  refine ⟨by norm_num, fun p h0 h1 => ?_⟩
  have := max_delez 40 34 (by norm_num) (by norm_num) p h0 h1
  rw [(primer1_verjetje 40 34 (by norm_num) p (34 / 40)).2]; exact_mod_cast this
example := primer1_ocena.2 0.5 (by norm_num) (by norm_num)

/-- Primer 1: E(K) = np, zato je p̂ nepristranska.
trditev: UNI-ULFKKT-STATVAR/cenilke#primer1-nepristranska
besedilo: »Število zadetkov $K$ je binomsko, $E(K) = np$, zato $E(\hat p) = \dfrac{np}{n} = p$: cenilka je nepristranska.« -/
theorem primer1_nepristranska (n : ℕ) (hn : 0 < n) (p : ℝ) : ∑ k ∈ Finset.range (n + 1), (k : ℝ) * Pbin n p k = n * p ∧
    ∑ k ∈ Finset.range (n + 1), (k / n : ℝ) * Pbin n p k = n * p / n ∧ (n * p / n : ℝ) = p := by
  have h0 : (n : ℝ) ≠ 0 := by positivity
  have h := (bin_ED n p).1
  refine ⟨h, ?_, by field_simp⟩
  rw [← h, Finset.sum_div]; exact Finset.sum_congr rfl fun k _ => by ring
example := primer1_nepristranska 40 (by norm_num) 0.85

/-! ## Primer 2: goli -/

/-- Logaritem Poissonovega verjetja. -/
noncomputable def ellP {n : ℕ} (x : Fin n → ℕ) (l : ℝ) : ℝ :=
  -(n * l) + (∑ i, (x i : ℝ)) * Real.log l - ∑ i, Real.log ((x i)! : ℝ)

/-- Pomožno: logaritem produkta Poissonovih verjetnosti.
pomozno -/
theorem poisson_log (n : ℕ) (x : Fin n → ℕ) (l : ℝ) (hl : 0 < l) :
    Real.log (∏ i, Real.exp (-l) * l ^ x i / (x i)!) = ellP x l := by
  have h1 : ∀ i, Real.log (Real.exp (-l) * l ^ x i / (x i)!) = -l + x i * Real.log l - Real.log ((x i)! : ℝ) := by
    intro i
    rw [Real.log_div (by positivity) (by positivity), Real.log_mul (by positivity) (by positivity), Real.log_exp, Real.log_pow]
  rw [Real.log_prod fun i _ => by positivity, Finset.sum_congr rfl fun i _ => h1 i, Finset.sum_sub_distrib,
    Finset.sum_add_distrib, ellP, Finset.sum_mul]
  simp

/-- Pomožno: odvod logaritma Poissonovega verjetja.
pomozno -/
theorem poisson_odvod (n : ℕ) (x : Fin n → ℕ) (l : ℝ) (hl : 0 < l) :
    HasDerivAt (ellP x) (-n + (∑ i, (x i : ℝ)) / l) l := by
  have e : ellP x = fun l => -(n * l) + (∑ i, (x i : ℝ)) * Real.log l - ∑ i, Real.log ((x i)! : ℝ) := by ext l; rw [ellP]
  rw [e]
  exact ((((hasDerivAt_id' l).const_mul (n : ℝ)).fun_neg.fun_add
    ((Real.hasDerivAt_log hl.ne').const_mul (∑ i, (x i : ℝ)))).sub_const _).congr_deriv (by ring)

/-- Pomožno: Poissonovo verjetje je največje pri x̄.
pomozno -/
theorem poisson_max (n : ℕ) (hn : 0 < n) (x : Fin n → ℕ) (hs : 0 < ∑ i, (x i : ℝ)) (l : ℝ) (hl : 0 < l) :
    ellP x l ≤ ellP x (pov fun i => (x i : ℝ)) := by
  have h0 : (0 : ℝ) < n := by exact_mod_cast hn
  have hp : 0 < pov fun i => (x i : ℝ) := by rw [pov]; positivity
  have h1 := Real.log_le_sub_one_of_pos (div_pos hl hp)
  rw [Real.log_div hl.ne' hp.ne'] at h1
  have h2 := mul_le_mul_of_nonneg_left h1 hs.le
  have h3 : (∑ i, (x i : ℝ)) * (l / (pov fun i => (x i : ℝ)) - 1) = n * l - n * pov fun i => (x i : ℝ) := by
    rw [vsota_pov hn fun i => (x i : ℝ)]; field_simp
  rw [h3] at h2
  unfold ellP; linarith

/-- Formula primera 2.
trditev: UNI-ULFKKT-STATVAR/cenilke#primer2-formula
besedilo: »$\ell(\lambda) = -n\lambda + \Big(\sum x_i\Big)\ln\lambda - \sum \ln(x_i!)$« -/
theorem primer2_formula (n : ℕ) (x : Fin n → ℕ) (l : ℝ) (hl : 0 < l) :
    Real.log (∏ i, Real.exp (-l) * l ^ x i / (x i)!) =
      -(n * l) + (∑ i, (x i : ℝ)) * Real.log l - ∑ i, Real.log ((x i)! : ℝ) := poisson_log n x l hl
example := primer2_formula 2 w12 1.6 (by norm_num)

/-- Primer 2: verjetnostna funkcija Poissonove porazdelitve.
trditev: UNI-ULFKKT-STATVAR/cenilke#primer2-gostota
besedilo: »$f(x;\lambda) = e^{-\lambda}\lambda^x / x!$, zato po logaritmiranju produkta dobimo $\ell(\lambda)$« -/
theorem primer2_gostota (l : ℝ≥0) (hl : 0 < l) (n : ℕ) (x : Fin n → ℕ) :
    (∀ k : ℕ, (poissonMeasure l).real {k} = Real.exp (-l) * (l : ℝ) ^ k / k !) ∧
    Real.log (∏ i, (poissonMeasure l).real {x i}) = ellP x l := by
  have h := poissonMeasure_real_singleton l
  refine ⟨h, ?_⟩
  simp_rw [h]; exact poisson_log n x l (NNReal.coe_pos.mpr hl)
example := primer2_gostota 2 (by norm_num) 2 w12

/-- Primer 2: ničla odvoda.
trditev: UNI-ULFKKT-STATVAR/cenilke#primer2-odvod
besedilo: »$\ell'(\lambda) = -n + \dfrac{\sum x_i}{\lambda} = 0$ da $\hat\lambda = \dfrac{\sum x_i}{n} = \bar x$.« -/
theorem primer2_odvod (n : ℕ) (hn : 0 < n) (x : Fin n → ℕ) (l : ℝ) (hl : 0 < l) :
    HasDerivAt (ellP x) (-n + (∑ i, (x i : ℝ)) / l) l ∧ (-n + (∑ i, (x i : ℝ)) / l = 0 ↔ l = (∑ i, (x i : ℝ)) / n) ∧
    (∑ i, (x i : ℝ)) / n = pov fun i => (x i : ℝ) := by
  have h0 : (n : ℝ) ≠ 0 := by positivity
  refine ⟨poisson_odvod n x l hl, ?_, rfl⟩
  rw [eq_div_iff h0, neg_add_eq_zero, eq_div_iff hl.ne', mul_comm]
example := primer2_odvod 2 (by norm_num) w12 1.6 (by norm_num)

/-- Primer 2: drugi odvod in maksimum.
trditev: UNI-ULFKKT-STATVAR/cenilke#primer2-maksimum
besedilo: »$\ell''(\lambda) = -\sum x_i / \lambda^2 < 0$, torej je to maksimum.« -/
theorem primer2_maksimum (n : ℕ) (hn : 0 < n) (x : Fin n → ℕ) (hs : 0 < ∑ i, (x i : ℝ)) (l : ℝ) (hl : 0 < l) :
    HasDerivAt (fun l => -n + (∑ i, (x i : ℝ)) / l) (-(∑ i, (x i : ℝ)) / l ^ 2) l ∧ -(∑ i, (x i : ℝ)) / l ^ 2 < 0 ∧
    ellP x l ≤ ellP x (pov fun i => (x i : ℝ)) := by
  refine ⟨?_, div_neg_of_neg_of_pos (by linarith) (by positivity), poisson_max n hn x hs l hl⟩
  have h := ((hasDerivAt_inv hl.ne').const_mul (∑ i, (x i : ℝ))).const_add (-(n : ℝ))
  simp only [← div_eq_mul_inv] at h
  convert h using 1
  ring
example := primer2_maksimum 2 (by norm_num) w12 (by norm_num [w12, Fin.sum_univ_succ]) 1.6 (by norm_num)

/-- Goli na desetih tekmah. -/
def goli : Fin 10 → ℕ := ![2, 0, 3, 1, 1, 4, 2, 0, 1, 2]

/-- Primer 2: ocena.
trditev: UNI-ULFKKT-STATVAR/cenilke#primer2-ocena
besedilo: »$\hat\lambda = \dfrac{16}{10} = 1{,}6$ gola na tekmo.« -/
theorem primer2_ocena : ∑ i, goli i = 16 ∧ pov (fun i => (goli i : ℝ)) = 16 / 10 ∧ (16 / 10 : ℝ) = 1.6 := by
  refine ⟨by decide, ?_, by norm_num⟩
  have h : ∑ i, (goli i : ℝ) = 16 := by exact_mod_cast (by decide : ∑ i, goli i = 16)
  rw [pov, h]; norm_num

/-- Primer 2: verjetnost tekme brez gola in njena MLE (verjetje kot funkcija q = e^(−λ) je največje pri e^(−1,6)).
trditev: UNI-ULFKKT-STATVAR/cenilke#primer2-brez-gola
besedilo: »$P(X=0) = e^{-\lambda}$. Po invariantnosti dobimo MLE za $e^{-\lambda}$ tako, da vstavimo $\hat\lambda$: $e^{-1{,}6} \approx 0{,}202$.« -/
theorem primer2_brez_gola : (∀ l : ℝ≥0, (poissonMeasure l).real {0} = Real.exp (-l)) ∧
    (∀ q : ℝ, 0 < q → q < 1 → ellP goli (-Real.log q) ≤ ellP goli (-Real.log (Real.exp (-1.6)))) ∧
    |Real.exp (-1.6) - 0.202| < 0.0005 := by
  have h2 : 0.2018 < Real.exp (-1.6) ∧ Real.exp (-1.6) < 0.2020 := by
    refine exp_pribl 6 _ _ _ ?_ ?_ ?_ <;> norm_num [Finset.sum_range_succ, Nat.factorial]
  have h : ∑ i, (goli i : ℝ) = 16 := by exact_mod_cast (by decide : ∑ i, goli i = 16)
  refine ⟨fun l => by rw [poissonMeasure_real_singleton]; simp, fun q h0 h1 => ?_, by rw [abs_lt]; constructor <;> linarith⟩
  have h3 := poisson_max 10 (by norm_num) goli (by rw [h]; norm_num) (-Real.log q) (by have := Real.log_neg h0 h1; linarith)
  rw [primer2_ocena.2.1, primer2_ocena.2.2] at h3
  rwa [Real.log_exp, neg_neg]
example := primer2_brez_gola.2.1 0.5 (by norm_num) (by norm_num)

/-- Primer 2: λ̂ = X̄ je nepristranska.
trditev: UNI-ULFKKT-STATVAR/cenilke#primer2-nepristranska
besedilo: »Ker je $E(\bar X) = \lambda$, je $\hat\lambda$ nepristranska.« -/
theorem primer2_nepristranska {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (n : ℕ) (hn : 0 < n) (X : Fin n → Ω → ℝ) (l : ℝ)
    (hi : ∀ i, Integrable (X i) P) (hE : ∀ i, ∫ ω, X i ω ∂P = l) : prist P (fun ω => pov fun i => X i ω) l = 0 := by
  rw [prist, E_pov P hn X l hi hE, sub_self]
example := primer2_nepristranska (mP 5) 5 (by norm_num) _ 0 (fun i => ((vP 5).kvadrat i).integrable one_le_two) (vP 5).pricakovana

/-! ## Primer 3: tombola -/

/-- Verjetje pri tomboli: delež izidov pri N listkih, ki so enaki izvlečenemu izidu s. -/
def LT (s : Finset ℕ) (N : ℕ) : ℚ := ((izvl N s.card).filter fun t => t = s).card / (izvl N s.card).card

/-- Pomožno: verjetje je 1/C(N, k) za N ≥ m, sicer 0.
pomozno -/
theorem LT_eq (s : Finset ℕ) (h1 : ∀ x ∈ s, 1 ≤ x) (N : ℕ) :
    LT s N = if naj s ≤ N then 1 / (N.choose s.card : ℚ) else 0 := by
  have h2 : s ∈ izvl N s.card ↔ naj s ≤ N := by
    rw [izvl, Finset.mem_powersetCard, naj, Finset.sup_le_iff]
    exact ⟨fun h x hx => (Finset.mem_Icc.mp (h.1 hx)).2, fun h => ⟨fun x hx => Finset.mem_Icc.mpr ⟨h1 x hx, h x hx⟩, rfl⟩⟩
  rw [LT, Finset.filter_eq', izvl_card]
  split_ifs with h3 h4 h4
  · simp
  · exact absurd (h2.mp h3) h4
  · exact absurd (h2.mpr h4) h3
  · simp

/-- Izvlečeni listki. -/
def izid : Finset ℕ := {17, 52, 38, 61}

/-- Formula primera 3: verjetje, popravljena cenilka in MSE.
trditev: UNI-ULFKKT-STATVAR/cenilke#primer3-formula
besedilo: »$L(N) = \dfrac{1}{\binom{N}{k}}$ za $N \ge m$, sicer $0$; $\quad \hat N = m \cdot \dfrac{k+1}{k} - 1$; $\quad \mathrm{MSE} = D + b^2$« -/
theorem primer3_formula (s : Finset ℕ) (h1 : ∀ x ∈ s, 1 ≤ x) (hs : 0 < s.card) :
    (∀ N, naj s ≤ N → LT s N = 1 / (N.choose s.card : ℚ)) ∧ (∀ N, N < naj s → LT s N = 0) ∧
    (∀ N : ℕ, s.card ≤ N → EM N s.card * ((s.card + 1) / s.card) - 1 = N) ∧
    ∀ {Ω : Type} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (T : Ω → ℝ) (θ : ℝ), MemLp T 2 P →
      MSE P T θ = Var[T; P] + prist P T θ ^ 2 :=
  ⟨fun N h => by rw [LT_eq s h1, ite_eq_left h], fun N h => by rw [LT_eq s h1, ite_eq_right (by omega)],
    fun N h => (popravljena N _ hs h).2.1.trans (popravljena N _ hs h).2.2, fun P _ T θ hT => (mse hT θ).2⟩
example := (primer3_formula izid (by decide) (by decide)).1 75 (by decide)
example := (primer3_formula izid (by decide) (by decide)).2.1 60 (by decide)
example := (primer3_formula izid (by decide) (by decide)).2.2.1 75 (by decide)
example := (primer3_formula izid (by decide) (by decide)).2.2.2 (mP 5) (fun ω => ω 0) 0 ((vP 5).kvadrat 0)

/-- Primer 3: za N < 61 je verjetje 0.
trditev: UNI-ULFKKT-STATVAR/cenilke#primer3-nic
besedilo: »Pri $N < 61$ listka $61$ ne bi mogli izvleči, zato $L(N) = 0$.« -/
theorem primer3_nic (N : ℕ) (h : N < 61) : izid ∉ izvl N 4 ∧ LT izid N = 0 := by
  constructor
  · intro h2
    have := (Finset.mem_Icc.mp ((Finset.mem_powersetCard.mp h2).1 (by decide : 61 ∈ izid))).2
    omega
  · rw [LT_eq izid (by decide), ite_eq_right (by rw [show naj izid = 61 by decide]; omega)]
example := primer3_nic 60 (by norm_num)

/-- Primer 3: za N ≥ 61 verjetje pada.
trditev: UNI-ULFKKT-STATVAR/cenilke#primer3-pada
besedilo: »Za $N \ge 61$ je $L(N) = 1/\binom{N}{4}$; ko $N$ raste, $\binom{N}{4}$ raste, $L$ pada.« -/
theorem primer3_pada (N : ℕ) (h : 61 ≤ N) : LT izid N = 1 / (N.choose 4 : ℚ) ∧ N.choose 4 < (N + 1).choose 4 ∧
    LT izid (N + 1) < LT izid N := by
  have h1 : ∀ M, 61 ≤ M → LT izid M = 1 / (M.choose 4 : ℚ) := fun M hM => by
    rw [LT_eq izid (by decide), ite_eq_left (by rw [show naj izid = 61 by decide]; exact hM), show izid.card = 4 by decide]
  have h2 : N.choose 4 < (N + 1).choose 4 := by
    have h3 := Nat.choose_succ_succ' N 3
    have := Nat.choose_pos (show 3 ≤ N by omega)
    norm_num at h3; omega
  refine ⟨h1 N h, h2, ?_⟩
  rw [h1 N h, h1 (N + 1) (by omega)]
  exact one_div_lt_one_div_of_lt (by exact_mod_cast Nat.choose_pos (by omega)) (by exact_mod_cast h2)
example := primer3_pada 61 (by norm_num)

/-- Primer 3: MLE je 61.
trditev: UNI-ULFKKT-STATVAR/cenilke#primer3-mle
besedilo: »Odvoda ne izenačimo z $0$: maksimum je na robu, pri najmanjšem dovoljenem $N$. Torej $\hat N_\mathrm{ML} = 61$.« -/
theorem primer3_mle (N : ℕ) : LT izid N ≤ LT izid 61 ∧ (LT izid N = LT izid 61 ↔ N = 61) := by
  have h0 : 0 < LT izid 61 := by
    rw [(primer3_pada 61 le_rfl).1]; have : 0 < Nat.choose 61 4 := Nat.choose_pos (by norm_num)
    positivity
  have h1 : ∀ M, 61 < M → LT izid M < LT izid 61 := by
    intro M hM
    induction M, hM using Nat.le_induction with
    | base => exact (primer3_pada 61 le_rfl).2.2
    | succ M hM ih => exact (primer3_pada M (by omega)).2.2.trans ih
  rcases lt_trichotomy N 61 with h | rfl | h
  · rw [(primer3_nic N h).2]; exact ⟨h0.le, fun h2 => absurd h2 h0.ne, fun h2 => absurd h2 h.ne⟩
  · simp
  · exact ⟨(h1 N h).le, fun h2 => absurd h2 (h1 N h).ne, fun h2 => absurd h2 h.ne'⟩

/-- Primer 3: MLE podcenjuje.
trditev: UNI-ULFKKT-STATVAR/cenilke#primer3-podcenjuje
besedilo: »Iz razlage vemo, da je $E(M) < N$, zato ta cenilka podcenjuje.« -/
theorem primer3_podcenjuje (N : ℕ) (h : 4 < N) : EM N 4 < N := (podceni N 4 (by norm_num) h).2.2
example := primer3_podcenjuje 75 (by norm_num)

/-- Primer 3: popravek.
trditev: UNI-ULFKKT-STATVAR/cenilke#primer3-popravek
besedilo: »Popravek: $\hat N = 61 \cdot \dfrac{5}{4} - 1 = 75{,}25$.« -/
theorem primer3_popravek : (61 * (5 / 4) - 1 : ℚ) = 75.25 := by norm_num

/-- Primer 3: druga cenilka je nepristranska.
trditev: UNI-ULFKKT-STATVAR/cenilke#primer3-druga
besedilo: »Druga cenilka: vsaka $X_i$ je enakomerno porazdeljena na $\{1, \dots, N\}$, zato $E(X_i) = \frac{N+1}{2}$ in po linearnosti $E(\bar X) = \frac{N+1}{2}$. Sledi $E(\tilde N) = 2 \cdot \frac{N+1}{2} - 1 = N$: tudi $\tilde N$ je nepristranska. Neodvisnosti za to ne potrebujemo.« -/
theorem primer3_druga (N k : ℕ) (hk : 0 < k) (hkN : k ≤ N) : (∀ i : Fin k, Ez (listek (N := N) i) = (N + 1) / 2) ∧
    Ez (fun e : Fin k ↪ Fin N => (∑ i, listek i e) / k) = (N + 1) / 2 ∧
    Ez (fun e : Fin k ↪ Fin N => 2 * ((∑ i, listek i e) / k) - 1) = 2 * ((N + 1) / 2) - 1 ∧
    2 * (((N : ℚ) + 1) / 2) - 1 = N := by
  have hc : (Fintype.card (Fin k ↪ Fin N) : ℚ) ≠ 0 := by
    have : Nonempty (Fin k ↪ Fin N) := ⟨Fin.castLEEmb hkN⟩
    exact_mod_cast Fintype.card_ne_zero
  have h0 : (k : ℚ) ≠ 0 := by positivity
  have h1 : ∀ i : Fin k, Ez (listek (N := N) i) = (N + 1) / 2 := E_listek hkN
  have h2 : Ez (fun e : Fin k ↪ Fin N => (∑ i, listek i e) / k) = (N + 1) / 2 := by
    have h3 : Ez (fun e : Fin k ↪ Fin N => (∑ i, listek i e) / k) = (∑ i : Fin k, Ez (listek (N := N) i)) / k := by
      simp only [Ez]
      rw [← Finset.sum_div, Finset.sum_comm, ← Finset.sum_div]; ring
    rw [h3, Finset.sum_congr rfl fun i _ => h1 i]
    simp; field_simp
  refine ⟨h1, h2, ?_, by ring⟩
  rw [← h2]
  simp only [Ez]
  rw [Finset.sum_sub_distrib, ← Finset.mul_sum, Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one, sub_div,
    div_self hc]; ring
example := primer3_druga 75 4 (by norm_num) (by norm_num)

/-- Primer 3: ocena z drugo cenilko.
trditev: UNI-ULFKKT-STATVAR/cenilke#primer3-ocena
besedilo: »Ocena: $\bar x = \frac{168}{4} = 42$, $\tilde N = 2 \cdot 42 - 1 = 83$.« -/
theorem primer3_ocena : (17 + 52 + 38 + 61 : ℚ) / 4 = 168 / 4 ∧ (168 / 4 : ℚ) = 42 ∧ (2 * 42 - 1 : ℚ) = 83 := by norm_num

/-- Primer 3: razmerje disperzij (formuli sta dani v nalogi).
trditev: UNI-ULFKKT-STATVAR/cenilke#primer3-razmerje
besedilo: »Razmerje $\frac{D(\hat N)}{D(\tilde N)} = \frac{3}{k+2} = \frac{1}{2}$ je manjše od $1$ za vsak $k > 1$« -/
theorem primer3_razmerje (N k : ℚ) (hk : 0 < k) (hN : k < N) :
    ((N - k) * (N + 1) / (k * (k + 2))) / ((N - k) * (N + 1) / (3 * k)) = 3 / (k + 2) ∧ (3 / (4 + 2) : ℚ) = 1 / 2 ∧
    (3 / (k + 2) < 1 ↔ 1 < k) := by
  have h1 : N - k ≠ 0 := by linarith
  have h2 : N + 1 ≠ 0 := by linarith
  have h3 : k + 2 ≠ 0 := by linarith
  refine ⟨by field_simp, by norm_num, ?_⟩
  rw [div_lt_one (by linarith)]; constructor <;> intro h <;> linarith
example := primer3_razmerje 75 4 (by norm_num) (by norm_num)

/-- Primer 3: disperziji pri N = 75.
trditev: UNI-ULFKKT-STATVAR/cenilke#primer3-disperziji
besedilo: »Pri $N \approx 75$: $D(\hat N) \approx \frac{71 \cdot 76}{24} \approx 225$, standardni odklon okoli $15$; $D(\tilde N) \approx \frac{71 \cdot 76}{12} \approx 450$, odklon okoli $21$.« -/
theorem primer3_disperziji : ((75 - 4) * (75 + 1) / (4 * (4 + 2)) : ℝ) = 71 * 76 / 24 ∧ |(71 * 76 / 24 : ℝ) - 225| < 0.5 ∧
    |√(71 * 76 / 24) - 15| < 0.5 ∧ ((75 - 4) * (75 + 1) / (3 * 4) : ℝ) = 71 * 76 / 12 ∧ |(71 * 76 / 12 : ℝ) - 450| < 0.5 ∧
    |√(71 * 76 / 12) - 21| < 0.5 := by
  have h1 : 14.9 < √(71 * 76 / 24) := Real.lt_sqrt_of_sq_lt (by norm_num)
  have h2 : √(71 * 76 / 24) < 15.1 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  have h3 : 21.1 < √(71 * 76 / 12) := Real.lt_sqrt_of_sq_lt (by norm_num)
  have h4 : √(71 * 76 / 12) < 21.3 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  refine ⟨by norm_num, by rw [abs_lt]; norm_num, ?_, by norm_num, by rw [abs_lt]; norm_num, ?_⟩ <;> rw [abs_lt] <;>
    constructor <;> linarith

/-! ## Primer 4: sprinter -/

/-- Časi štirih tekov. -/
noncomputable def teki : Fin 4 → ℝ := ![11.2, 11.5, 11.0, 11.3]

/-- Formula primera 4.
trditev: UNI-ULFKKT-STATVAR/cenilke#primer4-formula
besedilo: »$\hat{\sigma}^2 = \dfrac{1}{n}\sum (x_i - \bar x)^2$, $\quad s^2 = \dfrac{1}{n-1}\sum (x_i - \bar x)^2$« -/
theorem primer4_formula (n : ℕ) (x : Fin n → ℝ) : SK x / n = 1 / n * ∑ i, (x i - pov x) ^ 2 ∧
    SK x / (n - 1) = 1 / (n - 1) * ∑ i, (x i - pov x) ^ 2 := by rw [SK]; constructor <;> ring

/-- Primer 4: povprečje.
trditev: UNI-ULFKKT-STATVAR/cenilke#primer4-povprecje
besedilo: »$\bar x = \dfrac{45}{4} = 11{,}25\,\mathrm{s}$.« -/
theorem primer4_povprecje : pov teki = 45 / 4 ∧ (45 / 4 : ℝ) = 11.25 := by
  norm_num [pov, teki, Fin.sum_univ_succ]

/-- Primer 4: kvadrati odmikov.
trditev: UNI-ULFKKT-STATVAR/cenilke#primer4-odmiki
besedilo: »Kvadrati odmikov: $0{,}0025$; $0{,}0625$; $0{,}0625$; $0{,}0025$; vsota $0{,}13\,\mathrm{s^2}$.« -/
theorem primer4_odmiki : (teki 0 - 11.25) ^ 2 = 0.0025 ∧ (teki 1 - 11.25) ^ 2 = 0.0625 ∧ (teki 2 - 11.25) ^ 2 = 0.0625 ∧
    (teki 3 - 11.25) ^ 2 = 0.0025 ∧ SK teki = 0.13 := by
  rw [SK, primer4_povprecje.1]
  norm_num [teki, Fin.sum_univ_succ]

/-- Primer 4: obe oceni; razlika je tretjina manjše ocene.
trditev: UNI-ULFKKT-STATVAR/cenilke#primer4-oceni
besedilo: »$\hat{\sigma}^2 = 0{,}13/4 = 0{,}0325\,\mathrm{s^2}$, $s^2 = 0{,}13/3 \approx 0{,}0433\,\mathrm{s^2}$. Pri $n = 4$ je razlika kar tretjina.« -/
theorem primer4_oceni : SK teki / 4 = 0.13 / 4 ∧ (0.13 / 4 : ℝ) = 0.0325 ∧ SK teki / (4 - 1) = 0.13 / 3 ∧
    |(0.13 / 3 : ℝ) - 0.0433| < 0.00005 ∧ (0.13 / 3 - 0.13 / 4 : ℝ) = 1 / 3 * (0.13 / 4) := by
  rw [primer4_odmiki.2.2.2.2, abs_lt]; norm_num

/-! ## Pogoste napake, povzetek, za izpit -/

/-- MLE ni vedno nepristranska: σ̂² in največja številka pri tomboli.
trditev: UNI-ULFKKT-STATVAR/cenilke#napaka-mle
besedilo: »Protiprimera sta $\hat{\sigma}^2$ z delitvijo z $n$ in največja številka pri tomboli« -/
theorem napaka_mle {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (n : ℕ) (hn : 0 < n)
    (X : Fin n → Ω → ℝ) (μ σ : ℝ) (hσ : 0 < σ) (h : Vzorec P X μ (σ ^ 2)) (N k : ℕ) (hk : k < N) :
    ∫ ω, SK (fun i => X i ω) / n ∂P ≠ σ ^ 2 ∧ EM N k ≠ N := by
  refine ⟨(sigma_pristranska P n hn X μ σ hσ h).2.2, ?_⟩
  obtain ⟨h1, h2⟩ := tombola_EM N k hk
  rw [h1]; exact h2.ne
example := napaka_mle (mP 5) 5 (by norm_num) _ 0 1 one_pos (by rw [one_pow]; exact vP 5) 75 4 (by norm_num)

/-- Pri tomboli L(N) pada od najmanjše dovoljene vrednosti, maksimum je na robu.
trditev: UNI-ULFKKT-STATVAR/cenilke#napaka-rob
besedilo: »Pri tomboli $L(N)$ pada, odvod nima ničle« -/
theorem napaka_rob (N : ℕ) (h : 61 ≤ N) : LT izid (N + 1) < LT izid N ∧ LT izid (N + 1) - LT izid N ≠ 0 :=
  ⟨(primer3_pada N h).2.2, (sub_neg.mpr (primer3_pada N h).2.2).ne⟩
example := napaka_rob 61 (by norm_num)

/-- Povzetek: pristranskost in nepristranska cenilka.
trditev: UNI-ULFKKT-STATVAR/cenilke#povzetek-pristranskost
besedilo: »Pristranskost $b = E(\hat{\theta}) - \theta$; nepristranska, če $E(\hat{\theta}) = \theta$ za vsak $\theta$.« -/
theorem povzetek_pristranskost {Ω : Type*} [MeasurableSpace Ω] (P : ℝ → Measure Ω) (T : Ω → ℝ) :
    (∀ θ, prist (P θ) T θ = ∫ ω, T ω ∂P θ - θ) ∧ ((∀ θ, prist (P θ) T θ = 0) ↔ ∀ θ, ∫ ω, T ω ∂P θ = θ) :=
  ⟨fun _ => pristranskost _ _ _, (nepristranska P T).symm⟩
example := povzetek_pristranskost (fun _ => mP 5) (fun ω => ω 0)

/-- Povzetek MLE: Bernoulli, Poisson, normalna.
trditev: UNI-ULFKKT-STATVAR/cenilke#povzetek-mle
besedilo: »Bernoulli: $\hat p = k/n$; Poisson: $\hat\lambda = \bar x$; normalna: $\hat{\mu} = \bar x$, $\hat{\sigma}^2 = \frac1n\sum(x_i-\bar x)^2$.« -/
theorem povzetek_mle : (∀ (n k : ℕ) (p : ℝ), 0 < k → k < n → 0 ≤ p → p ≤ 1 →
      p ^ k * (1 - p) ^ (n - k) ≤ (k / n : ℝ) ^ k * (1 - k / n) ^ (n - k)) ∧
    (∀ (n : ℕ) (x : Fin n → ℕ) (l : ℝ), 0 < n → 0 < ∑ i, (x i : ℝ) → 0 < l → ellP x l ≤ ellP x (pov fun i => (x i : ℝ))) ∧
    ∀ (n : ℕ) (x : Fin n → ℝ) (μ v : ℝ), 0 < n → 0 < SK x → 0 < v → ellN x μ v ≤ ellN x (pov x) (1 / n * ∑ i, (x i - pov x) ^ 2) :=
  ⟨fun n k p hk hkn h0 h1 => max_delez n k hk hkn p h0 h1, fun n x l hn hs hl => poisson_max n hn x hs l hl,
    fun n x μ v hn hs hv => (sigma_mle n hn x hs).2 μ v hv⟩
example := povzetek_mle.1 40 34 0.5 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
example := povzetek_mle.2.1 2 w12 1.6 (by norm_num) (by norm_num [w12, Fin.sum_univ_succ]) (by norm_num)
example := povzetek_mle.2.2 2 w13 0 1 (by norm_num) (by norm_num [SK, pov, w13, Fin.sum_univ_succ]) one_pos

/-- Povzetek: σ̂² in s².
trditev: UNI-ULFKKT-STATVAR/cenilke#povzetek-s2
besedilo: »$\hat{\sigma}^2$ je pristranska ($E = \frac{n-1}{n}\sigma^2$); nepristranska je $s^2$ z $n-1$.« -/
theorem povzetek_s2 {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (n : ℕ) (hn : 2 ≤ n)
    (X : Fin n → Ω → ℝ) (μ σ : ℝ) (hσ : 0 < σ) (h : Vzorec P X μ (σ ^ 2)) :
    (∫ ω, SK (fun i => X i ω) / n ∂P ≠ σ ^ 2 ∧ ∫ ω, SK (fun i => X i ω) / n ∂P = (n - 1) / n * σ ^ 2) ∧
    ∫ ω, SK (fun i => X i ω) / (n - 1) ∂P = σ ^ 2 :=
  ⟨⟨(sigma_pristranska P n (by omega) X μ σ hσ h).2.2, (izrek_s2 P n hn X μ σ h).2⟩, (izrek_s2 P n hn X μ σ h).1⟩
example := povzetek_s2 (mP 5) 5 (by norm_num) _ 0 1 one_pos (by rw [one_pow]; exact vP 5)

/-- Povzetek: tombola.
trditev: UNI-ULFKKT-STATVAR/cenilke#povzetek-tombola
besedilo: »Tombola: MLE $= M$ podcenjuje; nepristranska je $M\frac{k+1}{k} - 1$.« -/
theorem povzetek_tombola (N k : ℕ) (hk : 0 < k) (hkN : k < N) : EM N k < N ∧
    (∑ s ∈ izvl N k, ((naj s : ℚ) * ((k + 1) / k) - 1)) / (izvl N k).card = N := by
  obtain ⟨h1, h2, h3⟩ := popravljena N k hk hkN.le
  exact ⟨(podceni N k hk hkN).2.2, h1.trans (h2.trans h3)⟩
example := povzetek_tombola 75 4 (by norm_num) (by norm_num)

/-- Za izpit: izreka o X̄ in s².
trditev: UNI-ULFKKT-STATVAR/cenilke#izpit-izreka
besedilo: »$E(\bar X) = \mu$, $D(\bar X) = \frac{\sigma^2}{n}$ in $E(s^2) = \sigma^2$« -/
theorem izpit_izreka {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (n : ℕ) (hn : 2 ≤ n)
    (X : Fin n → Ω → ℝ) (μ σ : ℝ) (h : Vzorec P X μ (σ ^ 2)) : ∫ ω, pov (fun i => X i ω) ∂P = μ ∧
    Var[fun ω => pov (fun i => X i ω); P] = σ ^ 2 / n ∧ ∫ ω, SK (fun i => X i ω) / (n - 1) ∂P = σ ^ 2 :=
  ⟨(povprecje P n (by omega) X μ σ h).1, (povprecje P n (by omega) X μ σ h).2, (izrek_s2 P n hn X μ σ h).1⟩
example := izpit_izreka (mP 5) 5 (by norm_num) _ 0 1 (by rw [one_pow]; exact vP 5)

/-- Za izpit: razcep MSE.
trditev: UNI-ULFKKT-STATVAR/cenilke#izpit-mse
besedilo: »razcep $\mathrm{MSE} = D + b^2$« -/
theorem izpit_mse {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (T : Ω → ℝ) (θ : ℝ)
    (hT : MemLp T 2 P) : MSE P T θ = Var[T; P] + prist P T θ ^ 2 := (mse hT θ).2
example := izpit_mse (mP 5) (fun ω => ω 0) 0 ((vP 5).kvadrat 0)

/-! ## Naloga 1: senzorji -/

/-- Logaritem verjetja eksponentnega vzorca. -/
noncomputable def ellE {n : ℕ} (x : Fin n → ℝ) (l : ℝ) : ℝ := n * Real.log l - l * ∑ i, x i

/-- Naloga 1 (a): verjetje in njegov logaritem.
trditev: UNI-ULFKKT-STATVAR/cenilke#naloga1-verjetje
besedilo: »(a) $L(\lambda) = \prod \lambda e^{-\lambda x_i} = \lambda^n e^{-\lambda \sum x_i}$, zato $\ell(\lambda) = n\ln\lambda - \lambda\sum x_i$.« -/
theorem naloga1_verjetje (n : ℕ) (x : Fin n → ℝ) (l : ℝ) (hl : 0 < l) :
    ∏ i, l * Real.exp (-(l * x i)) = l ^ n * Real.exp (-(l * ∑ i, x i)) ∧
    Real.log (l ^ n * Real.exp (-(l * ∑ i, x i))) = n * Real.log l - l * ∑ i, x i := by
  constructor
  · rw [Finset.prod_mul_distrib, ← Real.exp_sum, Finset.sum_neg_distrib, ← Finset.mul_sum]; simp
  · rw [Real.log_mul (by positivity) (Real.exp_ne_zero _), Real.log_pow, Real.log_exp]; ring
example := naloga1_verjetje 2 w12r 1 one_pos

/-- Naloga 1 (a): ničla odvoda.
trditev: UNI-ULFKKT-STATVAR/cenilke#naloga1-odvod
besedilo: »$\ell'(\lambda) = \frac{n}{\lambda} - \sum x_i$; ničla odvoda je $\hat\lambda = \frac{n}{\sum x_i} = \frac{1}{\bar x}$.« -/
theorem naloga1_odvod (n : ℕ) (hn : 0 < n) (x : Fin n → ℝ) (hx : 0 < ∑ i, x i) (l : ℝ) (hl : 0 < l) :
    HasDerivAt (ellE x) (n / l - ∑ i, x i) l ∧ (n / l - ∑ i, x i = 0 ↔ l = n / ∑ i, x i) ∧ n / ∑ i, x i = 1 / pov x := by
  have h0 : (0 : ℝ) < n := by exact_mod_cast hn
  refine ⟨?_, ?_, by rw [pov, one_div_div]⟩
  · have e : ellE x = fun l => n * Real.log l - l * ∑ i, x i := by ext l; rw [ellE]
    rw [e]
    exact (((Real.hasDerivAt_log hl.ne').const_mul (n : ℝ)).fun_sub ((hasDerivAt_id' l).mul_const _)).congr_deriv (by ring)
  · rw [sub_eq_zero, div_eq_iff hl.ne', eq_div_iff hx.ne']
    constructor <;> intro h <;> linarith
example := naloga1_odvod 2 (by norm_num) w12r (by norm_num [w12r, Fin.sum_univ_succ]) 1 one_pos

/-- Naloga 1 (a): drugi odvod in maksimum.
trditev: UNI-ULFKKT-STATVAR/cenilke#naloga1-maksimum
besedilo: »$\ell''(\lambda) = -\frac{n}{\lambda^2} < 0$, zato je edina kritična točka na $\lambda > 0$ maksimum.« -/
theorem naloga1_maksimum (n : ℕ) (hn : 0 < n) (x : Fin n → ℝ) (hx : 0 < ∑ i, x i) (l : ℝ) (hl : 0 < l) :
    HasDerivAt (fun l => n / l - ∑ i, x i) (-(n / l ^ 2)) l ∧ -(n / l ^ 2) < 0 ∧ ellE x l ≤ ellE x (n / ∑ i, x i) := by
  have h0 : (0 : ℝ) < n := by exact_mod_cast hn
  refine ⟨?_, by rw [neg_lt_zero]; positivity, ?_⟩
  · have h := ((hasDerivAt_inv hl.ne').const_mul (n : ℝ)).sub_const (∑ i, x i)
    simp only [← div_eq_mul_inv] at h
    convert h using 1
    ring
  · have hp : 0 < n / ∑ i, x i := by positivity
    have h1 := Real.log_le_sub_one_of_pos (div_pos hl hp)
    rw [Real.log_div hl.ne' hp.ne'] at h1
    have h2 := mul_le_mul_of_nonneg_left h1 h0.le
    have h3 : (n : ℝ) * (l / (n / ∑ i, x i) - 1) = l * ∑ i, x i - n := by field_simp
    have h4 : n / (∑ i, x i) * ∑ i, x i = n := by field_simp
    rw [h3] at h2
    unfold ellE; linarith
example := naloga1_maksimum 2 (by norm_num) w12r (by norm_num [w12r, Fin.sum_univ_succ]) 1 one_pos

/-- Naloga 1 (a): ocena.
trditev: UNI-ULFKKT-STATVAR/cenilke#naloga1-ocena
besedilo: »$\sum x_i = 1000\,\mathrm{h}$, $\hat\lambda = \frac{5}{1000} = 0{,}005\,\mathrm{h^{-1}}$.« -/
theorem naloga1_ocena : (120 + 340 + 80 + 210 + 250 : ℝ) = 1000 ∧ (5 / 1000 : ℝ) = 0.005 := by norm_num

/-- Naloga 1 (b): verjetnost delovanja nad 100 h; λ ↦ e^(−100λ) je bijekcija na pozitivna števila.
trditev: UNI-ULFKKT-STATVAR/cenilke#naloga1-b
besedilo: »(b) $P(X > 100) = e^{-100\lambda}$; funkcija $\lambda \mapsto e^{-100\lambda}$ je bijektivna, zato je po invariantnosti MLE enaka $e^{-0{,}5} \approx 0{,}607$.« -/
theorem naloga1_b (l : ℝ) (hl : 0 < l) : ∫ x in Set.Ioi (100 : ℝ), l * Real.exp (-(l * x)) = Real.exp (-(100 * l)) ∧
    Set.BijOn (fun l : ℝ => Real.exp (-(100 * l))) Set.univ (Set.Ioi 0) ∧ Real.exp (-(100 * 0.005)) = Real.exp (-0.5) ∧
    |Real.exp (-0.5) - 0.607| < 0.0005 := by
  have h2 : 0.6065 < Real.exp (-0.5) ∧ Real.exp (-0.5) < 0.6066 := by
    refine exp_pribl 4 _ _ _ ?_ ?_ ?_ <;> norm_num [Finset.sum_range_succ, Nat.factorial]
  refine ⟨?_, ⟨fun x _ => Real.exp_pos _, fun x _ y _ h => ?_, fun y hy => ⟨-Real.log y / 100, trivial, ?_⟩⟩, by norm_num, ?_⟩
  · simp_rw [← neg_mul]
    rw [integral_const_mul, integral_exp_mul_Ioi (by linarith)]
    rw [neg_div_neg_eq, show l * (Real.exp (-l * 100) / l) = Real.exp (-l * 100) by field_simp, show -l * 100 = -100 * l by ring]
  · have := Real.exp_injective h; linarith
  · change Real.exp (-(100 * (-Real.log y / 100))) = y
    rw [show -(100 * (-Real.log y / 100)) = Real.log y by ring, Real.exp_log hy]
  · rw [abs_lt]; constructor <;> linarith
example := naloga1_b 0.005 (by norm_num)

/-- Naloga 1 (b): verjetje, zapisano s parametrom q = P(X > 100) = e^(−100λ) (λ = −ln q/100), je največje pri q = e^(−0,5).
trditev: UNI-ULFKKT-STATVAR/cenilke#naloga1-b-invarianca
besedilo: »je bijektivna, zato je po invariantnosti MLE enaka $e^{-0{,}5} \approx 0{,}607$« -/
theorem naloga1_b_invarianca (q : ℝ) (h0 : 0 < q) (h1 : q < 1) :
    ellE ![120, 340, 80, 210, 250] (-Real.log q / 100) ≤ ellE ![120, 340, 80, 210, 250] (-Real.log (Real.exp (-0.5)) / 100) := by
  have h := Real.log_neg h0 h1
  have s : ∑ i, (![120, 340, 80, 210, 250] : Fin 5 → ℝ) i = 1000 := by simp [Fin.sum_univ_succ]; norm_num
  have k := (naloga1_maksimum 5 (by norm_num) ![120, 340, 80, 210, 250] (by rw [s]; norm_num) (-Real.log q / 100) (by linarith)).2.2
  rw [s] at k
  rw [Real.log_exp]
  convert k using 2
  norm_num
example := naloga1_b_invarianca 0.5 (by norm_num) (by norm_num)

/-- Naloga 1 (c): λ̂ precenjuje; E(1/S) je dana.
trditev: UNI-ULFKKT-STATVAR/cenilke#naloga1-c
besedilo: »(c) $\hat\lambda = n/S$, zato $E(\hat\lambda) = n\,E(1/S) = \frac{n}{n-1}\lambda > \lambda$: cenilka je pristranska (precenjuje), pristranskost je $\frac{\lambda}{n-1}$ in gre proti $0$, torej je asimptotično nepristranska.« -/
theorem naloga1_c {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (S : Ω → ℝ) (n : ℕ) (hn : 2 ≤ n) (l : ℝ) (hl : 0 < l)
    (hS : ∫ ω, 1 / S ω ∂P = l / (n - 1)) : ∫ ω, n / S ω ∂P = n * ∫ ω, 1 / S ω ∂P ∧ n * ∫ ω, 1 / S ω ∂P = n / (n - 1) * l ∧
    l < n / (n - 1) * l ∧ prist P (fun ω => n / S ω) l = l / (n - 1) ∧
    Tendsto (fun n : ℕ => l / ((n : ℝ) - 1)) atTop (𝓝 0) := by
  have h0 : (0 : ℝ) < n - 1 := by have : (2 : ℝ) ≤ n := by exact_mod_cast hn
                                  linarith
  have h1 : ∫ ω, n / S ω ∂P = n * ∫ ω, 1 / S ω ∂P := by
    rw [← integral_const_mul]; congr 1; ext ω; ring
  have h2 : n * ∫ ω, 1 / S ω ∂P = n / (n - 1) * l := by rw [hS]; ring
  have h3 : n / (n - 1) * l - l = l / (n - 1) := by field_simp; ring
  have h4 : 0 < l / (n - 1) := by positivity
  refine ⟨h1, h2, by linarith, by rw [prist, h1, h2, h3], ?_⟩
  exact tendsto_const_nhds.div_atTop (tendsto_atTop_add_const_right _ (-1) tendsto_natCast_atTop_atTop)
example := naloga1_c (mP 5) (fun _ => 4) 2 le_rfl (1 / 4) (by norm_num) (by simp; norm_num)

/-- Naloga 1 (c): nepristranska cenilka oblike c/S.
trditev: UNI-ULFKKT-STATVAR/cenilke#naloga1-nepristranska
besedilo: »Iz $E(c/S) = \frac{c\lambda}{n-1} = \lambda$ za vsak $\lambda$ sledi $c = n - 1$; nepristranska je $\tilde\lambda = \frac{n-1}{S}$.« -/
theorem naloga1_nepristranska {Ω : Type*} [MeasurableSpace Ω] (P : ℝ → Measure Ω) (S : Ω → ℝ) (n : ℕ) (hn : 2 ≤ n)
    (hS : ∀ l, 0 < l → ∫ ω, 1 / S ω ∂P l = l / (n - 1)) (c : ℝ) :
    (∀ l, 0 < l → ∫ ω, c / S ω ∂P l = c * l / (n - 1)) ∧ ((∀ l, 0 < l → ∫ ω, c / S ω ∂P l = l) ↔ c = n - 1) := by
  have h0 : (0 : ℝ) < n - 1 := by have : (2 : ℝ) ≤ n := by exact_mod_cast hn
                                  linarith
  have h1 : ∀ l, 0 < l → ∫ ω, c / S ω ∂P l = c * l / (n - 1) := by
    intro l hl
    have : ∫ ω, c / S ω ∂P l = c * ∫ ω, 1 / S ω ∂P l := by rw [← integral_const_mul]; congr 1; ext ω; ring
    rw [this, hS l hl]; ring
  refine ⟨h1, fun h => ?_, fun h l hl => ?_⟩
  · have h2 := h1 1 one_pos
    rw [h 1 one_pos, mul_one, eq_div_iff h0.ne'] at h2; linarith
  · rw [h1 l hl, h]; field_simp
example := naloga1_nepristranska (fun l => Measure.dirac (1 / l)) (fun x => x) 2 le_rfl (fun l _ => by simp; norm_num) 1

/-- Naloga 1 (c): ocena.
trditev: UNI-ULFKKT-STATVAR/cenilke#naloga1-ocena-c
besedilo: »Ocena: $\tilde\lambda = \frac{4}{1000} = 0{,}004\,\mathrm{h^{-1}}$.« -/
theorem naloga1_ocena_c : ((5 - 1) / (120 + 340 + 80 + 210 + 250) : ℝ) = 4 / 1000 ∧ (4 / 1000 : ℝ) = 0.004 := by norm_num

/-! ## Naloga 2 -/

/-- Naloga 2 (a): identiteta z mešanim členom.
trditev: UNI-ULFKKT-STATVAR/cenilke#naloga2-identiteta
besedilo: »(a) Izrek: pri danih pogojih je $E(s^2) = \sigma^2$. Identiteta: $X_i - \bar X = (X_i - \mu) - (\bar X - \mu)$; kvadriramo in seštejemo, mešani člen je $-2(\bar X - \mu)\sum (X_i - \mu) = -2n(\bar X - \mu)^2$, zato $\sum (X_i - \bar X)^2 = \sum (X_i - \mu)^2 - n(\bar X - \mu)^2$.« -/
theorem naloga2_identiteta {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (n : ℕ) (hn : 2 ≤ n)
    (X : Fin n → Ω → ℝ) (μ σ : ℝ) (h : Vzorec P X μ (σ ^ 2)) (x : Fin n → ℝ) :
    ∫ ω, SK (fun i => X i ω) / (n - 1) ∂P = σ ^ 2 ∧ (∀ i, x i - pov x = (x i - μ) - (pov x - μ)) ∧
    -2 * (pov x - μ) * ∑ i, (x i - μ) = -2 * n * (pov x - μ) ^ 2 ∧
    ∑ i, (x i - pov x) ^ 2 = ∑ i, (x i - μ) ^ 2 - n * (pov x - μ) ^ 2 := by
  refine ⟨(izrek_s2 P n hn X μ σ h).1, fun i => by ring, ?_, razcep (by omega) x μ⟩
  rw [Finset.sum_sub_distrib, vsota_pov (by omega) x]; simp; ring
example := naloga2_identiteta (mP 5) 5 (by norm_num) _ 0 1 (by rw [one_pow]; exact vP 5) (fun _ => 1)

/-- Naloga 2 (a): pričakovane vrednosti.
trditev: UNI-ULFKKT-STATVAR/cenilke#naloga2-pricakovane
besedilo: »$E\big[\sum (X_i - \mu)^2\big] = n\sigma^2$ in $E\big[n(\bar X - \mu)^2\big] = n\,D(\bar X) = \sigma^2$, zato $E\big[\sum (X_i - \bar X)^2\big] = (n-1)\sigma^2$ in $E(s^2) = \sigma^2$.« -/
theorem naloga2_pricakovane {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (n : ℕ) (hn : 2 ≤ n)
    (X : Fin n → Ω → ℝ) (μ σ : ℝ) (h : Vzorec P X μ (σ ^ 2)) : ∫ ω, ∑ i, (X i ω - μ) ^ 2 ∂P = n * σ ^ 2 ∧
    ∫ ω, n * (pov (fun i => X i ω) - μ) ^ 2 ∂P = n * Var[fun ω => pov (fun i => X i ω); P] ∧
    n * Var[fun ω => pov (fun i => X i ω); P] = σ ^ 2 ∧ ∫ ω, SK (fun i => X i ω) ∂P = (n - 1) * σ ^ 2 ∧
    ∫ ω, SK (fun i => X i ω) / (n - 1) ∂P = σ ^ 2 := by
  obtain ⟨-, a, b, c, d, -, -⟩ := izrek_s2_dokaz P n hn X μ σ h
  exact ⟨a, b, c, d, (izrek_s2 P n hn X μ σ h).1⟩
example := naloga2_pricakovane (mP 5) 5 (by norm_num) _ 0 1 (by rw [one_pow]; exact vP 5)

/-- Naloga 2 (b): D(s) = E(s²) − E(s)² ≥ 0.
trditev: UNI-ULFKKT-STATVAR/cenilke#naloga2-disperzija
besedilo: »(b) Za vsako slučajno spremenljivko velja $D(s) = E(s^2) - E(s)^2 \ge 0$, zato $E(s)^2 = \sigma^2 - D(s)$.« -/
theorem naloga2_disperzija {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (s : Ω → ℝ) (σ : ℝ)
    (hs : MemLp s 2 P) (hE : ∫ ω, s ω ^ 2 ∂P = σ ^ 2) : Var[s; P] = ∫ ω, s ω ^ 2 ∂P - (∫ ω, s ω ∂P) ^ 2 ∧ 0 ≤ Var[s; P] ∧
    (∫ ω, s ω ∂P) ^ 2 = σ ^ 2 - Var[s; P] := by
  have h1 : Var[s; P] = ∫ ω, s ω ^ 2 ∂P - (∫ ω, s ω ∂P) ^ 2 := by rw [variance_eq_sub hs]; rfl
  exact ⟨h1, variance_nonneg s P, by rw [h1, hE]; ring⟩
example := naloga2_disperzija (mP 5) (fun _ => 1) 1 (memLp_const 1) (by simp)

/-- Naloga 2 (b): če s ni (skoraj gotovo) konstanta, je D(s) > 0 in zato E(s) < σ.
trditev: UNI-ULFKKT-STATVAR/cenilke#naloga2-podcenjuje
besedilo: »$D(s) > 0$ in $E(s) < \sigma$. Cenilka $s$ je pristranska: v povprečju podcenjuje $\sigma$.« -/
theorem naloga2_podcenjuje {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (s : Ω → ℝ) (σ : ℝ)
    (hσ : 0 < σ) (hs : MemLp s 2 P) (hE : ∫ ω, s ω ^ 2 ∂P = σ ^ 2) (hk : ¬∃ c, s =ᵐ[P] fun _ => c) :
    0 < Var[s; P] ∧ ∫ ω, s ω ∂P < σ ∧ prist P s σ < 0 := by
  have hD : 0 < Var[s; P] := by
    refine (variance_nonneg s P).lt_of_ne' fun h => hk ⟨∫ ω, s ω ∂P, ?_⟩
    have h1 : ∫ ω, (s ω - ∫ x, s x ∂P) ^ 2 ∂P = 0 := (E_odmik hs rfl).trans h
    have h3 : Integrable (fun ω => (s ω - ∫ x, s x ∂P) ^ 2) P := (hs.sub (memLp_const _)).integrable_sq
    filter_upwards [(integral_eq_zero_iff_of_nonneg (fun ω => sq_nonneg _) h3).mp h1] with ω h2
    exact sub_eq_zero.mp (pow_eq_zero_iff two_ne_zero |>.mp h2)
  have h1 := (naloga2_disperzija P s σ hs hE).2.2
  have h2 : ∫ ω, s ω ∂P < σ := lt_of_pow_lt_pow_left₀ 2 hσ.le (by linarith)
  exact ⟨hD, h2, by rw [prist]; linarith⟩
example := naloga2_podcenjuje (mP 5) (fun ω => ω 0) 1 one_pos ((vP 5).kvadrat 0)
  (by have := E_odmik ((vP 5).kvadrat 0) ((vP 5).pricakovana 0)
      rw [(vP 5).disperzija 0] at this
      simpa using this)
  (by rintro ⟨c, hc⟩
      have h1 := (vP 5).disperzija 0
      rw [variance_congr hc, variance_eq_integral aemeasurable_const] at h1
      simp at h1)

/-- Pomožno: MSE obeh cenilk pri dani D(s²).
pomozno -/
theorem mse_obeh {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {s2 : Ω → ℝ} {n σ : ℝ} (hn : 1 < n)
    (h2 : MemLp s2 2 P) (hE : ∫ ω, s2 ω ∂P = σ ^ 2) (hD : Var[s2; P] = 2 * σ ^ 4 / (n - 1)) :
    MSE P s2 (σ ^ 2) = 2 * σ ^ 4 / (n - 1) ∧ Var[fun ω => (n - 1) / n * s2 ω; P] = 2 * (n - 1) * σ ^ 4 / n ^ 2 ∧
    prist P (fun ω => (n - 1) / n * s2 ω) (σ ^ 2) = -(σ ^ 2 / n) ∧
    MSE P (fun ω => (n - 1) / n * s2 ω) (σ ^ 2) = (2 * n - 1) * σ ^ 4 / n ^ 2 := by
  have h0 : n ≠ 0 := by linarith
  have h1 : n - 1 ≠ 0 := by linarith
  have a : Var[fun ω => (n - 1) / n * s2 ω; P] = 2 * (n - 1) * σ ^ 4 / n ^ 2 := by
    rw [variance_const_mul, hD]; field_simp
  have b : prist P (fun ω => (n - 1) / n * s2 ω) (σ ^ 2) = -(σ ^ 2 / n) := by
    rw [prist, integral_const_mul, hE]; field_simp; ring
  refine ⟨?_, a, b, ?_⟩
  · rw [(mse h2 _).2, hD, prist, hE]; ring
  · rw [(mse (h2.const_mul _) _).2, a, b]; field_simp; ring

/-- Mera N(1, 1) za s², priča za nalogo 2 (c) pri n = 3, σ = 1. -/
noncomputable def mS : Measure ℝ := gaussianReal 1 1
instance : IsProbabilityMeasure mS := by unfold mS; infer_instance
/-- Pomožno: priča za nalogo 2 (c).
pomozno -/
theorem priS : MemLp (fun x : ℝ => x) 2 mS ∧ ∫ x, x ∂mS = 1 ^ 2 ∧ Var[fun x : ℝ => x; mS] = 2 * 1 ^ 4 / (3 - 1) :=
  ⟨memLp_id_gaussianReal' 2 (by norm_num), by rw [mS, integral_id_gaussianReal]; norm_num,
    by rw [mS, variance_fun_id_gaussianReal]; norm_num⟩

/-- Naloga 2 (c): MSE(s²); D(s²) je dana.
trditev: UNI-ULFKKT-STATVAR/cenilke#naloga2-mse-s2
besedilo: »(c) $s^2$ je nepristranska, zato $\mathrm{MSE}(s^2) = D(s^2) = \frac{2\sigma^4}{n-1}$.« -/
theorem naloga2_mse_s2 {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (s2 : Ω → ℝ) (n σ : ℝ) (hn : 1 < n)
    (h2 : MemLp s2 2 P) (hE : ∫ ω, s2 ω ∂P = σ ^ 2) (hD : Var[s2; P] = 2 * σ ^ 4 / (n - 1)) :
    prist P s2 (σ ^ 2) = 0 ∧ MSE P s2 (σ ^ 2) = Var[s2; P] ∧ Var[s2; P] = 2 * σ ^ 4 / (n - 1) :=
  ⟨by rw [prist, hE, sub_self], by rw [(mse_obeh hn h2 hE hD).1, hD], hD⟩
example := naloga2_mse_s2 mS _ 3 1 (by norm_num) priS.1 priS.2.1 priS.2.2

/-- Naloga 2 (c): disperzija in pristranskost σ̂².
trditev: UNI-ULFKKT-STATVAR/cenilke#naloga2-sigma
besedilo: »$\hat\sigma^2 = \frac{n-1}{n}s^2$, zato $D(\hat\sigma^2) = \frac{(n-1)^2}{n^2} \cdot \frac{2\sigma^4}{n-1} = \frac{2(n-1)\sigma^4}{n^2}$; pristranskost je $-\frac{\sigma^2}{n}$.« -/
theorem naloga2_sigma {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (s2 : Ω → ℝ) (n σ : ℝ) (hn : 1 < n)
    (h2 : MemLp s2 2 P) (hE : ∫ ω, s2 ω ∂P = σ ^ 2) (hD : Var[s2; P] = 2 * σ ^ 4 / (n - 1)) :
    (∀ S : ℝ, S / n = (n - 1) / n * (S / (n - 1))) ∧
    Var[fun ω => (n - 1) / n * s2 ω; P] = (n - 1) ^ 2 / n ^ 2 * (2 * σ ^ 4 / (n - 1)) ∧
    (n - 1) ^ 2 / n ^ 2 * (2 * σ ^ 4 / (n - 1)) = 2 * (n - 1) * σ ^ 4 / n ^ 2 ∧
    prist P (fun ω => (n - 1) / n * s2 ω) (σ ^ 2) = -(σ ^ 2 / n) := by
  have h0 : n ≠ 0 := by linarith
  have h1 : n - 1 ≠ 0 := by linarith
  have h3 : (n - 1) ^ 2 / n ^ 2 * (2 * σ ^ 4 / (n - 1)) = 2 * (n - 1) * σ ^ 4 / n ^ 2 := by field_simp
  obtain ⟨-, a, b, -⟩ := mse_obeh hn h2 hE hD
  exact ⟨fun S => by field_simp, by rw [a, h3], h3, b⟩
example := naloga2_sigma mS _ 3 1 (by norm_num) priS.1 priS.2.1 priS.2.2

/-- Naloga 2 (c): MSE(σ̂²).
trditev: UNI-ULFKKT-STATVAR/cenilke#naloga2-mse-sigma
besedilo: »$\mathrm{MSE}(\hat\sigma^2) = \frac{2(n-1)\sigma^4}{n^2} + \frac{\sigma^4}{n^2} = \frac{(2n-1)\sigma^4}{n^2}$.« -/
theorem naloga2_mse_sigma {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (s2 : Ω → ℝ) (n σ : ℝ)
    (hn : 1 < n) (h2 : MemLp s2 2 P) (hE : ∫ ω, s2 ω ∂P = σ ^ 2) (hD : Var[s2; P] = 2 * σ ^ 4 / (n - 1)) :
    MSE P (fun ω => (n - 1) / n * s2 ω) (σ ^ 2) = 2 * (n - 1) * σ ^ 4 / n ^ 2 + σ ^ 4 / n ^ 2 ∧
    2 * (n - 1) * σ ^ 4 / n ^ 2 + σ ^ 4 / n ^ 2 = (2 * n - 1) * σ ^ 4 / n ^ 2 := by
  have h3 : 2 * (n - 1) * σ ^ 4 / n ^ 2 + σ ^ 4 / n ^ 2 = (2 * n - 1) * σ ^ 4 / n ^ 2 := by ring
  exact ⟨by rw [(mse_obeh hn h2 hE hD).2.2.2, h3], h3⟩
example := naloga2_mse_sigma mS _ 3 1 (by norm_num) priS.1 priS.2.1 priS.2.2

/-- Naloga 2 (c): primerjava.
trditev: UNI-ULFKKT-STATVAR/cenilke#naloga2-primerjava
besedilo: »Primerjava: $\frac{2n-1}{n^2} < \frac{2}{n-1}$ je isto kot $(2n-1)(n-1) < 2n^2$, to je $2n^2 - 3n + 1 < 2n^2$ oziroma $3n > 1$, kar velja za vsak $n$. Pri $n = 4$: $\mathrm{MSE}(s^2) \approx 0{,}667\,\sigma^4$, $\mathrm{MSE}(\hat\sigma^2) = 0{,}4375\,\sigma^4$.« -/
theorem naloga2_primerjava (n : ℝ) (hn : 2 ≤ n) : ((2 * n - 1) / n ^ 2 < 2 / (n - 1) ↔ (2 * n - 1) * (n - 1) < 2 * n ^ 2) ∧
    ((2 * n - 1) * (n - 1) < 2 * n ^ 2 ↔ 2 * n ^ 2 - 3 * n + 1 < 2 * n ^ 2) ∧
    (2 * n ^ 2 - 3 * n + 1 < 2 * n ^ 2 ↔ 3 * n > 1) ∧ 3 * n > 1 ∧ |(2 / (4 - 1) : ℝ) - 0.667| < 0.0005 ∧
    ((2 * 4 - 1) / 4 ^ 2 : ℝ) = 0.4375 := by
  refine ⟨div_lt_div_iff₀ (by positivity) (by linarith), ?_, ?_, by linarith, by rw [abs_lt]; norm_num, by norm_num⟩
  · constructor <;> intro h <;> linarith
  · constructor <;> intro h <;> linarith
example := naloga2_primerjava 4 (by norm_num)

/-- Naloga 2: sklep.
trditev: UNI-ULFKKT-STATVAR/cenilke#naloga2-sklep
besedilo: »Pristranska $\hat\sigma^2$ ima pri normalnem vzorcu za vsak $n$ manjšo srednjo kvadratno napako, zato nepristranska cenilka ni vedno boljša« -/
theorem naloga2_sklep {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (s2 : Ω → ℝ) (n σ : ℝ)
    (hn : 2 ≤ n) (hσ : 0 < σ) (h2 : MemLp s2 2 P) (hE : ∫ ω, s2 ω ∂P = σ ^ 2) (hD : Var[s2; P] = 2 * σ ^ 4 / (n - 1)) :
    prist P (fun ω => (n - 1) / n * s2 ω) (σ ^ 2) ≠ 0 ∧ MSE P (fun ω => (n - 1) / n * s2 ω) (σ ^ 2) < MSE P s2 (σ ^ 2) := by
  obtain ⟨a, -, b, c⟩ := mse_obeh (by linarith) h2 hE hD
  obtain ⟨h3, h4, h5, h6, -⟩ := naloga2_primerjava n hn
  have h7 := h3.mpr (h4.mpr (h5.mpr h6))
  have h8 : 0 < σ ^ 2 / n := by positivity
  refine ⟨by rw [b]; linarith, ?_⟩
  rw [a, c, mul_div_right_comm, mul_div_right_comm]
  exact mul_lt_mul_of_pos_right h7 (by positivity)
example := naloga2_sklep mS _ 3 1 (by norm_num) one_pos priS.1 priS.2.1 priS.2.2

/-! ## Drugače: majhen boben -/

/-- Možnih parov je 10.
trditev: UNI-ULFKKT-STATVAR/cenilke#boben-pari
besedilo: »Možnih parov je $\binom{5}{2} = 10$« -/
theorem boben_pari : (izvl 5 2).card = Nat.choose 5 2 ∧ Nat.choose 5 2 = 10 := by decide

/-- Tabela: M = 2.
trditev: UNI-ULFKKT-STATVAR/cenilke#boben-2
besedilo: »| $2$ | $1$ | $2$ |« -/
theorem boben_2 : ((izvl 5 2).filter fun s => naj s = 2).card = 1 ∧ (1.5 * 2 - 1 : ℚ) = 2 := ⟨by decide, by norm_num⟩

/-- Tabela: M = 3.
trditev: UNI-ULFKKT-STATVAR/cenilke#boben-3
besedilo: »| $3$ | $2$ | $3{,}5$ |« -/
theorem boben_3 : ((izvl 5 2).filter fun s => naj s = 3).card = 2 ∧ (1.5 * 3 - 1 : ℚ) = 3.5 := ⟨by decide, by norm_num⟩

/-- Tabela: M = 4.
trditev: UNI-ULFKKT-STATVAR/cenilke#boben-4
besedilo: »| $4$ | $3$ | $5$ |« -/
theorem boben_4 : ((izvl 5 2).filter fun s => naj s = 4).card = 3 ∧ (1.5 * 4 - 1 : ℚ) = 5 := ⟨by decide, by norm_num⟩

/-- Tabela: M = 5.
trditev: UNI-ULFKKT-STATVAR/cenilke#boben-5
besedilo: »| $5$ | $4$ | $6{,}5$ |« -/
theorem boben_5 : ((izvl 5 2).filter fun s => naj s = 5).card = 4 ∧ (1.5 * 5 - 1 : ℚ) = 6.5 := ⟨by decide, by norm_num⟩

/-- E(M) v majhnem bobnu.
trditev: UNI-ULFKKT-STATVAR/cenilke#boben-em
besedilo: »$E(M) = \dfrac{2 \cdot 1 + 3 \cdot 2 + 4 \cdot 3 + 5 \cdot 4}{10} = 4$, manj kot $N = 5$.« -/
theorem boben_EM : EM 5 2 = (2 * 1 + 3 * 2 + 4 * 3 + 5 * 4) / 10 ∧ ((2 * 1 + 3 * 2 + 4 * 3 + 5 * 4) / 10 : ℚ) = 4 ∧ (4 : ℚ) < 5 := by
  rw [EM_eq 5 2 (by norm_num)]; norm_num

/-- Preveritev s formulo.
trditev: UNI-ULFKKT-STATVAR/cenilke#boben-formula
besedilo: »Preveri s formulo: $\dfrac{k(N+1)}{k+1} = \dfrac{2 \cdot 6}{3} = 4$.« -/
theorem boben_formula : (∀ N k : ℕ, k ≤ N → EM N k = k * (N + 1) / (k + 1)) ∧ (2 * (5 + 1) / (2 + 1) : ℚ) = 2 * 6 / 3 ∧
    (2 * 6 / 3 : ℚ) = 4 := ⟨EM_eq, by norm_num, by norm_num⟩
example := boben_formula.1 5 2 (by norm_num)

/-- Popravljena cenilka v majhnem bobnu.
trditev: UNI-ULFKKT-STATVAR/cenilke#boben-popravljena
besedilo: »Popravljena: $E(\hat N) = \dfrac{2 \cdot 1 + 3{,}5 \cdot 2 + 5 \cdot 3 + 6{,}5 \cdot 4}{10} = 5$. Natanko $N$.« -/
theorem boben_popravljena : (∑ s ∈ izvl 5 2, ((naj s : ℚ) * 1.5 - 1)) / 10 = (2 * 1 + 3.5 * 2 + 5 * 3 + 6.5 * 4) / 10 ∧
    ((2 * 1 + 3.5 * 2 + 5 * 3 + 6.5 * 4) / 10 : ℚ) = 5 := by
  have h := (popravljena 5 2 (by norm_num) (by norm_num))
  have h2 := h.1.trans (h.2.1.trans h.2.2)
  rw [show ((izvl 5 2).card : ℚ) = 10 by exact_mod_cast boben_pari.1.trans boben_pari.2] at h2
  constructor
  · rw [show ((1.5 : ℚ)) = (((2 : ℕ) : ℚ) + 1) / ((2 : ℕ) : ℚ) by norm_num, h2]; norm_num
  · norm_num

/-! ## Drugače: bolj natančno -/

/-- Mešani in zadnji členi v identiteti.
trditev: UNI-ULFKKT-STATVAR/cenilke#identiteta-cleni
besedilo: »Identiteta iz dokaza izreka o $s^2$: zapišemo $X_i - \bar X = (X_i - \mu) - (\bar X - \mu)$ in kvadriramo. Ker je $\sum (X_i - \mu) = n(\bar X - \mu)$, je vsota mešanih členov $-2n(\bar X - \mu)^2$, vsota zadnjih pa $n(\bar X - \mu)^2$:« -/
theorem identiteta_cleni (n : ℕ) (hn : 0 < n) (x : Fin n → ℝ) (μ : ℝ) : (∀ i, x i - pov x = (x i - μ) - (pov x - μ)) ∧
    ∑ i, (x i - μ) = n * (pov x - μ) ∧ ∑ i, -2 * (x i - μ) * (pov x - μ) = -2 * n * (pov x - μ) ^ 2 ∧
    ∑ _i : Fin n, (pov x - μ) ^ 2 = n * (pov x - μ) ^ 2 := by
  have h : ∑ i, (x i - μ) = n * (pov x - μ) := by rw [Finset.sum_sub_distrib, vsota_pov hn x]; simp; ring
  refine ⟨fun i => by ring, h, ?_, by simp⟩
  rw [← Finset.sum_mul, ← Finset.mul_sum, h]; ring
example := identiteta_cleni 2 (by norm_num) w13 0

/-- Identiteta.
trditev: UNI-ULFKKT-STATVAR/cenilke#identiteta
besedilo: »$$\sum (X_i - \bar X)^2 = \sum (X_i - \mu)^2 - n(\bar X - \mu)^2.$$« -/
theorem identiteta (n : ℕ) (hn : 0 < n) (x : Fin n → ℝ) (μ : ℝ) :
    ∑ i, (x i - pov x) ^ 2 = ∑ i, (x i - μ) ^ 2 - n * (pov x - μ) ^ 2 := razcep hn x μ
example := identiteta 2 (by norm_num) w13 0

/-- Najmanjša vsota pri c = x̄; odmiki se seštejejo v 0.
trditev: UNI-ULFKKT-STATVAR/cenilke#prostostne
besedilo: »$\sum (x_i - c)^2$ najmanjša pri $c = \bar x$« -/
theorem prostostne (n : ℕ) (hn : 0 < n) (x : Fin n → ℝ) (c : ℝ) : ∑ i, (x i - pov x) ^ 2 ≤ ∑ i, (x i - c) ^ 2 :=
  (najmanjsa n hn x c).1
example := prostostne 2 (by norm_num) w13 0

/-- Porazdelitev največje številke in E(M).
trditev: UNI-ULFKKT-STATVAR/cenilke#tombola-izpeljava
besedilo: »Za tombolo: $P(M \le j) = \binom{j}{k}/\binom{N}{k}$, torej $P(M = j) = \binom{j-1}{k-1}/\binom{N}{k}$. Z identiteto $\sum_{j=k}^{N} j\binom{j-1}{k-1} = k\binom{N+1}{k+1}$ dobimo $E(M) = \frac{k(N+1)}{k+1}$.« -/
theorem tombola_izpeljava (N k : ℕ) (hk : 0 < k) (hkN : k ≤ N) :
    (∀ j ≤ N, (((izvl N k).filter fun s => naj s ≤ j).card : ℚ) / (izvl N k).card = j.choose k / N.choose k) ∧
    (∀ j, 0 < j → j ≤ N → (((izvl N k).filter fun s => naj s = j).card : ℚ) / (izvl N k).card =
      (j - 1).choose (k - 1) / N.choose k) ∧
    ∑ j ∈ Finset.Icc k N, j * (j - 1).choose (k - 1) = k * (N + 1).choose (k + 1) ∧ EM N k = k * (N + 1) / (k + 1) := by
  refine ⟨fun j hj => by rw [st_naj N k j hj, izvl_card], fun j h0 hj => ?_, ?_, EM_eq N k hkN⟩
  · obtain ⟨j, rfl⟩ := Nat.exists_eq_succ_of_ne_zero h0.ne'
    obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hk.ne'
    rw [izvl_card]
    congr 2
    have h1 := st_naj N (k + 1) (j + 1) hj
    have h2 := st_naj N (k + 1) j (by omega)
    have h3 : ((izvl N (k + 1)).filter fun s => naj s ≤ j + 1) =
        ((izvl N (k + 1)).filter fun s => naj s ≤ j) ∪ (izvl N (k + 1)).filter fun s => naj s = j + 1 := by
      rw [← Finset.filter_or]; exact Finset.filter_congr fun s _ => by omega
    rw [h3, Finset.card_union_of_disjoint (Finset.disjoint_filter.mpr fun s _ h4 h5 => by omega), h2, Nat.choose_succ_succ] at h1
    simp only [Nat.succ_eq_add_one, Nat.add_sub_cancel] at h1 ⊢
    omega
  · obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hk.ne'
    have h1 : ∀ j ∈ Finset.Icc (k + 1) N, j * (j - 1).choose (k + 1 - 1) = (k + 1) * j.choose (k + 1) := by
      intro j hj
      obtain ⟨j, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by have := (Finset.mem_Icc.mp hj).1; omega : j ≠ 0)
      have := Nat.add_one_mul_choose_eq j k
      simp only [Nat.succ_eq_add_one, Nat.add_sub_cancel]
      linarith
    rw [Finset.sum_congr rfl h1, ← Finset.mul_sum, Nat.sum_Icc_choose]
example := tombola_izpeljava 5 2 (by norm_num) (by norm_num)
example := (tombola_izpeljava 5 2 (by norm_num) (by norm_num)).1 3 (by norm_num)
example := (tombola_izpeljava 5 2 (by norm_num) (by norm_num)).2.1 3 (by norm_num) (by norm_num)

/-! ## Preveri se -/

/-- Kviz 2: delež zgrešenih strelov.
trditev: UNI-ULFKKT-STATVAR/cenilke#kviz-zgreseni
besedilo: »To je delež zgrešenih strelov, $6/24$. Verjetje za $p$ ima $p^{18}$, zato šteje zadetke.« -/
theorem kviz_zgreseni : (6 / 24 : ℝ) = 0.25 ∧ (24 - 18 : ℝ) = 6 ∧ ∀ p : ℝ, Pbin 24 p 18 = Nat.choose 24 18 * p ^ 18 * (1 - p) ^ 6 :=
  ⟨by norm_num, by norm_num, fun p => bin 24 18 p⟩

/-- Kviz 2: MLE.
trditev: UNI-ULFKKT-STATVAR/cenilke#kviz-delez
besedilo: »$\hat p = k/n = 18/24 = 0{,}75$.« -/
theorem kviz_delez : (18 / 24 : ℝ) = 0.75 ∧
    ∀ p : ℝ, 0 ≤ p → p ≤ 1 → p ^ 18 * (1 - p) ^ 6 ≤ (18 / 24 : ℝ) ^ 18 * (1 - 18 / 24) ^ 6 :=
  ⟨by norm_num, fun p h0 h1 => by exact_mod_cast max_delez 24 18 (by norm_num) (by norm_num) p h0 h1⟩
example := kviz_delez.2 0.5 (by norm_num) (by norm_num)

/-- Kviz 3: pristranskost gre proti 0.
trditev: UNI-ULFKKT-STATVAR/cenilke#kviz-pristranskost
besedilo: »$E(\hat{\sigma}^2) - \sigma^2 = -\sigma^2/n \to 0$, ko $n \to \infty$.« -/
theorem kviz_pristranskost {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (σ : ℝ) :
    (∀ (n : ℕ) (X : Fin n → Ω → ℝ) (μ : ℝ), 0 < n → Vzorec P X μ (σ ^ 2) →
      ∫ ω, SK (fun i => X i ω) / n ∂P - σ ^ 2 = -σ ^ 2 / n) ∧ Tendsto (fun n : ℕ => -σ ^ 2 / (n : ℝ)) atTop (𝓝 0) :=
  asimptoticno P σ
example := (kviz_pristranskost (mP 5) 1).1 5 _ 0 (by norm_num) (by rw [one_pow]; exact vP 5)

/-- Kviz 4: manjkajoči n.
trditev: UNI-ULFKKT-STATVAR/cenilke#kviz-manjka
besedilo: »V koraku 2 manjka $n$: $\prod e^{-\lambda} = e^{-n\lambda}$, zato $\ell = -n\lambda + \dots$ in $\hat\lambda = \bar x$.« -/
theorem kviz_manjka (n : ℕ) (x : Fin n → ℕ) (l : ℝ) (hl : 0 < l) : ∏ _i : Fin n, Real.exp (-l) = Real.exp (-(n * l)) ∧
    Real.log (∏ i, Real.exp (-l) * l ^ x i / (x i)!) =
      -(n * l) + (∑ i, (x i : ℝ)) * Real.log l - ∑ i, Real.log ((x i)! : ℝ) ∧
    (0 < n → 0 < ∑ i, (x i : ℝ) → ellP x l ≤ ellP x (pov fun i => (x i : ℝ))) :=
  ⟨by rw [Finset.prod_const, Finset.card_univ, Fintype.card_fin, ← Real.exp_nat_mul]; congr 1; ring, poisson_log n x l hl,
    fun hn hs => poisson_max n hn x hs l hl⟩
example := (kviz_manjka 2 w12 1.6 (by norm_num)).2.2 (by norm_num) (by norm_num [w12, Fin.sum_univ_succ])

/-- Kviz 5: maksimum na robu.
trditev: UNI-ULFKKT-STATVAR/cenilke#kviz-rob
besedilo: »Pri $\sum x_i = 0$ je $L(\lambda) = e^{-6\lambda}$, največja pri $\lambda = 0$.« -/
theorem kviz_rob (x : Fin 6 → ℕ) (hx : ∑ i, x i = 0) (l : ℝ) (hl : 0 ≤ l) :
    ∏ i, Real.exp (-l) * l ^ x i / (x i)! = Real.exp (-(6 * l)) ∧ Real.exp (-(6 * l)) ≤ Real.exp (-(6 * 0)) := by
  have h : ∀ i, x i = 0 := fun i => (Finset.sum_eq_zero_iff.mp hx) i (Finset.mem_univ i)
  refine ⟨?_, Real.exp_le_exp.mpr (by linarith)⟩
  simp only [h, pow_zero, Nat.factorial_zero, Nat.cast_one, div_one, mul_one]
  rw [Finset.prod_const, Finset.card_univ, Fintype.card_fin, ← Real.exp_nat_mul]; congr 1; ring
example := kviz_rob (fun _ => 0) (by simp) 1 (by norm_num)

end Evklid.Lekcije.UNI_ULFKKT_STATVAR.Cenilke
