/-
vir: content/lessons/UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala.md
sha256: 482da3f6b5503c2f954648ca4f58f834870367cf87035b202fa9936d16300f9a
Model: integral je Mathlibov ∫ x in a..b (za zvezne funkcije enak Riemannovemu; `RInt` je definicija z Riemannovimi vsotami, `riemann_zv` pove,
da je integral njena limita). Lik med grafoma je množica `Lik g f a b` v ravnini, telo vrtenine je `Vrt g f a b` ⊆ ℝ × ℂ (točka (x, z), |z| je
razdalja od osi x; polno telo ima g = 0), ploščina in prostornina sta Lebesgueovi meri. Dolžina loka je `Dolzina f a b L`: L je supremum dolžin
včrtanih lomljenk; dolžina poljubne krivulje γ v ravnini je `eVariationOn γ` (isti supremum razdalj zaporednih točk). Enote (cm) so izpuščene, zaokrožena števila so dokazana kot meje.
Ni v Leanu: zgodbe in slike (aplikacija, zvočnik, kovanci), navodila za postopek, tabela tankih rezin, sklepanje z neskončno majhnimi kosi dx
(namesto njega so dokazani izreki o meri, limiti vsot in supremumu), opombe o enotah.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULNTF_TMAT2.UporabaDolocenegaIntegrala

open Real Set Filter Topology MeasureTheory

/-- Riemannova integrabilnost: število I z lastnostjo iz definicije (delitev x₀ < … < xₙ, točke ξᵢ ∈ [xᵢ, xᵢ₊₁]). -/
def RInt (f : ℝ → ℝ) (a b I : ℝ) : Prop :=
  ∀ ε > 0, ∃ δ > 0, ∀ (n : ℕ) (x ξ : ℕ → ℝ), x 0 = a → x n = b → (∀ i < n, x i < x (i + 1)) →
    (∀ i < n, x (i + 1) - x i < δ) → (∀ i < n, ξ i ∈ Icc (x i) (x (i + 1))) →
    |∑ i ∈ Finset.range n, f (ξ i) * (x (i + 1) - x i) - I| < ε

/-! ## Orodja -/

/-- Newton-Leibniz.
pomozno -/
theorem nl {f F : ℝ → ℝ} (h : ∀ x, HasDerivAt F (f x) x) (hf : Continuous f) (a b : ℝ) : ∫ x in a..b, f x = F b - F a :=
  intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x _ => h x) (hf.intervalIntegrable a b)

/-- Integral polinoma do stopnje 5.
pomozno -/
theorem pl {f : ℝ → ℝ} {a b I : ℝ} (c0 c1 c2 c3 c4 c5 : ℝ) (h : ∀ x, f x = c0 + c1 * x + c2 * x ^ 2 + c3 * x ^ 3 + c4 * x ^ 4 + c5 * x ^ 5)
    (hI : I = c0 * (b - a) + c1 / 2 * (b ^ 2 - a ^ 2) + c2 / 3 * (b ^ 3 - a ^ 3) + c3 / 4 * (b ^ 4 - a ^ 4) + c4 / 5 * (b ^ 5 - a ^ 5) +
      c5 / 6 * (b ^ 6 - a ^ 6)) : ∫ x in a..b, f x = I := by
  rw [show f = _ from funext h, nl (F := fun x => c0 * x + c1 / 2 * x ^ 2 + c2 / 3 * x ^ 3 + c3 / 4 * x ^ 4 + c4 / 5 * x ^ 5 + c5 / 6 * x ^ 6)
    (fun x => ?_) (by fun_prop), hI]
  · ring
  · exact (((((((hasDerivAt_id' x).const_mul c0).add ((hasDerivAt_pow 2 x).const_mul (c1 / 2))).add ((hasDerivAt_pow 3 x).const_mul (c2 / 3))).add
      ((hasDerivAt_pow 4 x).const_mul (c3 / 4))).add ((hasDerivAt_pow 5 x).const_mul (c4 / 5))).add
      ((hasDerivAt_pow 6 x).const_mul (c5 / 6))).congr_deriv (by norm_num; ring)

/-- |a − b| < c iz mej.
pomozno -/
theorem meja {a b c : ℝ} (h₁ : b - c < a) (h₂ : a < b + c) : |a - b| < c := abs_lt.2 ⟨by linarith, by linarith⟩

/-- Območje med ploskvama nad kompaktno množico.
pomozno -/
theorem kompakt {X : Type*} [TopologicalSpace X] {D : Set X} (hD : IsCompact D) {g₁ g₂ : X → ℝ} (h₁ : ContinuousOn g₁ D) (h₂ : ContinuousOn g₂ D)
    (h : ∀ x ∈ D, g₁ x ≤ g₂ x) : IsCompact {p : X × ℝ | p.1 ∈ D ∧ g₁ p.1 ≤ p.2 ∧ p.2 ≤ g₂ p.1} := by
  have hc : ContinuousOn (fun p : X × ℝ => (p.1, g₁ p.1 + p.2 * (g₂ p.1 - g₁ p.1))) (D ×ˢ Icc (0 : ℝ) 1) := by
    have c1 : ContinuousOn (fun p : X × ℝ => g₁ p.1) (D ×ˢ Icc (0 : ℝ) 1) := h₁.comp continuousOn_fst fun p hp => hp.1
    have c2 : ContinuousOn (fun p : X × ℝ => g₂ p.1) (D ×ˢ Icc (0 : ℝ) 1) := h₂.comp continuousOn_fst fun p hp => hp.1
    exact continuousOn_fst.prodMk (c1.add (continuousOn_snd.mul (c2.sub c1)))
  convert (hD.prod isCompact_Icc).image_of_continuousOn hc using 1
  ext ⟨x, y⟩
  constructor
  · rintro ⟨hx, h3, h4⟩
    simp only at hx h3 h4
    rcases (h x hx).eq_or_lt with e | e
    · exact ⟨(x, 0), ⟨hx, by simp⟩, by simp; linarith⟩
    · refine ⟨(x, (y - g₁ x) / (g₂ x - g₁ x)), ⟨hx, div_nonneg (by linarith) (by linarith), (div_le_one (by linarith)).2 (by linarith)⟩, ?_⟩
      have : g₂ x - g₁ x ≠ 0 := by linarith
      simp only [div_mul_cancel₀ _ this, add_sub_cancel]
  · rintro ⟨⟨x', t⟩, ⟨hx, h3, h4⟩, e⟩
    simp only [Prod.mk.injEq] at e hx h3 h4
    obtain ⟨rfl, rfl⟩ := e
    have := h x' hx
    exact ⟨hx, by nlinarith, by nlinarith⟩

/-- Integral po območju med dvema ploskvama nad kompaktno množico D.
pomozno -/
theorem pas {X : Type*} [TopologicalSpace X] [T2Space X] [SecondCountableTopology X] [MeasureSpace X] [BorelSpace X]
    [IsFiniteMeasureOnCompacts (volume : Measure X)] [SFinite (volume : Measure X)] {D : Set X} (hD : IsCompact D) {g₁ g₂ : X → ℝ}
    (h₁ : ContinuousOn g₁ D) (h₂ : ContinuousOn g₂ D) (h : ∀ x ∈ D, g₁ x ≤ g₂ x) {f : X × ℝ → ℝ}
    (hf : ContinuousOn f {p : X × ℝ | p.1 ∈ D ∧ g₁ p.1 ≤ p.2 ∧ p.2 ≤ g₂ p.1}) :
    ∫ p in {p : X × ℝ | p.1 ∈ D ∧ g₁ p.1 ≤ p.2 ∧ p.2 ≤ g₂ p.1}, f p = ∫ x in D, ∫ y in g₁ x..g₂ x, f (x, y) := by
  have hK := kompakt hD h₁ h₂ h
  have hi : IntegrableOn f _ (volume : Measure (X × ℝ)) := hf.integrableOn_compact hK
  rw [← integral_indicator hK.measurableSet, ← integral_indicator hD.measurableSet, Measure.volume_eq_prod,
    integral_prod _ (hi.integrable_indicator hK.measurableSet)]
  refine integral_congr_ae (Eventually.of_forall fun x => ?_)
  by_cases hx : x ∈ D
  · simp only [indicator_of_mem hx]
    rw [intervalIntegral.integral_of_le (h x hx), ← integral_Icc_eq_integral_Ioc, ← integral_indicator measurableSet_Icc]
    refine integral_congr_ae (Eventually.of_forall fun y => ?_)
    simp only [indicator, mem_ofPred_eq, mem_Icc, hx, true_and]
  · simp only [indicator_of_notMem hx]
    refine integral_eq_zero_of_ae (Eventually.of_forall fun y => ?_)
    simp [indicator, hx]

/-- pomozno -/
theorem delitev_v {a b : ℝ} {n : ℕ} {x : ℕ → ℝ} (h0 : x 0 = a) (hn : x n = b) (hx : ∀ i < n, x i < x (i + 1)) :
    ∀ i ≤ n, a ≤ x i ∧ x i ≤ b := by
  have h1 : ∀ i ≤ n, a ≤ x i := by
    intro i
    induction i with
    | zero => intro _; exact h0.ge
    | succ k ih => intro hk; exact (ih (by omega)).trans (hx k (by omega)).le
  have h2 : ∀ j ≤ n, x (n - j) ≤ b := by
    intro j
    induction j with
    | zero => intro _; exact hn.le
    | succ k ih =>
      intro hk
      have := hx (n - (k + 1)) (by omega)
      rw [show n - (k + 1) + 1 = n - k by omega] at this
      exact this.le.trans (ih (by omega))
  intro i hi
  refine ⟨h1 i hi, ?_⟩
  have := h2 (n - i) (by omega)
  rwa [show n - (n - i) = i by omega] at this

/-- Riemannove vsote zvezne funkcije gredo proti integralu.
pomozno -/
theorem riemann_zv {f : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hf : ContinuousOn f (Icc a b)) :
    RInt f a b (∫ x in a..b, f x) := by
  intro ε hε
  have huc := isCompact_Icc.uniformContinuousOn_of_continuous hf
  rw [Metric.uniformContinuousOn_iff] at huc
  have hε' : 0 < ε / (2 * (b - a + 1)) := div_pos hε (by linarith)
  obtain ⟨δ, hδ, h⟩ := huc _ hε'
  refine ⟨δ, hδ, fun n x ξ h0 hn hx hd hξ => ?_⟩
  have hv := delitev_v h0 hn hx
  have hsub : ∀ i < n, Icc (x i) (x (i + 1)) ⊆ Icc a b := fun i hi =>
    Icc_subset_Icc (hv i hi.le).1 (hv (i + 1) hi).2
  have hint : ∀ i < n, IntervalIntegrable f volume (x i) (x (i + 1)) := fun i hi =>
    ((hf.mono (hsub i hi)).mono (by rw [uIcc_of_le (hx i hi).le])).intervalIntegrable
  have hsum := intervalIntegral.sum_integral_adjacent_intervals hint
  rw [h0, hn] at hsum
  rw [← hsum, ← Finset.sum_sub_distrib]
  have hterm : ∀ i ∈ Finset.range n, |f (ξ i) * (x (i + 1) - x i) - ∫ t in x i..x (i + 1), f t| ≤
      ε / (2 * (b - a + 1)) * (x (i + 1) - x i) := by
    intro i hi
    have hi := Finset.mem_range.mp hi
    have e : f (ξ i) * (x (i + 1) - x i) - ∫ t in x i..x (i + 1), f t = ∫ t in x i..x (i + 1), (f (ξ i) - f t) := by
      rw [intervalIntegral.integral_sub intervalIntegrable_const (hint i hi), intervalIntegral.integral_const,
        smul_eq_mul, mul_comm]
    rw [e, ← Real.norm_eq_abs]
    refine (intervalIntegral.norm_integral_le_of_norm_le_const fun t ht => ?_).trans
      (by rw [abs_of_pos (sub_pos.mpr (hx i hi))])
    rw [uIoc_of_le (hx i hi).le] at ht
    have ht' : t ∈ Icc (x i) (x (i + 1)) := Ioc_subset_Icc_self ht
    have := h (ξ i) (hsub i hi (hξ i hi)) t (hsub i hi ht') (by
      rw [Real.dist_eq]
      have h1 := hξ i hi
      have h2 := hd i hi
      rw [abs_lt]; constructor <;> linarith [h1.1, h1.2, ht'.1, ht'.2])
    rw [Real.dist_eq] at this
    exact this.le
  have htel : ∑ i ∈ Finset.range n, (x (i + 1) - x i) = b - a := by rw [Finset.sum_range_sub, h0, hn]
  calc _ ≤ ∑ i ∈ Finset.range n, |f (ξ i) * (x (i + 1) - x i) - ∫ t in x i..x (i + 1), f t| :=
        Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ i ∈ Finset.range n, ε / (2 * (b - a + 1)) * (x (i + 1) - x i) := Finset.sum_le_sum hterm
    _ = ε / (2 * (b - a + 1)) * (b - a) := by rw [← Finset.mul_sum, htel]
    _ < ε := by
      rw [div_mul_eq_mul_div, div_lt_iff₀ (by linarith)]
      nlinarith

/-- Enakomerna delitev: za vsak δ > 0 obstaja delitev [a, b], a < b, s koraki pod δ.
pomozno -/
theorem fina_delitev {a b δ : ℝ} (hab : a < b) (hδ : 0 < δ) : ∃ (n : ℕ) (x : ℕ → ℝ), x 0 = a ∧ x n = b ∧
    (∀ i < n, x i < x (i + 1)) ∧ (∀ i < n, x (i + 1) - x i < δ) ∧ ∀ i, x i = a + i * ((b - a) / n) := by
  obtain ⟨n, hn⟩ := exists_nat_gt ((b - a) / δ)
  have hba : 0 < b - a := sub_pos.mpr hab
  have hn0 : (0 : ℝ) < n := (div_pos hba hδ).trans hn
  have hs : 0 < (b - a) / n := div_pos hba hn0
  refine ⟨n, fun i => a + i * ((b - a) / n), by simp, by field_simp; ring, fun i _ => ?_, fun i _ => ?_, fun i => rfl⟩
  · push_cast; linarith
  · push_cast
    rw [div_lt_iff₀ hδ] at hn
    have : (b - a) / n < δ := by rw [div_lt_iff₀ hn0]; linarith
    linarith

/-- Lik med grafoma funkcij g (spodaj) in f (zgoraj) na [a, b]. -/
def Lik (g f : ℝ → ℝ) (a b : ℝ) : Set (ℝ × ℝ) := {p | p.1 ∈ Icc a b ∧ g p.1 ≤ p.2 ∧ p.2 ≤ f p.1}

/-- Telo, ki nastane z vrtenjem lika med g in f (0 ≤ g ≤ f) okoli osi x. -/
def Vrt (g f : ℝ → ℝ) (a b : ℝ) : Set (ℝ × ℂ) := {p | p.1 ∈ Icc a b ∧ g p.1 ≤ ‖p.2‖ ∧ ‖p.2‖ ≤ f p.1}

/-- Dolžina včrtane lomljenke s točkami (x i, f (x i)), i = 0, …, n. -/
noncomputable def Lom (f : ℝ → ℝ) (n : ℕ) (x : ℕ → ℝ) : ℝ := ∑ i ∈ Finset.range n, √((x (i + 1) - x i) ^ 2 + (f (x (i + 1)) - f (x i)) ^ 2)

/-- L je dolžina loka y = f(x) na [a, b]: supremum dolžin včrtanih lomljenk. -/
def Dolzina (f : ℝ → ℝ) (a b L : ℝ) : Prop :=
  IsLUB {s | ∃ (n : ℕ) (x : ℕ → ℝ), x 0 = a ∧ x n = b ∧ (∀ i < n, x i < x (i + 1)) ∧ s = Lom f n x} L

/-- Ploščina lika med grafoma.
pomozno -/
theorem lik_p {g f : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hg : ContinuousOn g (Icc a b)) (hf : ContinuousOn f (Icc a b)) (h : ∀ x ∈ Icc a b, g x ≤ f x) :
    volume.real (Lik g f a b) = ∫ x in a..b, (f x - g x) := by
  have := pas isCompact_Icc hg hf h (f := fun _ => 1) continuousOn_const
  rw [intervalIntegral.integral_of_le hab, ← integral_Icc_eq_integral_Ioc]
  simpa [Lik] using this

/-- Presek telesa pri x: kolobar.
pomozno -/
theorem presek_p {r R : ℝ} (h0 : 0 ≤ r) (h : r ≤ R) : volume.real {z : ℂ | r ≤ ‖z‖ ∧ ‖z‖ ≤ R} = π * (R ^ 2 - r ^ 2) := by
  have e : {z : ℂ | r ≤ ‖z‖ ∧ ‖z‖ ≤ R} = Metric.closedBall 0 R \ Metric.ball 0 r := by ext z; simp [and_comm]
  have b1 : volume.real (Metric.closedBall (0 : ℂ) R) = π * R ^ 2 := by
    rw [measureReal_def, Complex.volume_closedBall, ← ENNReal.ofReal_pow (h0.trans h)]; simp [mul_comm]; exact sq_nonneg R
  have b2 : volume.real (Metric.ball (0 : ℂ) r) = π * r ^ 2 := by
    rw [measureReal_def, Complex.volume_ball, ← ENNReal.ofReal_pow h0]; simp [mul_comm]; exact sq_nonneg r
  rw [e, measureReal_sdiff (Metric.ball_subset_closedBall.trans (Metric.closedBall_subset_closedBall h)) measurableSet_ball measure_closedBall_lt_top.ne, b1, b2]; ring

/-- Prostornina vrtenine.
pomozno -/
theorem vrt_p {g f : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hg : ContinuousOn g (Icc a b)) (hf : ContinuousOn f (Icc a b)) (h0 : ∀ x ∈ Icc a b, 0 ≤ g x)
    (h : ∀ x ∈ Icc a b, g x ≤ f x) : volume.real (Vrt g f a b) = π * ∫ x in a..b, (f x ^ 2 - g x ^ 2) := by
  obtain ⟨M, hM⟩ := isCompact_Icc.exists_bound_of_continuousOn hf
  have hG : Continuous fun x => g (projIcc a b hab x) := hg.comp_continuous (by fun_prop) fun x => (projIcc a b hab x).2
  have hF : Continuous fun x => f (projIcc a b hab x) := hf.comp_continuous (by fun_prop) fun x => (projIcc a b hab x).2
  have e : Vrt g f a b = {p : ℝ × ℂ | p.1 ∈ Icc a b} ∩ ({p | g (projIcc a b hab p.1) ≤ ‖p.2‖} ∩ {p | ‖p.2‖ ≤ f (projIcc a b hab p.1)}) := by
    ext p
    simp only [Vrt, mem_ofPred_eq, mem_inter_iff]
    refine and_congr_right fun hp => ?_
    rw [projIcc_of_mem hab hp]
  have hc : IsClosed (Vrt g f a b) := by
    rw [e]
    exact (isClosed_Icc.preimage continuous_fst).inter ((isClosed_le (hG.comp continuous_fst) continuous_snd.norm).inter
      (isClosed_le continuous_snd.norm (hF.comp continuous_fst)))
  have hk : IsCompact (Vrt g f a b) := (isCompact_Icc.prod (isCompact_closedBall (0 : ℂ) M)).of_isClosed_subset hc fun p hp =>
    ⟨hp.1, by have := hM p.1 hp.1; rw [mem_closedBall_zero_iff]; exact hp.2.2.trans ((le_abs_self _).trans this)⟩
  have hi : IntegrableOn (fun _ => (1 : ℝ)) (Vrt g f a b) (volume : Measure (ℝ × ℂ)) := continuousOn_const.integrableOn_compact hk
  have s1 : volume.real (Vrt g f a b) = ∫ _p in Vrt g f a b, (1 : ℝ) := by simp
  rw [s1, ← integral_indicator hc.measurableSet, Measure.volume_eq_prod, integral_prod _ (hi.integrable_indicator hc.measurableSet),
    intervalIntegral.integral_of_le hab, ← integral_Icc_eq_integral_Ioc, ← integral_const_mul, ← integral_indicator measurableSet_Icc]
  refine integral_congr_ae (Eventually.of_forall fun x => ?_)
  have hsl : IsClosed {z : ℂ | g x ≤ ‖z‖ ∧ ‖z‖ ≤ f x} := (isClosed_le continuous_const continuous_norm).inter (isClosed_le continuous_norm continuous_const)
  by_cases hx : x ∈ Icc a b
  · simp only [indicator_of_mem hx]
    rw [← presek_p (h0 x hx) (h x hx), show volume.real {z : ℂ | g x ≤ ‖z‖ ∧ ‖z‖ ≤ f x} = ∫ _z in {z : ℂ | g x ≤ ‖z‖ ∧ ‖z‖ ≤ f x}, (1 : ℝ) by simp,
      ← integral_indicator hsl.measurableSet]
    refine integral_congr_ae (Eventually.of_forall fun z => ?_)
    simp only [indicator, Vrt, mem_ofPred_eq, hx, true_and]
  · simp only [indicator_of_notMem hx]
    refine integral_eq_zero_of_ae (Eventually.of_forall fun y => ?_)
    exact indicator_of_notMem (fun h : (x, y) ∈ Vrt g f a b => hx h.1) _

/-- Polna vrtenina.
pomozno -/
theorem vrt_0 {f : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hf : ContinuousOn f (Icc a b)) (h : ∀ x ∈ Icc a b, 0 ≤ f x) :
    volume.real (Vrt 0 f a b) = π * ∫ x in a..b, f x ^ 2 := by
  rw [vrt_p hab (g := 0) continuousOn_const hf (fun _ _ => le_rfl) h]; simp

/-- Lagrangeev izrek na odseku lomljenke.
pomozno -/
theorem odsek_l {f f' : ℝ → ℝ} {u v : ℝ} (huv : u < v) (hf : ∀ x ∈ Icc u v, HasDerivAt f (f' x) x) :
    ∃ ξ ∈ Icc u v, f v - f u = f' ξ * (v - u) ∧ √((v - u) ^ 2 + (f v - f u) ^ 2) = √(1 + f' ξ ^ 2) * (v - u) := by
  obtain ⟨ξ, hξ, e⟩ := exists_hasDerivAt_eq_slope f f' huv (fun x hx => (hf x hx).continuousAt.continuousWithinAt) fun x hx => hf x (Ioo_subset_Icc_self hx)
  have hp : 0 < v - u := sub_pos.2 huv
  have e : f v - f u = f' ξ * (v - u) := by rw [e, div_mul_cancel₀ _ hp.ne']
  refine ⟨ξ, Ioo_subset_Icc_self hξ, e, ?_⟩
  rw [e, show (v - u) ^ 2 + (f' ξ * (v - u)) ^ 2 = (1 + f' ξ ^ 2) * (v - u) ^ 2 by ring, sqrt_mul (by positivity), sqrt_sq hp.le]

/-- Odsek je kvečjemu tako dolg kot integral.
pomozno -/
theorem odsek_i {f f' : ℝ → ℝ} {u v : ℝ} (huv : u ≤ v) (hf : ∀ x ∈ Icc u v, HasDerivAt f (f' x) x) (hc : ContinuousOn f' (Icc u v)) :
    √((v - u) ^ 2 + (f v - f u) ^ 2) ≤ ∫ x in u..v, √(1 + f' x ^ 2) := by
  have hF : ∀ x ∈ uIcc u v, HasDerivAt (fun x : ℝ => (x : ℂ) + (f x : ℂ) * Complex.I) (1 + (f' x : ℂ) * Complex.I) x := fun x hx => by
    rw [uIcc_of_le huv] at hx
    exact (((hasDerivAt_id' x).ofReal_comp).add ((hf x hx).ofReal_comp.mul_const Complex.I)).congr_deriv (by simp)
  have hi : IntervalIntegrable (fun x => 1 + (f' x : ℂ) * Complex.I) volume u v := by
    refine ContinuousOn.intervalIntegrable ?_
    rw [uIcc_of_le huv]
    exact continuousOn_const.add ((Complex.continuous_ofReal.comp_continuousOn hc).mul continuousOn_const)
  have h := intervalIntegral.norm_integral_le_integral_norm (f := fun x => 1 + (f' x : ℂ) * Complex.I) (μ := volume) huv
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hF hi,
    show ((v : ℂ) + (f v : ℂ) * Complex.I) - ((u : ℂ) + (f u : ℂ) * Complex.I) = ((v - u : ℝ) : ℂ) + ((f v - f u : ℝ) : ℂ) * Complex.I by push_cast; ring,
    Complex.norm_add_mul_I] at h
  refine h.trans_eq (intervalIntegral.integral_congr fun x _ => ?_)
  have := Complex.norm_add_mul_I 1 (f' x)
  simpa using this

/-- Integrand dolžine je zvezen.
pomozno -/
theorem kor_c {f' : ℝ → ℝ} {a b : ℝ} (hc : ContinuousOn f' (Icc a b)) : ContinuousOn (fun x => √(1 + f' x ^ 2)) (Icc a b) :=
  (continuousOn_const.add (hc.pow 2)).sqrt

/-- Vsaka lomljenka je Riemannova vsota.
pomozno -/
theorem lom_r {f f' : ℝ → ℝ} {a b : ℝ} (hf : ∀ x ∈ Icc a b, HasDerivAt f (f' x) x) {n : ℕ} {x : ℕ → ℝ} (h0 : x 0 = a) (hn : x n = b)
    (hx : ∀ i < n, x i < x (i + 1)) : ∃ ξ : ℕ → ℝ, (∀ i < n, ξ i ∈ Icc (x i) (x (i + 1)) ∧ f (x (i + 1)) - f (x i) = f' (ξ i) * (x (i + 1) - x i)) ∧
      Lom f n x = ∑ i ∈ Finset.range n, √(1 + f' (ξ i) ^ 2) * (x (i + 1) - x i) := by
  have hv := delitev_v h0 hn hx
  have key : ∀ i, ∃ ξ, i < n → ξ ∈ Icc (x i) (x (i + 1)) ∧ f (x (i + 1)) - f (x i) = f' ξ * (x (i + 1) - x i) ∧
      √((x (i + 1) - x i) ^ 2 + (f (x (i + 1)) - f (x i)) ^ 2) = √(1 + f' ξ ^ 2) * (x (i + 1) - x i) := fun i => by
    by_cases hi : i < n
    · obtain ⟨ξ, h1, h2, h3⟩ := odsek_l (hx i hi) (f := f) (f' := f') fun t ht => hf t ⟨(hv i hi.le).1.trans ht.1, ht.2.trans (hv (i + 1) hi).2⟩
      exact ⟨ξ, fun _ => ⟨h1, h2, h3⟩⟩
    · exact ⟨0, fun h => absurd h hi⟩
  choose ξ hξ using key
  exact ⟨ξ, fun i hi => ⟨(hξ i hi).1, (hξ i hi).2.1⟩, Finset.sum_congr rfl fun i hi => (hξ i (Finset.mem_range.1 hi)).2.2⟩

/-- Dolžina loka zvezno odvedljive funkcije.
pomozno -/
theorem lok_p {f f' : ℝ → ℝ} {a b : ℝ} (hab : a < b) (hf : ∀ x ∈ Icc a b, HasDerivAt f (f' x) x) (hc : ContinuousOn f' (Icc a b)) :
    Dolzina f a b (∫ x in a..b, √(1 + f' x ^ 2)) := by
  constructor
  · rintro _ ⟨n, x, h0, hn, hx, rfl⟩
    have hv := delitev_v h0 hn hx
    have hs : ∀ i < n, Icc (x i) (x (i + 1)) ⊆ Icc a b := fun i hi => Icc_subset_Icc (hv i hi.le).1 (hv (i + 1) hi).2
    have hsum := intervalIntegral.sum_integral_adjacent_intervals (f := fun x => √(1 + f' x ^ 2)) (μ := volume) (a := x) (n := n) fun i hi =>
      ((kor_c hc).mono (by rw [uIcc_of_le (hx i hi).le]; exact hs i hi)).intervalIntegrable
    rw [h0, hn] at hsum
    rw [← hsum]
    refine Finset.sum_le_sum fun i hi => ?_
    have hi := Finset.mem_range.1 hi
    exact odsek_i (hx i hi).le (fun t ht => hf t (hs i hi ht)) (hc.mono (hs i hi))
  · intro B hB
    refine le_of_forall_pos_lt_add fun ε hε => ?_
    obtain ⟨δ, hδ, H⟩ := riemann_zv hab.le (kor_c hc) ε hε
    obtain ⟨n, x, h0, hn, hx, hd, -⟩ := fina_delitev hab hδ
    obtain ⟨ξ, h1, h2⟩ := lom_r hf h0 hn hx
    have a1 := H n x ξ h0 hn hx hd fun i hi => (h1 i hi).1
    have a2 := hB ⟨n, x, h0, hn, hx, rfl⟩
    rw [← h2, abs_lt] at a1
    linarith [a1.1]

/-- Dolžina loka je najmanj tetiva in najmanj b − a.
pomozno -/
theorem lok_t {f f' : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hf : ∀ x ∈ Icc a b, HasDerivAt f (f' x) x) (hc : ContinuousOn f' (Icc a b)) :
    b - a ≤ ∫ x in a..b, √(1 + f' x ^ 2) ∧ √((b - a) ^ 2 + (f b - f a) ^ 2) ≤ ∫ x in a..b, √(1 + f' x ^ 2) :=
  ⟨(le_sqrt_of_sq_le (by nlinarith [sq_nonneg (f b - f a)])).trans (odsek_i hab hf hc), odsek_i hab hf hc⟩

/-- Integral polinoma do stopnje 5 kot vsota po delih s |·|: |c| meje.
pomozno -/
theorem abs_neg_int {f : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (h : ∀ x ∈ Icc a b, f x ≤ 0) : ∫ x in a..b, |f x| = |∫ x in a..b, f x| := by
  have e : ∫ x in a..b, |f x| = -∫ x in a..b, f x := by
    rw [← intervalIntegral.integral_neg]
    exact intervalIntegral.integral_congr fun x hx => abs_of_nonpos (h x (by rwa [uIcc_of_le hab] at hx))
  have p : 0 ≤ ∫ x in a..b, |f x| := intervalIntegral.integral_nonneg hab fun x _ => abs_nonneg _
  rw [abs_of_nonpos (by linarith), e]

/-- Integral |f| tam, kjer f ≥ 0.
pomozno -/
theorem abs_pos_int {f : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (h : ∀ x ∈ Icc a b, 0 ≤ f x) : ∫ x in a..b, |f x| = ∫ x in a..b, f x ∧
    ∫ x in a..b, |f x| = |∫ x in a..b, f x| := by
  have e : ∫ x in a..b, |f x| = ∫ x in a..b, f x := intervalIntegral.integral_congr fun x hx => abs_of_nonneg (h x (by rwa [uIcc_of_le hab] at hx))
  have p : 0 ≤ ∫ x in a..b, f x := intervalIntegral.integral_nonneg hab h
  exact ⟨e, by rw [e, abs_of_nonneg p]⟩

/-- Lik med grafom in osjo x: med min(f, 0) in max(f, 0).
pomozno -/
theorem lik_os {f : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hf : ContinuousOn f (Icc a b)) :
    volume.real (Lik (fun x => min (f x) 0) (fun x => max (f x) 0) a b) = ∫ x in a..b, |f x| := by
  rw [lik_p hab (by fun_prop) (by fun_prop) fun x _ => min_le_max]
  exact intervalIntegral.integral_congr fun x _ => by simp only [max_sub_min_eq_abs, zero_sub, abs_neg]

/-- Med zaporednima ničlama je f enakega predznaka.
pomozno -/
theorem med_niclama {f : ℝ → ℝ} {u v : ℝ} (h : u ≤ v) (hf : ContinuousOn f (Icc u v)) (h0 : ∀ t ∈ Ioo u v, f t ≠ 0) :
    ∫ x in u..v, |f x| = |∫ x in u..v, f x| := by
  rcases h.eq_or_lt with rfl | h'
  · simp
  have hc : closure (Ioo u v) = Icc u v := closure_Ioo h'.ne
  have hs : (∀ t ∈ Ioo u v, 0 ≤ f t) ∨ ∀ t ∈ Ioo u v, f t ≤ 0 := by
    by_contra! k
    obtain ⟨⟨p, hp, h1⟩, q, hq, h2⟩ := k
    obtain ⟨r, hr, e⟩ := isPreconnected_Ioo.intermediate_value hp hq (hf.mono Ioo_subset_Icc_self) ⟨h1.le, h2.le⟩
    exact h0 r hr e
  rcases hs with s | s
  · exact (abs_pos_int h fun x hx => le_on_closure s continuousOn_const (hc ▸ hf) (hc ▸ hx)).2
  · exact abs_neg_int h fun x hx => le_on_closure s (hc ▸ hf) continuousOn_const (hc ▸ hx)

/-- Tetiva je včrtana lomljenka z enim odsekom.
pomozno -/
theorem tetiva {f : ℝ → ℝ} {a b L : ℝ} (hab : a < b) (hL : Dolzina f a b L) : √((b - a) ^ 2 + (f b - f a) ^ 2) ≤ L :=
  hL.1 ⟨1, fun i => if i = 0 then a else b, by simp, by simp, by simpa using hab, by simp [Lom]⟩

/-! ## Razlaga -/

/-- ∫ sin na [0, π] in [π, 2π].
pomozno -/
theorem sin_i : ∫ x in 0..π, sin x = 2 ∧ ∫ x in π..2 * π, sin x = -2 ∧ ∫ x in 0..2 * π, sin x = 0 := by
  refine ⟨?_, ?_, ?_⟩ <;> rw [integral_sin] <;> norm_num

/-- Predznak sinusa.
pomozno -/
theorem sin_neg {x : ℝ} (h : x ∈ Icc π (2 * π)) : sin x ≤ 0 := by
  have := sin_nonneg_of_nonneg_of_le_pi (x := x - π) (by linarith [h.1]) (by linarith [h.2])
  rw [sin_sub_pi] at this
  linarith

/-- Integral sinusa na celi periodi.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#uvod
besedilo: »$\int_0^{2\pi} \sin x\,dx = 0$« -/
theorem uvod : ∫ x in 0..2 * π, sin x = 0 := sin_i.2.2

/-- Ploščina pod grafom.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#pod-grafom
besedilo: »če je $f(x) \ge 0$ na $[a, b]$, je« -/
theorem pod_grafom {f : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hf : ContinuousOn f (Icc a b)) (h : ∀ x ∈ Icc a b, 0 ≤ f x) :
    volume.real (Lik 0 f a b) = ∫ x in a..b, f x := by
  rw [lik_p hab (g := 0) continuousOn_const hf h]; simp

example := pod_grafom (f := fun x => x) zero_le_one (by fun_prop) fun _ h => h.1

/-- Ploščina med grafom, osjo x in navpičnicama.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#pod-grafom-lik
besedilo: »ploščina lika med grafom, osjo $x$ in navpičnicama $x = a$, $x = b$« -/
theorem pod_grafom_lik {f : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hf : ContinuousOn f (Icc a b)) (h : ∀ x ∈ Icc a b, 0 ≤ f x) :
    volume.real {p : ℝ × ℝ | p.1 ∈ Icc a b ∧ 0 ≤ p.2 ∧ p.2 ≤ f p.1} = ∫ x in a..b, f x := pod_grafom hab hf h

example := pod_grafom_lik (f := fun x => x) zero_le_one (by fun_prop) fun _ h => h.1

/-- Enačba ploščine pod grafom.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#pod-grafom-enacba
besedilo: »$$A = \int_a^b f(x)\,dx$$« -/
theorem pod_grafom_enacba {f : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hf : ContinuousOn f (Icc a b)) (h : ∀ x ∈ Icc a b, 0 ≤ f x) :
    volume.real (Lik 0 f a b) = ∫ x in a..b, f x := pod_grafom hab hf h

example := pod_grafom_enacba (f := fun x => x) zero_le_one (by fun_prop) fun _ h => h.1

/-- Hitro preverjanje.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#parabola-9
besedilo: »$\left[\frac{x^3}{3}\right]_0^3 = 9$« -/
theorem parabola_9 : volume.real (Lik 0 (fun x => x ^ 2) 0 3) = (3 : ℝ) ^ 3 / 3 - 0 ^ 3 / 3 ∧ (3 : ℝ) ^ 3 / 3 - 0 ^ 3 / 3 = 9 := by
  refine ⟨?_, by norm_num⟩
  rw [pod_grafom (by norm_num) (by fun_prop) fun x _ => sq_nonneg x]
  exact pl 0 0 1 0 0 0 (fun x => by ring) (by norm_num)

/-- Integral pod osjo je negativen; sinus.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#sinus
besedilo: »Integral tak kos šteje z minusom. Pri sinusu je $\int_0^{\pi} \sin x\,dx = 2$ in $\int_{\pi}^{2\pi} \sin x\,dx = -2$. Vsota je $0$, ker se kosa izničita« -/
theorem sinus : (∀ (f : ℝ → ℝ) (a b : ℝ), a ≤ b → (∀ x ∈ Icc a b, f x ≤ 0) → ∫ x in a..b, f x = -∫ x in a..b, |f x|) ∧
    ∫ x in 0..π, sin x = 2 ∧ ∫ x in π..2 * π, sin x = -2 ∧ (2 : ℝ) + -2 = 0 ∧
    ∫ x in 0..2 * π, sin x = (∫ x in 0..π, sin x) + ∫ x in π..2 * π, sin x := by
  refine ⟨fun f a b hab h => ?_, sin_i.1, sin_i.2.1, by norm_num, by rw [sin_i.1, sin_i.2.1, sin_i.2.2]; norm_num⟩
  rw [← intervalIntegral.integral_neg]
  exact intervalIntegral.integral_congr fun x hx => by
    rw [uIcc_of_le hab] at hx
    simp only [abs_of_nonpos (h x hx), neg_neg]

example := sinus.1 (fun _ => -1) 0 1 zero_le_one fun _ _ => by norm_num

/-- Ploščina med grafom in osjo x (lik med min(f, 0) in max(f, 0)).
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#absolutna-enacba
besedilo: »$$A = \int_a^b |f(x)|\,dx.$$« -/
theorem absolutna_enacba {f : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hf : ContinuousOn f (Icc a b)) :
    volume.real (Lik (fun x => min (f x) 0) (fun x => max (f x) 0) a b) = ∫ x in a..b, |f x| := lik_os hab hf

example := absolutna_enacba (f := fun x => x) zero_le_one (by fun_prop)

/-- Ploščina pri sinusu.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#sinus-ploscina
besedilo: »Za sinus: $A = 2 + |-2| = 4$« -/
theorem sinus_ploscina : volume.real (Lik (fun x => min (sin x) 0) (fun x => max (sin x) 0) 0 (2 * π)) = 2 + |-2| ∧ (2 : ℝ) + |-2| = 4 := by
  refine ⟨?_, by norm_num⟩
  have p := pi_pos
  have i : ∀ a b, IntervalIntegrable (fun x => |sin x|) volume a b := fun a b => (by fun_prop : Continuous fun x => |sin x|).intervalIntegrable a b
  rw [lik_os (by linarith) (by fun_prop), ← intervalIntegral.integral_add_adjacent_intervals (i 0 π) (i π _),
    (abs_pos_int p.le fun x h => sin_nonneg_of_nonneg_of_le_pi h.1 h.2).1, abs_neg_int (by linarith) (fun x h => sin_neg h), sin_i.1, sin_i.2.1]

/-- Dva dela z znanima predznakoma.
pomozno -/
theorem po_dva {f : ℝ → ℝ} {a c b : ℝ} (h1 : a ≤ c) (h2 : c ≤ b) (hf : ContinuousOn f (Icc a b))
    (s1 : (∀ x ∈ Icc a c, 0 ≤ f x) ∨ ∀ x ∈ Icc a c, f x ≤ 0) (s2 : (∀ x ∈ Icc c b, 0 ≤ f x) ∨ ∀ x ∈ Icc c b, f x ≤ 0) :
    ∫ x in a..b, |f x| = |∫ x in a..c, f x| + |∫ x in c..b, f x| := by
  have k : ∀ {u v : ℝ}, u ≤ v → ((∀ x ∈ Icc u v, 0 ≤ f x) ∨ ∀ x ∈ Icc u v, f x ≤ 0) → ∫ x in u..v, |f x| = |∫ x in u..v, f x| := fun h s =>
    s.elim (fun s => (abs_pos_int h s).2) fun s => abs_neg_int h s
  have i1 : IntervalIntegrable (fun x => |f x|) volume a c := (hf.abs.mono (by rw [uIcc_of_le h1]; exact Icc_subset_Icc_right h2)).intervalIntegrable
  have i2 : IntervalIntegrable (fun x => |f x|) volume c b := (hf.abs.mono (by rw [uIcc_of_le h2]; exact Icc_subset_Icc_left h1)).intervalIntegrable
  rw [← intervalIntegral.integral_add_adjacent_intervals i1 i2, k h1 s1, k h2 s2]

/-- Ploščina po delih: x₀ ≤ x₁ ≤ … ≤ xₙ so meji in vse ničle vmes (med zaporednima točkama f nima ničle).
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#po-delih
besedilo: »izračunaš $\int_a^b |f(x)|\,dx$ po delih med ničlami« -/
theorem po_delih {f : ℝ → ℝ} (n : ℕ) (x : ℕ → ℝ) (hx : Monotone x) (hf : ContinuousOn f (Icc (x 0) (x n)))
    (h0 : ∀ i < n, ∀ t ∈ Ioo (x i) (x (i + 1)), f t ≠ 0) :
    ∫ t in x 0..x n, |f t| = ∑ i ∈ Finset.range n, |∫ t in x i..x (i + 1), f t| := by
  have hs : ∀ i < n, Icc (x i) (x (i + 1)) ⊆ Icc (x 0) (x n) := fun i hi => Icc_subset_Icc (hx (Nat.zero_le i)) (hx hi)
  rw [← intervalIntegral.sum_integral_adjacent_intervals fun i hi =>
    ((hf.mono (hs i hi)).abs.mono (by rw [uIcc_of_le (hx i.le_succ)])).intervalIntegrable]
  exact Finset.sum_congr rfl fun i hi => med_niclama (hx i.le_succ) (hf.mono (hs i (Finset.mem_range.1 hi))) (h0 i (Finset.mem_range.1 hi))

/-- pomozno -/
theorem zgled_nicle : ∀ i < 2, ∀ t ∈ Ioo ((i : ℕ) - 1 : ℝ) (((i + 1 : ℕ) : ℝ) - 1), t ≠ 0 := by
  intro i hi t ht
  interval_cases i <;> norm_num at ht
  · exact ht.2.ne
  · exact ht.1.ne'

example := po_delih (f := fun x => x) 2 (fun i => (i : ℝ) - 1) (fun i j h => by simpa using h) (by fun_prop) zgled_nicle

/-- Kubična parabola na [−1, 1].
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#kub
besedilo: »Integral je $0$, ker je $x^3$ liha funkcija in se kosa levo in desno od $0$ izničita. Ploščina pa je $2 \cdot \int_0^1 x^3\,dx = 2 \cdot \frac{1}{4} = \frac{1}{2}$.« -/
theorem kub : ∫ x in (-1 : ℝ)..1, x ^ 3 = 0 ∧ (∀ x : ℝ, (-x) ^ 3 = -x ^ 3) ∧ ∫ x in (-1 : ℝ)..0, x ^ 3 = -∫ x in (0 : ℝ)..1, x ^ 3 ∧
    volume.real (Lik (fun x => min (x ^ 3) 0) (fun x => max (x ^ 3) 0) (-1) 1) = 2 * ∫ x in (0 : ℝ)..1, x ^ 3 ∧
    2 * ∫ x in (0 : ℝ)..1, x ^ 3 = 2 * (1 / 4) ∧ (2 : ℝ) * (1 / 4) = 1 / 2 := by
  have a : ∫ x in (0 : ℝ)..1, x ^ 3 = 1 / 4 := pl 0 0 0 1 0 0 (fun x => by ring) (by norm_num)
  have b : ∫ x in (-1 : ℝ)..0, x ^ 3 = -(1 / 4) := pl 0 0 0 1 0 0 (fun x => by ring) (by norm_num)
  refine ⟨pl 0 0 0 1 0 0 (fun x => by ring) (by norm_num), fun x => by ring, by rw [a, b], ?_, by rw [a], by norm_num⟩
  rw [lik_os (by norm_num) (by fun_prop), po_dva (c := 0) (by norm_num) (by norm_num) (by fun_prop)
    (Or.inr fun x h => by nlinarith [h.2, sq_nonneg x, mul_nonneg (sq_nonneg x) (neg_nonneg.2 h.2)]) (Or.inl fun x h => pow_nonneg h.1 3), a, b]
  norm_num

/-- Ploščina med krivuljama.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#med-krivuljama
besedilo: »Naj bo na $[a, b]$ graf $f$ nad grafom $g$. Trak ima zdaj višino $f(x) - g(x)$, zato« -/
theorem med_krivuljama {g f : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hg : ContinuousOn g (Icc a b)) (hf : ContinuousOn f (Icc a b)) (h : ∀ x ∈ Icc a b, g x ≤ f x) :
    volume.real (Lik g f a b) = ∫ x in a..b, (f x - g x) ∧ ∀ x ∈ Icc a b, volume.real {y | (x, y) ∈ Lik g f a b} = f x - g x := by
  refine ⟨lik_p hab hg hf h, fun x hx => ?_⟩
  rw [show {y | (x, y) ∈ Lik g f a b} = Icc (g x) (f x) by ext y; exact ⟨fun h => h.2, fun h => ⟨hx, h⟩⟩, Real.volume_real_Icc_of_le (h x hx)]

example := med_krivuljama (g := fun _ => 0) (f := fun x => x) zero_le_one (by fun_prop) (by fun_prop) fun _ h => h.1

/-- Enačba ploščine med krivuljama.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#med-enacba
besedilo: »$$A = \int_a^b \big(f(x) - g(x)\big)\,dx.$$« -/
theorem med_enacba {g f : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hg : ContinuousOn g (Icc a b)) (hf : ContinuousOn f (Icc a b)) (h : ∀ x ∈ Icc a b, g x ≤ f x) :
    volume.real (Lik g f a b) = ∫ x in a..b, (f x - g x) := lik_p hab hg hf h

example := med_enacba (g := fun _ => 0) (f := fun x => x) zero_le_one (by fun_prop) (by fun_prop) fun _ h => h.1

/-- Lega glede na os x ni pomembna: lika z enako razliko mej f − g imata enako ploščino (tudi če ju navpično premaknemo za različno pri vsakem x).
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#lega
besedilo: »Lega glede na os $x$ tu ni pomembna, šteje samo razlika.« -/
theorem lega {g₁ f₁ g₂ f₂ : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hg₁ : ContinuousOn g₁ (Icc a b)) (hf₁ : ContinuousOn f₁ (Icc a b))
    (hg₂ : ContinuousOn g₂ (Icc a b)) (hf₂ : ContinuousOn f₂ (Icc a b)) (h : ∀ x ∈ Icc a b, g₁ x ≤ f₁ x)
    (e : ∀ x ∈ Icc a b, f₁ x - g₁ x = f₂ x - g₂ x) : volume.real (Lik g₁ f₁ a b) = volume.real (Lik g₂ f₂ a b) := by
  rw [lik_p hab hg₁ hf₁ h, lik_p hab hg₂ hf₂ fun x hx => by linarith [h x hx, e x hx]]
  exact intervalIntegral.integral_congr fun x hx => e x (by rwa [uIcc_of_le hab] at hx)

example := lega (g₁ := fun _ => 0) (f₁ := fun x => x) (g₂ := fun x => x ^ 2 - 5) (f₂ := fun x => x ^ 2 + x - 5) zero_le_one (by fun_prop) (by fun_prop) (by fun_prop)
  (by fun_prop) (fun _ h => h.1) fun x _ => by ring

/-- Hitro preverjanje: x in x² na [0, 1].
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#sestina
besedilo: »$\frac{1}{2} - \frac{1}{3} = \frac{1}{6}$; zgoraj je $y = x$.)« -/
theorem sestina : volume.real (Lik (fun x => x ^ 2) (fun x => x) 0 1) = 1 / 2 - 1 / 3 ∧ (1 : ℝ) / 2 - 1 / 3 = 1 / 6 ∧ ∀ x ∈ Icc (0 : ℝ) 1, x ^ 2 ≤ x := by
  have h : ∀ x ∈ Icc (0 : ℝ) 1, x ^ 2 ≤ x := fun x h => by nlinarith [h.1, h.2]
  refine ⟨?_, by norm_num, h⟩
  rw [lik_p zero_le_one (by fun_prop) (by fun_prop) h]
  exact pl 0 1 (-1) 0 0 0 (fun x => by ring) (by norm_num)

example := sestina.2.2 0 ⟨le_rfl, zero_le_one⟩

/-- Konstanta.
pomozno -/
theorem konst (c a b : ℝ) : ∫ _x in a..b, c = (b - a) * c := by simp

/-- Prostornina vrtenine.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#vrtenina
besedilo: »$$V = \pi \int_a^b f(x)^2\,dx.$$« -/
theorem vrtenina {f : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hf : ContinuousOn f (Icc a b)) (h : ∀ x ∈ Icc a b, 0 ≤ f x) :
    volume.real (Vrt 0 f a b) = π * ∫ x in a..b, f x ^ 2 := vrt_0 hab hf h

example := vrtenina (f := fun x => x) zero_le_one (by fun_prop) fun _ h => h.1

/-- Ploščica je valj s polmerom f(x) = r in debelino d.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#ploscica
besedilo: »Ploščica pri $x$ je valj s polmerom $f(x)$ in debelino $dx$, zato ima prostornino $\pi f(x)^2\,dx$« -/
theorem ploscica {r d : ℝ} (hr : 0 ≤ r) (hd : 0 ≤ d) (x : ℝ) : volume.real (Vrt 0 (fun _ => r) x (x + d)) = π * r ^ 2 * d := by
  rw [vrt_0 (by linarith) continuousOn_const fun _ _ => hr, konst]; ring

example := ploscica zero_le_one zero_le_one 0

/-- Ploščina kolobarja.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#kolobar
besedilo: »Če je telo votlo in je notranja stena opisana z $g$ ($0 \le g \le f$), je ploščica obroč, njena ploščina pa $\pi(f^2 - g^2)$:« -/
theorem kolobar {g f : ℝ → ℝ} {a b x : ℝ} (hx : x ∈ Icc a b) (h0 : 0 ≤ g x) (h : g x ≤ f x) :
    volume.real {z : ℂ | (x, z) ∈ Vrt g f a b} = π * (f x ^ 2 - g x ^ 2) := by
  rw [← presek_p h0 h]
  congr 1; ext z; simp only [Vrt, mem_ofPred_eq, hx, true_and]

example := kolobar (g := fun _ => 0) (f := fun _ => 1) (a := 0) (b := 1) (x := 0) ⟨le_rfl, zero_le_one⟩ le_rfl zero_le_one

/-- Votla vrtenina.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#votla
besedilo: »$$V = \pi \int_a^b \big(f(x)^2 - g(x)^2\big)\,dx.$$« -/
theorem votla {g f : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hg : ContinuousOn g (Icc a b)) (hf : ContinuousOn f (Icc a b)) (h0 : ∀ x ∈ Icc a b, 0 ≤ g x)
    (h : ∀ x ∈ Icc a b, g x ≤ f x) : volume.real (Vrt g f a b) = π * ∫ x in a..b, (f x ^ 2 - g x ^ 2) := vrt_p hab hg hf h0 h

example := votla (g := fun _ => 1) (f := fun _ => 2) zero_le_one (by fun_prop) (by fun_prop) (fun _ _ => zero_le_one) fun _ _ => one_le_two

/-- Valj.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#valj
besedilo: »$\pi r^2 h$, prostornina valja.)« -/
theorem valj {r h : ℝ} (hr : 0 ≤ r) (hh : 0 ≤ h) : volume.real (Vrt 0 (fun _ => r) 0 h) = π * r ^ 2 * h := by
  rw [vrt_0 hh continuousOn_const fun _ _ => hr, konst]; ring

example := valj zero_le_one zero_le_one

/-- Podvojen profil.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#podvojen
besedilo: »Ploščina se podvoji, prostornina pa poveča štirikrat.« -/
theorem podvojen {f : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hf : ContinuousOn f (Icc a b)) (h : ∀ x ∈ Icc a b, 0 ≤ f x) :
    volume.real (Lik 0 (fun x => 2 * f x) a b) = 2 * volume.real (Lik 0 f a b) ∧ volume.real (Vrt 0 (fun x => 2 * f x) a b) = 4 * volume.real (Vrt 0 f a b) := by
  have h2 : ∀ x ∈ Icc a b, 0 ≤ 2 * f x := fun x hx => by linarith [h x hx]
  rw [pod_grafom hab hf h, pod_grafom hab (by fun_prop) h2, vrt_0 hab hf h, vrt_0 hab (by fun_prop) h2, intervalIntegral.integral_const_mul]
  simp only [mul_pow, intervalIntegral.integral_const_mul]
  exact ⟨trivial, by ring⟩

example := podvojen (f := fun x => x) zero_le_one (by fun_prop) fun _ h => h.1

/-- Hipotenuza trikotnika s katetama dx in f'(x) dx.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#hipotenuza
besedilo: »$$\sqrt{dx^2 + \big(f'(x)\,dx\big)^2} = \sqrt{1 + f'(x)^2}\,dx.$$« -/
theorem hipotenuza {dx : ℝ} (h : 0 ≤ dx) (k : ℝ) : √(dx ^ 2 + (k * dx) ^ 2) = √(1 + k ^ 2) * dx := by
  rw [show dx ^ 2 + (k * dx) ^ 2 = (1 + k ^ 2) * dx ^ 2 by ring, sqrt_mul (by positivity), sqrt_sq h]

example := hipotenuza zero_le_one 1

/-- Dolžina loka (supremum včrtanih lomljenk) za zvezno odvedljivo f.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#dolzina-loka
besedilo: »$$L = \int_a^b \sqrt{1 + f'(x)^2}\,dx.$$« -/
theorem dolzina_loka {f f' : ℝ → ℝ} {a b : ℝ} (hab : a < b) (hf : ∀ x ∈ Icc a b, HasDerivAt f (f' x) x) (hc : ContinuousOn f' (Icc a b)) :
    Dolzina f a b (∫ x in a..b, √(1 + f' x ^ 2)) := lok_p hab hf hc

example := dolzina_loka (f := fun x => x) (f' := fun _ => 1) zero_lt_one (fun x _ => hasDerivAt_id' x) continuousOn_const

/-- Dolžina je določena z naklonom: navpični premik je ne spremeni.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#naklon
besedilo: »V formuli je odvod $f'$, ne $f$, ker dolžino določa naklon, ne višina.« -/
theorem naklon (f : ℝ → ℝ) (a b c L : ℝ) : Dolzina (fun x => f x + c) a b L ↔ Dolzina f a b L := by
  simp only [Dolzina, Lom, add_sub_add_right_eq_sub]

/-- Dolžina premice y = kx + n.
pomozno -/
theorem premica {a b : ℝ} (hab : a < b) (k n : ℝ) : Dolzina (fun x => k * x + n) a b ((b - a) * √(1 + k ^ 2)) := by
  have := lok_p (f := fun x => k * x + n) (f' := fun _ => k) hab (fun x _ => (((hasDerivAt_id' x).const_mul k).add_const n).congr_deriv (by ring)) continuousOn_const
  rwa [konst] at this

/-- Hitro preverjanje.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#tri-stiri-pet
besedilo: »$4 \cdot \sqrt{1 + \frac{9}{16}} = 4 \cdot \frac{5}{4} = 5$, kar je hipotenuza trikotnika $3$–$4$–$5$« -/
theorem tri_stiri_pet : Dolzina (fun x => 3 / 4 * x) 0 4 (4 * √(1 + 9 / 16)) ∧ 4 * √(1 + 9 / 16) = 4 * (5 / 4) ∧ (4 : ℝ) * (5 / 4) = 5 ∧
    √((3 : ℝ) ^ 2 + 4 ^ 2) = 5 := by
  have := premica (a := 0) (b := 4) (by norm_num) (3 / 4) 0
  simp only [add_zero, sub_zero] at this
  refine ⟨by convert this using 3; norm_num, ?_, by norm_num, by rw [sqrt_eq_iff_mul_self_eq] <;> norm_num⟩
  rw [show (1 + 9 / 16 : ℝ) = (5 / 4) ^ 2 by norm_num, sqrt_sq (by norm_num)]

/-! ## Primeri -/

/-- Formula za ploščino.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#p1-formula
besedilo: »$A = \displaystyle\int_a^b \big(f(x) - g(x)\big)\,dx$, kjer je $f$ zgoraj« -/
theorem p1_formula {g f : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hg : ContinuousOn g (Icc a b)) (hf : ContinuousOn f (Icc a b)) (h : ∀ x ∈ Icc a b, g x ≤ f x) :
    volume.real (Lik g f a b) = ∫ x in a..b, (f x - g x) := lik_p hab hg hf h

example := p1_formula (g := fun _ => 0) (f := fun x => x) zero_le_one (by fun_prop) (by fun_prop) fun _ h => h.1

/-- Presečišči.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#p1-1
besedilo: »Presečišči: $x^2 = 2x \Rightarrow x(x - 2) = 0$, torej $a = 0$, $b = 2$.« -/
theorem p1_1 (x : ℝ) : (x ^ 2 = 2 * x ↔ x * (x - 2) = 0) ∧ (x * (x - 2) = 0 ↔ x = 0 ∨ x = 2) :=
  ⟨by constructor <;> intro h <;> linarith, by rw [mul_eq_zero, sub_eq_zero]⟩

/-- Katera je zgoraj.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#p1-2
besedilo: »Katera je zgoraj: pri $x = 1$ je $2x = 2$ in $x^2 = 1$, zato je premica nad parabolo.« -/
theorem p1_2 : (2 : ℝ) * 1 = 2 ∧ (1 : ℝ) ^ 2 = 1 ∧ ∀ x ∈ Icc (0 : ℝ) 2, x ^ 2 ≤ 2 * x := ⟨by norm_num, by norm_num, fun x h => by nlinarith [h.1, h.2]⟩

example := p1_2.2.2 0 ⟨le_rfl, zero_le_two⟩

/-- Ploščina.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#p1-3
besedilo: »$A = \int_0^2 (2x - x^2)\,dx = \left[x^2 - \frac{x^3}{3}\right]_0^2 = 4 - \frac{8}{3} = \frac{4}{3}$.« -/
theorem p1_3 : volume.real (Lik (fun x => x ^ 2) (fun x => 2 * x) 0 2) = ∫ x in (0 : ℝ)..2, (2 * x - x ^ 2) ∧
    ∫ x in (0 : ℝ)..2, (2 * x - x ^ 2) = ((2 : ℝ) ^ 2 - 2 ^ 3 / 3) - (0 ^ 2 - 0 ^ 3 / 3) ∧ ((2 : ℝ) ^ 2 - 2 ^ 3 / 3) - (0 ^ 2 - 0 ^ 3 / 3) = 4 - 8 / 3 ∧
    (4 : ℝ) - 8 / 3 = 4 / 3 :=
  ⟨lik_p zero_le_two (by fun_prop) (by fun_prop) p1_2.2.2, pl 0 2 (-1) 0 0 0 (fun x => by ring) (by norm_num), by norm_num, by norm_num⟩

/-- Lik brez navedbe meja: vse točke med krivuljama.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#p1-4
besedilo: »Odgovor: ikona ima ploščino $\frac{4}{3}\,\mathrm{cm^2} \approx 1{,}33\,\mathrm{cm^2}$.« -/
theorem p1_4 : volume.real {p : ℝ × ℝ | p.1 ^ 2 ≤ p.2 ∧ p.2 ≤ 2 * p.1} = 4 / 3 ∧ |(4 : ℝ) / 3 - 1.33| < 0.005 := by
  refine ⟨?_, by norm_num [abs_lt]⟩
  rw [show {p : ℝ × ℝ | p.1 ^ 2 ≤ p.2 ∧ p.2 ≤ 2 * p.1} = Lik (fun x => x ^ 2) (fun x => 2 * x) 0 2 by
    ext p
    refine ⟨fun h => ⟨?_, h⟩, fun h => h.2⟩
    have a := h.1.trans h.2
    constructor <;> nlinarith]
  exact p1_3.1.trans (p1_3.2.1.trans (p1_3.2.2.1.trans p1_3.2.2.2))

/-- Formula za prostornino.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#p2-formula
besedilo: »$V = \pi \displaystyle\int_a^b f(x)^2\,dx$« -/
theorem p2_formula {f : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hf : ContinuousOn f (Icc a b)) (h : ∀ x ∈ Icc a b, 0 ≤ f x) :
    volume.real (Vrt 0 f a b) = π * ∫ x in a..b, f x ^ 2 := vrt_0 hab hf h

example := p2_formula (f := fun x => x) zero_le_one (by fun_prop) fun _ h => h.1

/-- Kvadrat profila.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#p2-1
besedilo: »Kvadriramo profil: $f(x)^2 = (\sqrt{x})^2 = x$« -/
theorem p2_1 {x : ℝ} (h : x ∈ Icc (0 : ℝ) 4) : √x ^ 2 = x := sq_sqrt h.1

example := p2_1 (x := 0) ⟨le_rfl, by norm_num⟩

/-- Prostornina.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#p2-2
besedilo: »$V = \pi \int_0^4 x\,dx = \pi \left[\frac{x^2}{2}\right]_0^4 = 8\pi$.« -/
theorem p2_2 : volume.real (Vrt 0 sqrt 0 4) = π * ∫ x in (0 : ℝ)..4, x ∧ π * ∫ x in (0 : ℝ)..4, x = π * (4 ^ 2 / 2 - 0 ^ 2 / 2) ∧
    π * (4 ^ 2 / 2 - 0 ^ 2 / 2) = 8 * π := by
  refine ⟨?_, by rw [integral_id]; ring, by ring⟩
  rw [vrt_0 (by norm_num) (by fun_prop) fun x _ => sqrt_nonneg x]
  congr 1
  refine intervalIntegral.integral_congr fun x hx => ?_
  rw [uIcc_of_le (by norm_num)] at hx
  exact sq_sqrt hx.1

/-- Številsko.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#p2-3
besedilo: »Številsko: $8\pi \approx 25{,}13$.« -/
theorem p2_3 : |8 * π - 25.13| < 0.005 := meja (by linarith [pi_gt_d4]) (by linarith [pi_lt_d4])

/-- Odgovor.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#p2-4
besedilo: »Odgovor: ohišje ima prostornino $8\pi\,\mathrm{cm^3} \approx 25{,}1\,\mathrm{cm^3}$.« -/
theorem p2_4 : volume.real (Vrt 0 sqrt 0 4) = 8 * π ∧ |8 * π - 25.1| < 0.05 :=
  ⟨p2_2.1.trans (p2_2.2.1.trans p2_2.2.2), meja (by linarith [pi_gt_d4]) (by linarith [pi_lt_d4])⟩

/-- Formula za dolžino loka.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#p3-formula
besedilo: »$L = \displaystyle\int_a^b \sqrt{1 + f'(x)^2}\,dx$« -/
theorem p3_formula {f f' : ℝ → ℝ} {a b : ℝ} (hab : a < b) (hf : ∀ x ∈ Icc a b, HasDerivAt f (f' x) x) (hc : ContinuousOn f' (Icc a b)) :
    Dolzina f a b (∫ x in a..b, √(1 + f' x ^ 2)) := lok_p hab hf hc

example := p3_formula (f := fun x => x) (f' := fun _ => 1) zero_lt_one (fun x _ => hasDerivAt_id' x) continuousOn_const

/-- Odvod.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#p3-1
besedilo: »Odvod: $f'(x) = \frac{2}{3} \cdot \frac{3}{2} x^{1/2} = \sqrt{x}$, zato $1 + f'(x)^2 = 1 + x$.« -/
theorem p3_1 {x : ℝ} (h : 0 ≤ x) : HasDerivAt (fun x : ℝ => 2 / 3 * x ^ (3 / 2 : ℝ)) (2 / 3 * (3 / 2) * x ^ (1 / 2 : ℝ)) x ∧
    2 / 3 * (3 / 2) * x ^ (1 / 2 : ℝ) = √x ∧ 1 + √x ^ 2 = 1 + x := by
  refine ⟨((hasDerivAt_rpow_const (Or.inr (by norm_num : (1 : ℝ) ≤ 3 / 2))).const_mul (2 / 3 : ℝ)).congr_deriv ?_, by rw [← sqrt_eq_rpow]; ring, by rw [sq_sqrt h]⟩
  rw [show (3 / 2 - 1 : ℝ) = 1 / 2 by norm_num]; ring

example := p3_1 zero_le_one

/-- Dolžina do točke b.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#p3-2
besedilo: »Dolžina do točke $b$: $L(b) = \int_0^b \sqrt{1 + x}\,dx = \frac{2}{3}\left[(1 + x)^{3/2}\right]_0^b = \frac{2}{3}\left((1 + b)^{3/2} - 1\right)$.« -/
theorem p3_2 {b : ℝ} (h : 0 < b) : Dolzina (fun x : ℝ => 2 / 3 * x ^ (3 / 2 : ℝ)) 0 b (∫ x in 0..b, √(1 + x)) ∧
    ∫ x in 0..b, √(1 + x) = 2 / 3 * ((1 + b) ^ (3 / 2 : ℝ) - (1 + 0) ^ (3 / 2 : ℝ)) ∧
    2 / 3 * ((1 + b) ^ (3 / 2 : ℝ) - (1 + 0) ^ (3 / 2 : ℝ)) = 2 / 3 * ((1 + b) ^ (3 / 2 : ℝ) - 1) := by
  refine ⟨?_, ?_, by simp⟩
  · have := lok_p h (f := fun x : ℝ => 2 / 3 * x ^ (3 / 2 : ℝ)) (f' := sqrt) (fun x hx => (p3_1 hx.1).1.congr_deriv (p3_1 hx.1).2.1) (by fun_prop)
    convert this using 1
    refine intervalIntegral.integral_congr fun x hx => ?_
    rw [uIcc_of_le h.le] at hx
    simp only [sq_sqrt hx.1]
  · rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (f := fun x => 2 / 3 * (1 + x) ^ (3 / 2 : ℝ)) (fun x _ => ?_) ((by fun_prop : Continuous fun x => √(1 + x)).intervalIntegrable _ _)]
    · ring
    · refine ((((hasDerivAt_id' x).const_add 1).rpow_const (Or.inr (by norm_num : (1 : ℝ) ≤ 3 / 2))).const_mul (2 / 3 : ℝ)).congr_deriv ?_
      rw [show (3 / 2 - 1 : ℝ) = 1 / 2 by norm_num, sqrt_eq_rpow]; ring

example := p3_2 one_pos

/-- Enačba za b.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#p3-3
besedilo: »Enačba $\frac{2}{3}\left((1 + b)^{3/2} - 1\right) = \frac{14}{3}$ da $(1 + b)^{3/2} = 8$.« -/
theorem p3_3 (b : ℝ) : 2 / 3 * ((1 + b) ^ (3 / 2 : ℝ) - 1) = 14 / 3 ↔ (1 + b) ^ (3 / 2 : ℝ) = 8 := by constructor <;> intro h <;> linarith

/-- Rešitev enačbe.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#p3-4
besedilo: »Potenciramo na $\frac{2}{3}$: $1 + b = 8^{2/3} = 4$, torej $b = 3$.« -/
theorem p3_4 {b : ℝ} (h : 0 ≤ b) : ((1 + b) ^ (3 / 2 : ℝ) = 8 ↔ 1 + b = 8 ^ (2 / 3 : ℝ)) ∧ (8 : ℝ) ^ (2 / 3 : ℝ) = 4 ∧ (1 + b = 4 ↔ b = 3) := by
  refine ⟨?_, ?_, by constructor <;> intro h <;> linarith⟩
  · rw [show (2 / 3 : ℝ) = (3 / 2)⁻¹ by norm_num, eq_rpow_inv (by linarith) (by norm_num) (by norm_num)]
  · rw [show (8 : ℝ) = 2 ^ (3 : ℝ) by norm_num, ← rpow_mul (by norm_num)]; norm_num

example := p3_4 zero_le_one

/-- Preizkus s tetivo.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#p3-5
besedilo: »ravna daljica od $(0, 0)$ do $(3, 2\sqrt{3})$ meri $\sqrt{21} \approx 4{,}58$, kar je malo manj od $\frac{14}{3} \approx 4{,}67$. Lok je res nekoliko daljši od tetive.« -/
theorem p3_5 : 2 / 3 * (3 : ℝ) ^ (3 / 2 : ℝ) = 2 * √3 ∧ √((3 - 0) ^ 2 + (2 * √3 - 0) ^ 2) = √21 ∧ |√21 - 4.58| < 0.005 ∧ |(14 : ℝ) / 3 - 4.67| < 0.005 ∧ √21 < 14 / 3 := by
  have h : √3 ^ 2 = 3 := sq_sqrt (by norm_num)
  refine ⟨?_, by congr 1; ring_nf; rw [h]; norm_num, meja ?_ ?_, by norm_num [abs_lt], ?_⟩
  · rw [show (3 / 2 : ℝ) = 1 + 1 / 2 by norm_num, rpow_add (by norm_num), rpow_one, ← sqrt_eq_rpow]; ring
  · exact lt_sqrt_of_sq_lt (by norm_num)
  · exact (sqrt_lt' (by norm_num)).2 (by norm_num)
  · exact (sqrt_lt' (by norm_num)).2 (by norm_num)

/-- Odgovor: trak dolžine 14/3 seže natanko do b = 3.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#p3-6
besedilo: »Odgovor: trak seže do $x = 3\,\mathrm{cm}$.« -/
theorem p3_6 {b : ℝ} (h : 0 < b) : Dolzina (fun x : ℝ => 2 / 3 * x ^ (3 / 2 : ℝ)) 0 b (14 / 3) ↔ b = 3 := by
  have d := (p3_2 h).1
  rw [(p3_2 h).2.1, (p3_2 h).2.2] at d
  have e : Dolzina (fun x : ℝ => 2 / 3 * x ^ (3 / 2 : ℝ)) 0 b (14 / 3) ↔ 2 / 3 * ((1 + b) ^ (3 / 2 : ℝ) - 1) = 14 / 3 :=
    ⟨fun q => d.unique q, fun q => q ▸ d⟩
  rw [e, p3_3, (p3_4 h.le).1, (p3_4 h.le).2.1, (p3_4 h.le).2.2]

example := p3_6 one_pos

/-- Formula z absolutno vrednostjo.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#p4-formula
besedilo: »$A = \displaystyle\int_a^b |f(x)|\,dx$« -/
theorem p4_formula {f : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hf : ContinuousOn f (Icc a b)) :
    volume.real (Lik (fun x => min (f x) 0) (fun x => max (f x) 0) a b) = ∫ x in a..b, |f x| := lik_os hab hf

example := p4_formula (f := fun x => x) zero_le_one (by fun_prop)

/-- Ničle.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#p4-1
besedilo: »Ničle: $x^3 - 4x = x(x - 2)(x + 2) = 0$, torej $x = -2$, $0$, $2$.« -/
theorem p4_1 (x : ℝ) : x ^ 3 - 4 * x = x * (x - 2) * (x + 2) ∧ (x * (x - 2) * (x + 2) = 0 ↔ x = -2 ∨ x = 0 ∨ x = 2) := by
  refine ⟨by ring, ?_⟩
  rw [mul_eq_zero, mul_eq_zero, sub_eq_zero, add_eq_zero_iff_eq_neg]; tauto

/-- Levi kos.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#p4-2
besedilo: »Na $[-2, 0]$: $\int_{-2}^{0} (x^3 - 4x)\,dx = \left[\frac{x^4}{4} - 2x^2\right]_{-2}^{0} = 0 - (4 - 8) = 4$.« -/
theorem p4_2 : ∫ x in (-2 : ℝ)..0, (x ^ 3 - 4 * x) = ((0 : ℝ) ^ 4 / 4 - 2 * 0 ^ 2) - ((-2) ^ 4 / 4 - 2 * (-2) ^ 2) ∧
    ((0 : ℝ) ^ 4 / 4 - 2 * 0 ^ 2) - ((-2) ^ 4 / 4 - 2 * (-2) ^ 2) = 0 - (4 - 8) ∧ (0 : ℝ) - (4 - 8) = 4 :=
  ⟨pl 0 (-4) 0 1 0 0 (fun x => by ring) (by norm_num), by norm_num, by norm_num⟩

/-- Desni kos in ploščina.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#p4-3
besedilo: »$\int_0^2 (x^3 - 4x)\,dx = (4 - 8) - 0 = -4$, graf je tam pod osjo. Ploščina je $A = 4 + |-4| = 8$. Integral čez cel interval bi dal $0$« -/
theorem p4_3 : ∫ x in (0 : ℝ)..2, (x ^ 3 - 4 * x) = (4 - 8) - 0 ∧ ((4 : ℝ) - 8) - 0 = -4 ∧ (∀ x ∈ Icc (0 : ℝ) 2, x ^ 3 - 4 * x ≤ 0) ∧
    volume.real (Lik (fun x => min (x ^ 3 - 4 * x) 0) (fun x => max (x ^ 3 - 4 * x) 0) (-2) 2) = 4 + |-4| ∧ (4 : ℝ) + |-4| = 8 ∧
    ∫ x in (-2 : ℝ)..2, (x ^ 3 - 4 * x) = 0 := by
  have a : ∫ x in (0 : ℝ)..2, (x ^ 3 - 4 * x) = (4 - 8) - 0 := pl 0 (-4) 0 1 0 0 (fun x => by ring) (by norm_num)
  have n : ∀ x ∈ Icc (0 : ℝ) 2, x ^ 3 - 4 * x ≤ 0 := fun x h => by
    have := mul_nonneg (mul_nonneg h.1 (sub_nonneg.2 h.2)) (by linarith [h.1] : 0 ≤ x + 2)
    nlinarith
  have p : ∀ x ∈ Icc (-2 : ℝ) 0, 0 ≤ x ^ 3 - 4 * x := fun x h => by
    have := mul_nonneg (mul_nonneg (neg_nonneg.2 h.2) (by linarith [h.2] : 0 ≤ 2 - x)) (by linarith [h.1] : 0 ≤ x + 2)
    nlinarith
  refine ⟨a, by norm_num, n, ?_, by norm_num, pl 0 (-4) 0 1 0 0 (fun x => by ring) (by norm_num)⟩
  rw [lik_os (by norm_num) (by fun_prop), po_dva (c := 0) (by norm_num) (by norm_num) (by fun_prop) (Or.inl p) (Or.inr n), a, p4_2.1]
  norm_num

example := p4_3.2.2.1 0 ⟨le_rfl, zero_le_two⟩

/-! ## Pogoste napake in povzetek -/

/-- Integral je ploščina nad osjo minus ploščina pod osjo.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#napaka-integral
besedilo: »Kosi pod osjo se štejejo negativno in odštejejo od kosov nad osjo.« -/
theorem napaka_integral {f : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hf : ContinuousOn f (Icc a b)) :
    ∫ x in a..b, f x = volume.real (Lik (fun _ => 0) (fun x => max (f x) 0) a b) - volume.real (Lik (fun x => min (f x) 0) (fun _ => 0) a b) := by
  have h1 : ContinuousOn (fun x => max (f x) 0) (Icc a b) := hf.sup continuousOn_const
  have h2 : ContinuousOn (fun x => min (f x) 0) (Icc a b) := hf.inf continuousOn_const
  rw [lik_p hab continuousOn_const h1 fun x _ => le_max_right _ _, lik_p hab h2 continuousOn_const fun x _ => min_le_right _ _,
    ← intervalIntegral.integral_sub]
  · exact intervalIntegral.integral_congr fun x _ => by have := max_add_min (f x) 0; linarith
  · exact ((h1.sub continuousOn_const).mono (by rw [uIcc_of_le hab])).intervalIntegrable
  · exact ((continuousOn_const.sub h2).mono (by rw [uIcc_of_le hab])).intervalIntegrable

example := napaka_integral (f := fun x => -x) (a := -1) (b := 2) (by norm_num) (by fun_prop)

/-- Spodnja minus zgornja da nasprotno vrednost ploščine.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#napaka-vrstni-red
besedilo: »Kdor računa $\int (g - f)\,dx$, dobi negativno »ploščino«« -/
theorem napaka_vrstni_red {g f : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hg : ContinuousOn g (Icc a b)) (hf : ContinuousOn f (Icc a b)) (h : ∀ x ∈ Icc a b, g x ≤ f x) :
    ∫ x in a..b, (g x - f x) = -volume.real (Lik g f a b) ∧ ∫ x in a..b, (g x - f x) ≤ 0 := by
  have e : ∫ x in a..b, (g x - f x) = -volume.real (Lik g f a b) := by
    rw [lik_p hab hg hf h, ← intervalIntegral.integral_neg]
    exact intervalIntegral.integral_congr fun x _ => by ring
  exact ⟨e, by rw [e]; exact neg_nonpos.2 measureReal_nonneg⟩

example := napaka_vrstni_red (g := fun _ => 0) (f := fun x => x) zero_le_one (by fun_prop) (by fun_prop) fun _ h => h.1

/-- Pozabljen kvadrat, protiprimer f = 3 na [0, 2].
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#napaka-kvadrat
besedilo: »$V = \pi \int f\,dx$ je napačno, ker je presek krog s ploščino $\pi f^2$. Prav tako je narobe $\pi \left(\int f\,dx\right)^2$: kvadriramo funkcijo, ne integrala.« -/
theorem napaka_kvadrat : (∀ r : ℝ, 0 ≤ r → volume.real (Metric.closedBall (0 : ℂ) r) = π * r ^ 2) ∧ volume.real (Vrt 0 (fun _ => 3) 0 2) = 18 * π ∧
    π * ∫ _x in (0 : ℝ)..2, (3 : ℝ) = 6 * π ∧ π * (∫ _x in (0 : ℝ)..2, (3 : ℝ)) ^ 2 = 36 * π ∧ 18 * π ≠ 6 * π ∧ 18 * π ≠ 36 * π := by
  have p := pi_pos
  refine ⟨fun r h => ?_, by rw [valj (by norm_num) (by norm_num)]; ring, by rw [konst]; ring, by rw [konst]; ring, by linarith, by linarith⟩
  have := presek_p le_rfl h
  simpa [Metric.closedBall] using this

example := napaka_kvadrat.1 1 zero_le_one

/-- Kolobar ni kvadrat razlike.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#napaka-obroc
besedilo: »ploščina obroča ni $\pi(f - g)^2$. Prav je $\pi(f^2 - g^2)$: velik krog minus luknja.« -/
theorem napaka_obroc {r R : ℝ} (h0 : 0 < r) (h : r < R) : volume.real {z : ℂ | r ≤ ‖z‖ ∧ ‖z‖ ≤ R} = π * (R ^ 2 - r ^ 2) ∧
    π * (R ^ 2 - r ^ 2) = π * R ^ 2 - π * r ^ 2 ∧ π * (R - r) ^ 2 < π * (R ^ 2 - r ^ 2) :=
  ⟨presek_p h0.le h.le, by ring, mul_lt_mul_of_pos_left (by nlinarith) pi_pos⟩

example := napaka_obroc one_pos one_lt_two

/-- f namesto f'.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#napaka-odvod
besedilo: »Vodoravna premica $y = 5$ ima na $[0, 1]$ dolžino $1$, ne $\sqrt{26}$.« -/
theorem napaka_odvod : Dolzina (fun _ => 5) 0 1 1 ∧ ∫ _x in (0 : ℝ)..1, √(1 + (5 : ℝ) ^ 2) = √26 ∧ √26 ≠ 1 := by
  refine ⟨by simpa using premica zero_lt_one 0 5, by rw [konst]; norm_num, fun h => ?_⟩
  have := sq_sqrt (by norm_num : (0 : ℝ) ≤ 26)
  rw [h] at this; norm_num at this

/-- Povzetek: ploščina.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#povzetek-ploscina
besedilo: »Ploščina med $f$ (zgoraj) in $g$ (spodaj) na $[a, b]$: $A = \int_a^b (f - g)\,dx$« -/
theorem povzetek_ploscina {g f : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hg : ContinuousOn g (Icc a b)) (hf : ContinuousOn f (Icc a b)) (h : ∀ x ∈ Icc a b, g x ≤ f x) :
    volume.real (Lik g f a b) = ∫ x in a..b, (f x - g x) := lik_p hab hg hf h

example := povzetek_ploscina (g := fun _ => 0) (f := fun x => x) zero_le_one (by fun_prop) (by fun_prop) fun _ h => h.1

/-- Povzetek: ploščina med grafom in osjo ter računanje po delih; x₀ ≤ … ≤ xₙ so meji in vse ničle vmes.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#povzetek-absolutna
besedilo: »ploščina je $\int_a^b |f|\,dx$, računamo po delih med ničlami.« -/
theorem povzetek_absolutna {f : ℝ → ℝ} (n : ℕ) (x : ℕ → ℝ) (hx : Monotone x) (hf : ContinuousOn f (Icc (x 0) (x n)))
    (h0 : ∀ i < n, ∀ t ∈ Ioo (x i) (x (i + 1)), f t ≠ 0) :
    volume.real (Lik (fun t => min (f t) 0) (fun t => max (f t) 0) (x 0) (x n)) = ∫ t in x 0..x n, |f t| ∧
    ∫ t in x 0..x n, |f t| = ∑ i ∈ Finset.range n, |∫ t in x i..x (i + 1), f t| := ⟨lik_os (hx (Nat.zero_le n)) hf, po_delih n x hx hf h0⟩

example := povzetek_absolutna (f := fun x => x) 2 (fun i => (i : ℝ) - 1) (fun i j h => by simpa using h) (by fun_prop) zgled_nicle

/-- Povzetek: vrtenina.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#povzetek-vrtenina
besedilo: »Vrtenina okoli osi $x$: $V = \pi \int_a^b f^2\,dx$, votla: $V = \pi \int_a^b (f^2 - g^2)\,dx$.« -/
theorem povzetek_vrtenina {g f : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hg : ContinuousOn g (Icc a b)) (hf : ContinuousOn f (Icc a b)) (h0 : ∀ x ∈ Icc a b, 0 ≤ g x)
    (h : ∀ x ∈ Icc a b, g x ≤ f x) : volume.real (Vrt 0 f a b) = π * ∫ x in a..b, f x ^ 2 ∧ volume.real (Vrt g f a b) = π * ∫ x in a..b, (f x ^ 2 - g x ^ 2) :=
  ⟨vrt_0 hab hf fun x hx => (h0 x hx).trans (h x hx), vrt_p hab hg hf h0 h⟩

example := povzetek_vrtenina (g := fun _ => 1) (f := fun _ => 2) zero_le_one (by fun_prop) (by fun_prop) (fun _ _ => zero_le_one) fun _ _ => one_le_two

/-- Povzetek: dolžina loka (f zvezno odvedljiva); lok katerekoli funkcije, ki ima dolžino, je vsaj tako dolg kot tetiva.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#povzetek-lok
besedilo: »Dolžina loka: $L = \int_a^b \sqrt{1 + f'^2}\,dx$; lok je vedno vsaj tako dolg kot tetiva.« -/
theorem povzetek_lok {f f' : ℝ → ℝ} {a b : ℝ} (hab : a < b) (hf : ∀ x ∈ Icc a b, HasDerivAt f (f' x) x) (hc : ContinuousOn f' (Icc a b)) :
    Dolzina f a b (∫ x in a..b, √(1 + f' x ^ 2)) ∧ √((b - a) ^ 2 + (f b - f a) ^ 2) ≤ ∫ x in a..b, √(1 + f' x ^ 2) ∧
    ∀ (g : ℝ → ℝ) (u v L : ℝ), u < v → Dolzina g u v L → √((v - u) ^ 2 + (g v - g u) ^ 2) ≤ L :=
  ⟨lok_p hab hf hc, (lok_t hab.le hf hc).2, fun _ _ _ _ h hL => tetiva h hL⟩

example := povzetek_lok (f := fun x => x) (f' := fun _ => 1) zero_lt_one (fun x _ => hasDerivAt_id' x) continuousOn_const

/-- Ploščina med grafoma zveznih funkcij.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#izpit-ploscina
besedilo: »ploščino med grafoma zveznih funkcij $f \ge g$ na $[a, b]$ in razlago z navpičnimi trakovi višine $f - g$« -/
theorem izpit_ploscina {g f : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hg : ContinuousOn g (Icc a b)) (hf : ContinuousOn f (Icc a b)) (h : ∀ x ∈ Icc a b, g x ≤ f x) :
    volume.real (Lik g f a b) = ∫ x in a..b, (f x - g x) ∧ ∀ x ∈ Icc a b, volume.real {y | (x, y) ∈ Lik g f a b} = f x - g x := med_krivuljama hab hg hf h

example := izpit_ploscina (g := fun _ => 0) (f := fun x => x) zero_le_one (by fun_prop) (by fun_prop) fun _ h => h.1

/-- Vrtenina: prostornina je integral ploščin rezin.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#izpit-vrtenina
besedilo: »formule $V = \pi \int_a^b f(x)^2\,dx$ z rezinami in formulo za votlo telo s pogojem $0 \le g \le f$« -/
theorem izpit_vrtenina {g f : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hg : ContinuousOn g (Icc a b)) (hf : ContinuousOn f (Icc a b)) (h0 : ∀ x ∈ Icc a b, 0 ≤ g x)
    (h : ∀ x ∈ Icc a b, g x ≤ f x) : volume.real (Vrt 0 f a b) = π * ∫ x in a..b, f x ^ 2 ∧
      volume.real (Vrt g f a b) = ∫ x in a..b, volume.real {z : ℂ | (x, z) ∈ Vrt g f a b} ∧ volume.real (Vrt g f a b) = π * ∫ x in a..b, (f x ^ 2 - g x ^ 2) := by
  refine ⟨vrt_0 hab hf fun x hx => (h0 x hx).trans (h x hx), ?_, vrt_p hab hg hf h0 h⟩
  rw [vrt_p hab hg hf h0 h, ← intervalIntegral.integral_const_mul]
  refine intervalIntegral.integral_congr fun x hx => ?_
  rw [uIcc_of_le hab] at hx
  exact (kolobar hx (h0 x hx) (h x hx)).symm

example := izpit_vrtenina (g := fun _ => 1) (f := fun _ => 2) zero_le_one (by fun_prop) (by fun_prop) (fun _ _ => zero_le_one) fun _ _ => one_le_two

/-- Dolžina loka s pogojem zvezne odvedljivosti; odsek po Pitagorovem izreku.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#izpit-lok
besedilo: »formule $L = \int_a^b \sqrt{1 + f'(x)^2}\,dx$ s Pitagorovim izrekom in pogoj, da je $f$ zvezno odvedljiva« -/
theorem izpit_lok {f f' : ℝ → ℝ} {a b : ℝ} (hab : a < b) (hf : ∀ x ∈ Icc a b, HasDerivAt f (f' x) x) (hc : ContinuousOn f' (Icc a b)) :
    Dolzina f a b (∫ x in a..b, √(1 + f' x ^ 2)) ∧ ∀ u v, dist (WithLp.toLp 2 (u, f u)) (WithLp.toLp 2 (v, f v)) = √((v - u) ^ 2 + (f v - f u) ^ 2) := by
  refine ⟨lok_p hab hf hc, fun u v => ?_⟩
  rw [WithLp.prod_dist_eq_of_L2]
  simp only [Real.dist_eq, sq_abs]
  change √((u - v) ^ 2 + (f u - f v) ^ 2) = _
  congr 1; ring

example := izpit_lok (f := fun x => x) (f' := fun _ => 1) zero_lt_one (fun x _ => hasDerivAt_id' x) continuousOn_const

/-- Lok in tetiva za vsako funkcijo, ki ima dolžino loka (odvedljivost ni potrebna).
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#izpit-tetiva
besedilo: »da je lok vsaj tako dolg kot tetiva in da je $L \ge b - a$.« -/
theorem izpit_tetiva {f : ℝ → ℝ} {a b L : ℝ} (hab : a < b) (hL : Dolzina f a b L) : √((b - a) ^ 2 + (f b - f a) ^ 2) ≤ L ∧ b - a ≤ L :=
  ⟨tetiva hab hL, (le_sqrt_of_sq_le (by nlinarith [sq_nonneg (f b - f a)])).trans (tetiva hab hL)⟩

example := izpit_tetiva (f := fun x => x) zero_lt_one (lok_p zero_lt_one (fun x _ => hasDerivAt_id' x) continuousOn_const)

/-! ## Naloga 1 -/

/-- Presečišči.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#n1-1
besedilo: »Presečišči: $x^2 + 1 = x + 3 \Rightarrow x^2 - x - 2 = (x - 2)(x + 1) = 0$, torej $a = -1$, $b = 2$.« -/
theorem n1_1 (x : ℝ) : (x ^ 2 + 1 = x + 3 ↔ x ^ 2 - x - 2 = 0) ∧ x ^ 2 - x - 2 = (x - 2) * (x + 1) ∧ ((x - 2) * (x + 1) = 0 ↔ x = 2 ∨ x = -1) :=
  ⟨by constructor <;> intro h <;> linarith, by ring, by rw [mul_eq_zero, sub_eq_zero, add_eq_zero_iff_eq_neg]⟩

/-- Lega in pozitivnost.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#n1-2
besedilo: »Katera je zgoraj: pri $x = 0$ je $x + 3 = 3$ in $x^2 + 1 = 1$, zato je premica nad parabolo. Na $[-1, 2]$ sta obe funkciji pozitivni, torej velja $0 \le g \le f$ za $f(x) = x + 3$, $g(x) = x^2 + 1$.« -/
theorem n1_2 : (0 : ℝ) + 3 = 3 ∧ (0 : ℝ) ^ 2 + 1 = 1 ∧ ∀ x ∈ Icc (-1 : ℝ) 2, 0 < x ^ 2 + 1 ∧ 0 < x + 3 ∧ x ^ 2 + 1 ≤ x + 3 :=
  ⟨by norm_num, by norm_num, fun x h => ⟨by positivity, by linarith [h.1], by nlinarith [h.1, h.2]⟩⟩

example := n1_2.2.2 0 ⟨by norm_num, zero_le_two⟩

/-- Ploščina.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#n1-3
besedilo: »Ploščina: $A = \int_{-1}^{2} (x + 2 - x^2)\,dx = \left[\frac{x^2}{2} + 2x - \frac{x^3}{3}\right]_{-1}^{2} = \frac{10}{3} - \left(-\frac{7}{6}\right) = \frac{9}{2}$.« -/
theorem n1_3 : volume.real (Lik (fun x => x ^ 2 + 1) (fun x => x + 3) (-1) 2) = ∫ x in (-1 : ℝ)..2, (x + 2 - x ^ 2) ∧
    ∫ x in (-1 : ℝ)..2, (x + 2 - x ^ 2) = ((2 : ℝ) ^ 2 / 2 + 2 * 2 - 2 ^ 3 / 3) - ((-1) ^ 2 / 2 + 2 * (-1) - (-1) ^ 3 / 3) ∧
    ((2 : ℝ) ^ 2 / 2 + 2 * 2 - 2 ^ 3 / 3) - ((-1) ^ 2 / 2 + 2 * (-1) - (-1) ^ 3 / 3) = 10 / 3 - (-(7 / 6)) ∧ (10 : ℝ) / 3 - (-(7 / 6)) = 9 / 2 := by
  refine ⟨?_, pl 2 1 (-1) 0 0 0 (fun x => by ring) (by norm_num), by norm_num, by norm_num⟩
  rw [lik_p (by norm_num) (by fun_prop) (by fun_prop) fun x h => (n1_2.2.2 x h).2.2]
  exact intervalIntegral.integral_congr fun x _ => by ring

/-- Razlika kvadratov.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#n1-4
besedilo: »Razlika kvadratov: $f^2 - g^2 = (x^2 + 6x + 9) - (x^4 + 2x^2 + 1) = -x^4 - x^2 + 6x + 8$.« -/
theorem n1_4 (x : ℝ) : (x + 3) ^ 2 - (x ^ 2 + 1) ^ 2 = (x ^ 2 + 6 * x + 9) - (x ^ 4 + 2 * x ^ 2 + 1) ∧
    (x ^ 2 + 6 * x + 9) - (x ^ 4 + 2 * x ^ 2 + 1) = -x ^ 4 - x ^ 2 + 6 * x + 8 := ⟨by ring, by ring⟩

/-- Integral.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#n1-5
besedilo: »Integral: $\int_{-1}^{2} (-x^4 - x^2 + 6x + 8)\,dx = \left[-\frac{x^5}{5} - \frac{x^3}{3} + 3x^2 + 8x\right]_{-1}^{2} = \frac{284}{15} - \left(-\frac{67}{15}\right) = \frac{117}{5}$.« -/
theorem n1_5 : ∫ x in (-1 : ℝ)..2, (-x ^ 4 - x ^ 2 + 6 * x + 8) =
      (-(2 : ℝ) ^ 5 / 5 - 2 ^ 3 / 3 + 3 * 2 ^ 2 + 8 * 2) - (-(-1) ^ 5 / 5 - (-1) ^ 3 / 3 + 3 * (-1) ^ 2 + 8 * (-1)) ∧
    (-(2 : ℝ) ^ 5 / 5 - 2 ^ 3 / 3 + 3 * 2 ^ 2 + 8 * 2) - (-(-1) ^ 5 / 5 - (-1) ^ 3 / 3 + 3 * (-1) ^ 2 + 8 * (-1)) = 284 / 15 - (-(67 / 15)) ∧
    (284 : ℝ) / 15 - (-(67 / 15)) = 117 / 5 := ⟨pl 8 6 (-1) 0 (-1) 0 (fun x => by ring) (by norm_num), by norm_num, by norm_num⟩

/-- Prostornina votlega telesa.
pomozno -/
theorem n1_v : volume.real (Vrt (fun x => x ^ 2 + 1) (fun x => x + 3) (-1) 2) = π * (117 / 5) := by
  rw [vrt_p (by norm_num) (by fun_prop) (by fun_prop) (fun x h => (n1_2.2.2 x h).1.le) fun x h => (n1_2.2.2 x h).2.2,
    pl 8 6 (-1) 0 (-1) 0 (fun x => by ring) (by norm_num : (117 / 5 : ℝ) = _)]

/-- Prostornina.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#n1-6
besedilo: »Prostornina: $V = \pi \cdot \frac{117}{5} = \frac{117\pi}{5} \approx 73{,}51$.« -/
theorem n1_6 : volume.real (Vrt (fun x => x ^ 2 + 1) (fun x => x + 3) (-1) 2) = π * (117 / 5) ∧ π * (117 / 5) = 117 * π / 5 ∧ |117 * π / 5 - 73.51| < 0.005 :=
  ⟨n1_v, by ring, meja (by linarith [pi_gt_d4]) (by linarith [pi_lt_d4])⟩

/-- Odgovor.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#n1-7
besedilo: »Odgovor: $A = \frac{9}{2}$, $V = \frac{117\pi}{5} \approx 73{,}5$. Račun $\pi \int (f - g)^2\,dx$ bi bil napačen, ker presek ni krog, temveč obroč.« -/
theorem n1_7 : volume.real (Lik (fun x => x ^ 2 + 1) (fun x => x + 3) (-1) 2) = 9 / 2 ∧
    volume.real (Vrt (fun x => x ^ 2 + 1) (fun x => x + 3) (-1) 2) = 117 * π / 5 ∧ |117 * π / 5 - 73.5| < 0.05 ∧
    π * ∫ x in (-1 : ℝ)..2, ((x + 3) - (x ^ 2 + 1)) ^ 2 ≠ 117 * π / 5 ∧
    ∀ x ∈ Icc (-1 : ℝ) 2, volume.real {z : ℂ | (x, z) ∈ Vrt (fun x => x ^ 2 + 1) (fun x => x + 3) (-1) 2} = π * ((x + 3) ^ 2 - (x ^ 2 + 1) ^ 2) := by
  refine ⟨n1_3.1.trans (n1_3.2.1.trans (n1_3.2.2.1.trans n1_3.2.2.2)), n1_6.1.trans n1_6.2.1, meja (by linarith [pi_gt_d4]) (by linarith [pi_lt_d4]), ?_,
    fun x h => kolobar (g := fun x => x ^ 2 + 1) (f := fun x => x + 3) h (n1_2.2.2 x h).1.le (n1_2.2.2 x h).2.2⟩
  rw [pl 4 4 (-3) (-2) 1 0 (fun x => by ring) (by norm_num : (81 / 10 : ℝ) = _)]
  have := pi_pos
  intro h; linarith

example := n1_7.2.2.2.2 0 ⟨by norm_num, zero_le_two⟩

/-! ## Naloga 2 -/

/-- Odvod.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#n2-1
besedilo: »Odvod: $f'(x) = \frac{x}{2} - \frac{1}{2x}$.« -/
theorem n2_1 {x : ℝ} (h : 0 < x) : HasDerivAt (fun x => x ^ 2 / 4 - log x / 2) (x / 2 - 1 / (2 * x)) x := by
  refine (((hasDerivAt_pow 2 x).div_const 4).sub ((hasDerivAt_log h.ne').div_const 2)).congr_deriv ?_
  norm_num; ring

example := n2_1 one_pos

/-- Izraz pod korenom.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#n2-2
besedilo: »Izraz pod korenom: $1 + f'(x)^2 = 1 + \frac{x^2}{4} - \frac{1}{2} + \frac{1}{4x^2} = \frac{x^2}{4} + \frac{1}{2} + \frac{1}{4x^2} = \left(\frac{x}{2} + \frac{1}{2x}\right)^2$.« -/
theorem n2_2 {x : ℝ} (h : x ≠ 0) : 1 + (x / 2 - 1 / (2 * x)) ^ 2 = 1 + x ^ 2 / 4 - 1 / 2 + 1 / (4 * x ^ 2) ∧
    1 + x ^ 2 / 4 - 1 / 2 + 1 / (4 * x ^ 2) = x ^ 2 / 4 + 1 / 2 + 1 / (4 * x ^ 2) ∧ x ^ 2 / 4 + 1 / 2 + 1 / (4 * x ^ 2) = (x / 2 + 1 / (2 * x)) ^ 2 :=
  ⟨by field_simp; ring, by ring, by field_simp; ring⟩

example := n2_2 one_ne_zero

/-- Koren.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#n2-3
besedilo: »Na $[1, e]$ je $\frac{x}{2} + \frac{1}{2x} > 0$, zato je $\sqrt{1 + f'(x)^2} = \frac{x}{2} + \frac{1}{2x}$.« -/
theorem n2_3 {x : ℝ} (h : x ∈ Icc 1 (exp 1)) : 0 < x / 2 + 1 / (2 * x) ∧ √(1 + (x / 2 - 1 / (2 * x)) ^ 2) = x / 2 + 1 / (2 * x) := by
  have p : 0 < x := by linarith [h.1]
  have q : 0 < x / 2 + 1 / (2 * x) := by positivity
  have r := n2_2 p.ne'
  exact ⟨q, by rw [r.1, r.2.1, r.2.2, sqrt_sq q.le]⟩

example := n2_3 (x := 1) ⟨le_rfl, one_le_exp zero_le_one⟩

/-- Integral.
pomozno -/
theorem n2_i : ∫ x in 1..exp 1, (x / 2 + 1 / (2 * x)) = (exp 1 ^ 2 / 4 + log (exp 1) / 2) - (1 ^ 2 / 4 + log 1 / 2) := by
  have e : 1 ≤ exp 1 := one_le_exp zero_le_one
  have p : ∀ x ∈ uIcc 1 (exp 1), 0 < x := fun x h => by rw [uIcc_of_le e] at h; linarith [h.1]
  refine intervalIntegral.integral_eq_sub_of_hasDerivAt (f := fun x => x ^ 2 / 4 + log x / 2) (fun x h => ?_) (ContinuousOn.intervalIntegrable ?_)
  · refine (((hasDerivAt_pow 2 x).div_const 4).add ((hasDerivAt_log (p x h).ne').div_const 2)).congr_deriv ?_
    norm_num; ring
  · exact (by fun_prop : ContinuousOn (fun x : ℝ => x / 2) _).add (continuousOn_const.div (by fun_prop) fun x h => by have := p x h; positivity)

/-- Dolžina loka.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#n2-4
besedilo: »Dolžina: $L = \int_1^e \left(\frac{x}{2} + \frac{1}{2x}\right)dx = \left[\frac{x^2}{4} + \frac{\ln x}{2}\right]_1^e = \frac{e^2}{4} + \frac{1}{2} - \frac{1}{4} = \frac{e^2 + 1}{4}$.« -/
theorem n2_4 : Dolzina (fun x => x ^ 2 / 4 - log x / 2) 1 (exp 1) (∫ x in 1..exp 1, (x / 2 + 1 / (2 * x))) ∧
    ∫ x in 1..exp 1, (x / 2 + 1 / (2 * x)) = (exp 1 ^ 2 / 4 + log (exp 1) / 2) - (1 ^ 2 / 4 + log 1 / 2) ∧
    (exp 1 ^ 2 / 4 + log (exp 1) / 2) - (1 ^ 2 / 4 + log 1 / 2) = exp 1 ^ 2 / 4 + 1 / 2 - 1 / 4 ∧ exp 1 ^ 2 / 4 + 1 / 2 - 1 / 4 = (exp 1 ^ 2 + 1) / 4 := by
  have e : 1 < exp 1 := one_lt_exp_iff.2 one_pos
  refine ⟨?_, n2_i, by rw [log_exp, log_one]; ring, by ring⟩
  have := lok_p e (f := fun x => x ^ 2 / 4 - log x / 2) (f' := fun x => x / 2 - 1 / (2 * x)) (fun x h => n2_1 (by linarith [h.1]))
    ((by fun_prop : ContinuousOn (fun x : ℝ => x / 2) _).sub (continuousOn_const.div (by fun_prop) fun x h => by have : 0 < x := by linarith [h.1]
                                                                                                                 positivity))
  convert this using 1
  refine intervalIntegral.integral_congr fun x h => ?_
  rw [uIcc_of_le e.le] at h
  exact (n2_3 h).2.symm

/-- Meje za e².
pomozno -/
theorem e2 : 7.38905 < exp 1 ^ 2 ∧ exp 1 ^ 2 < 7.38906 := by
  have a := exp_one_gt_d9
  have b := exp_one_lt_d9
  constructor <;> nlinarith

/-- Številsko.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#n2-5
besedilo: »$L \approx 2{,}097$.« -/
theorem n2_5 : |(exp 1 ^ 2 + 1) / 4 - 2.097| < 0.0005 := meja (by linarith [e2.1]) (by linarith [e2.2])

/-- Tetiva.
pomozno -/
theorem n2_t : 2.0385 < √((exp 1 - 1) ^ 2 + (exp 1 ^ 2 / 4 - 3 / 4) ^ 2) ∧ √((exp 1 - 1) ^ 2 + (exp 1 ^ 2 / 4 - 3 / 4) ^ 2) < 2.0389 := by
  have a := exp_one_gt_d9
  have b := exp_one_lt_d9
  obtain ⟨c, d⟩ := e2
  constructor
  · exact lt_sqrt_of_sq_lt (by nlinarith)
  · exact (sqrt_lt' (by norm_num)).2 (by nlinarith)

/-- Tetiva.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#n2-6
besedilo: »Tetiva: krajišči sta $\left(1, \frac{1}{4}\right)$ in $\left(e, \frac{e^2}{4} - \frac{1}{2}\right)$, razliki koordinat sta $e - 1 \approx 1{,}718$ in $\frac{e^2}{4} - \frac{3}{4} \approx 1{,}097$. Tetiva meri $\sqrt{(e - 1)^2 + \left(\frac{e^2}{4} - \frac{3}{4}\right)^2} \approx 2{,}039$.« -/
theorem n2_6 : (1 : ℝ) ^ 2 / 4 - log 1 / 2 = 1 / 4 ∧ exp 1 ^ 2 / 4 - log (exp 1) / 2 = exp 1 ^ 2 / 4 - 1 / 2 ∧ |(exp 1 - 1) - 1.718| < 0.0005 ∧
    (exp 1 ^ 2 / 4 - 1 / 2) - 1 / 4 = exp 1 ^ 2 / 4 - 3 / 4 ∧ |(exp 1 ^ 2 / 4 - 3 / 4) - 1.097| < 0.0005 ∧
    |√((exp 1 - 1) ^ 2 + (exp 1 ^ 2 / 4 - 3 / 4) ^ 2) - 2.039| < 0.0005 + 0.00001 :=
  ⟨by simp, by rw [log_exp], meja (by linarith [exp_one_gt_d9]) (by linarith [exp_one_lt_d9]), by ring, meja (by linarith [e2.1]) (by linarith [e2.2]),
    meja (by linarith [n2_t.1]) (by linarith [n2_t.2])⟩

/-- Odgovor.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#n2-7
besedilo: »Odgovor: $L = \frac{e^2 + 1}{4} \approx 2{,}10$, kar je malo več od tetive $2{,}04$, kot mora biti.« -/
theorem n2_7 : Dolzina (fun x => x ^ 2 / 4 - log x / 2) 1 (exp 1) ((exp 1 ^ 2 + 1) / 4) ∧ |(exp 1 ^ 2 + 1) / 4 - 2.10| < 0.005 ∧
    |√((exp 1 - 1) ^ 2 + (exp 1 ^ 2 / 4 - 3 / 4) ^ 2) - 2.04| < 0.005 ∧ √((exp 1 - 1) ^ 2 + (exp 1 ^ 2 / 4 - 3 / 4) ^ 2) < (exp 1 ^ 2 + 1) / 4 := by
  have h := n2_4
  rw [h.2.1, h.2.2.1, h.2.2.2] at h
  exact ⟨h.1, meja (by linarith [e2.1]) (by linarith [e2.2]), meja (by linarith [n2_t.1]) (by linarith [n2_t.2]), by linarith [n2_t.2, e2.1]⟩

/-! ## Naloga 3 -/

/-- Presek telesa in njegova ploščina.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#n3-2
besedilo: »Presek pri $x$ je krog s polmerom $f(x)$ in ploščino $\pi f(x)^2$« -/
theorem n3_2 {f : ℝ → ℝ} {a b x : ℝ} (hx : x ∈ Icc a b) (h : 0 ≤ f x) : {z : ℂ | (x, z) ∈ Vrt 0 f a b} = Metric.closedBall 0 (f x) ∧
    volume.real {z : ℂ | (x, z) ∈ Vrt 0 f a b} = π * f x ^ 2 := by
  refine ⟨?_, by rw [kolobar hx (g := 0) le_rfl h]; simp⟩
  ext z
  simp only [Vrt, mem_ofPred_eq, hx, true_and, mem_closedBall_zero_iff, Pi.zero_apply, norm_nonneg]

example := n3_2 (f := fun _ => 1) (a := 0) (b := 1) (x := 0) ⟨le_rfl, zero_le_one⟩ zero_le_one

/-- Vsote prostornin rezin so Riemannove vsote in konvergirajo.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#n3-3
besedilo: »Seštevek: vsota prostornin rezin je Riemannova vsota za funkcijo $\pi f^2$. Ker je $f$ zvezna, je zvezna tudi $\pi f^2$, zato vsote konvergirajo k $V = \pi \int_a^b f(x)^2\,dx$, ko gre debelina rezin proti $0$.« -/
theorem n3_3 {f : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hf : ContinuousOn f (Icc a b)) (h : ∀ x ∈ Icc a b, 0 ≤ f x) :
    ContinuousOn (fun x => π * f x ^ 2) (Icc a b) ∧ RInt (fun x => π * f x ^ 2) a b (π * ∫ x in a..b, f x ^ 2) ∧
    volume.real (Vrt 0 f a b) = π * ∫ x in a..b, f x ^ 2 := by
  have c : ContinuousOn (fun x => π * f x ^ 2) (Icc a b) := by fun_prop
  refine ⟨c, ?_, vrt_0 hab hf h⟩
  rw [← intervalIntegral.integral_const_mul]
  exact riemann_zv hab c

example := n3_3 (f := fun x => x) zero_le_one (by fun_prop) fun _ h => h.1

/-- Krogla kot vrtenina polkrožnice.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#n3-4
besedilo: »Krogla: nastane z vrtenjem polkrožnice $f(x) = \sqrt{r^2 - x^2}$ na $[-r, r]$; tam je $f$ zvezna in $f \ge 0$.« -/
theorem n3_4 {r : ℝ} (hr : 0 ≤ r) : Vrt 0 (fun x => √(r ^ 2 - x ^ 2)) (-r) r = {p : ℝ × ℂ | p.1 ^ 2 + ‖p.2‖ ^ 2 ≤ r ^ 2} ∧
    ContinuousOn (fun x => √(r ^ 2 - x ^ 2)) (Icc (-r) r) ∧ ∀ x, 0 ≤ √(r ^ 2 - x ^ 2) := by
  refine ⟨?_, by fun_prop, fun x => sqrt_nonneg _⟩
  ext p
  simp only [Vrt, mem_ofPred_eq, Pi.zero_apply, norm_nonneg, true_and, mem_Icc]
  constructor
  · rintro ⟨⟨a, b⟩, c⟩
    have := (le_sqrt (norm_nonneg _) (by nlinarith)).1 c
    linarith
  · intro h
    have k : p.1 ^ 2 ≤ r ^ 2 := by linarith [sq_nonneg ‖p.2‖]
    exact ⟨abs_le.1 (abs_le_of_sq_le_sq k hr), le_sqrt_of_sq_le (by linarith)⟩

example := n3_4 zero_le_one

/-- Prostornina krogle.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#n3-5
besedilo: »$V = \pi \int_{-r}^{r} (r^2 - x^2)\,dx = \pi \left[r^2 x - \frac{x^3}{3}\right]_{-r}^{r} = \pi \left(\frac{2r^3}{3} + \frac{2r^3}{3}\right) = \frac{4\pi r^3}{3}$.« -/
theorem n3_5 {r : ℝ} (hr : 0 ≤ r) : volume.real {p : ℝ × ℂ | p.1 ^ 2 + ‖p.2‖ ^ 2 ≤ r ^ 2} = π * ∫ x in (-r)..r, (r ^ 2 - x ^ 2) ∧
    π * ∫ x in (-r)..r, (r ^ 2 - x ^ 2) = π * ((r ^ 2 * r - r ^ 3 / 3) - (r ^ 2 * (-r) - (-r) ^ 3 / 3)) ∧
    π * ((r ^ 2 * r - r ^ 3 / 3) - (r ^ 2 * (-r) - (-r) ^ 3 / 3)) = π * (2 * r ^ 3 / 3 + 2 * r ^ 3 / 3) ∧
    π * (2 * r ^ 3 / 3 + 2 * r ^ 3 / 3) = 4 * π * r ^ 3 / 3 := by
  refine ⟨?_, by rw [pl (r ^ 2) 0 (-1) 0 0 0 (fun x => by ring) rfl]; ring, by ring, by ring⟩
  rw [← (n3_4 hr).1, vrt_0 (by linarith) (by fun_prop) fun x _ => sqrt_nonneg _]
  congr 1
  refine intervalIntegral.integral_congr fun x h => ?_
  rw [uIcc_of_le (by linarith)] at h
  exact sq_sqrt (by nlinarith [h.1, h.2])

example := n3_5 zero_le_one

/-- Protiprimer valja.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#n3-6
besedilo: »$\pi \left(\int_a^b f\,dx\right)^2$ kvadrira ploščino pod grafom, ne polmera posamezne rezine. Protiprimer je valj $f(x) = r$ na $[0, h]$: pravilno je $V = \pi r^2 h$, napačni račun pa da $\pi (rh)^2 = \pi r^2 h^2$, kar se ujema le pri $h = 1$« -/
theorem n3_6 {r h : ℝ} (hr : 0 < r) (hh : 0 < h) : volume.real (Lik 0 (fun _ => r) 0 h) = ∫ _x in 0..h, r ∧
    volume.real (Vrt 0 (fun _ => r) 0 h) = π * r ^ 2 * h ∧ π * (∫ _x in 0..h, r) ^ 2 = π * (r * h) ^ 2 ∧ π * (r * h) ^ 2 = π * r ^ 2 * h ^ 2 ∧
    (π * r ^ 2 * h = π * r ^ 2 * h ^ 2 ↔ h = 1) := by
  refine ⟨pod_grafom hh.le continuousOn_const fun _ _ => hr.le, valj hr.le hh.le, by rw [konst]; ring, by ring, ?_⟩
  have p : π * r ^ 2 * h ≠ 0 := by positivity
  constructor
  · intro e
    have : π * r ^ 2 * h * (h - 1) = 0 := by linear_combination -e
    linarith [(mul_eq_zero.1 this).resolve_left p]
  · rintro rfl; ring

example := n3_6 one_pos one_pos

/-! ## Bolj natančno -/

/-- Ploščina kot limita Riemannovih vsot.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#natancno-ploscina
besedilo: »Ko gre najdaljši $\Delta x_i$ proti $0$, ta Riemannova vsota konvergira k $\int_a^b (f - g)\,dx$« -/
theorem natancno_ploscina {g f : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hg : ContinuousOn g (Icc a b)) (hf : ContinuousOn f (Icc a b)) (h : ∀ x ∈ Icc a b, g x ≤ f x) :
    RInt (fun x => f x - g x) a b (∫ x in a..b, (f x - g x)) ∧ volume.real (Lik g f a b) = ∫ x in a..b, (f x - g x) :=
  ⟨riemann_zv hab (hf.sub hg), lik_p hab hg hf h⟩

example := natancno_ploscina (g := fun _ => 0) (f := fun x => x) zero_le_one (by fun_prop) (by fun_prop) fun _ h => h.1

/-- Prostornina med spodnjo in zgornjo vsoto; m i in M i sta najmanjša in največja vrednost f na podintervalu, vsoti imata za limito π ∫ f².
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#natancno-prostornina
besedilo: »Prostornina telesa je torej med $\sum \pi m_i^2 \Delta x_i$ in $\sum \pi M_i^2 \Delta x_i$. Obe vsoti sta spodnja in zgornja Darbouxova vsota za $\pi f^2$ in konvergirata k $\pi \int_a^b f^2\,dx$.« -/
theorem natancno_prostornina {f : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hf : ContinuousOn f (Icc a b)) (h : ∀ x ∈ Icc a b, 0 ≤ f x) :
    (∀ (n : ℕ) (x m M : ℕ → ℝ), x 0 = a → x n = b → (∀ i < n, x i < x (i + 1)) → (∀ i < n, IsLeast (f '' Icc (x i) (x (i + 1))) (m i)) →
      (∀ i < n, IsGreatest (f '' Icc (x i) (x (i + 1))) (M i)) → ∑ i ∈ Finset.range n, π * m i ^ 2 * (x (i + 1) - x i) ≤ volume.real (Vrt 0 f a b) ∧
        volume.real (Vrt 0 f a b) ≤ ∑ i ∈ Finset.range n, π * M i ^ 2 * (x (i + 1) - x i)) ∧
    ∀ ε > 0, ∃ δ > 0, ∀ (n : ℕ) (x m M : ℕ → ℝ), x 0 = a → x n = b → (∀ i < n, x i < x (i + 1)) → (∀ i < n, x (i + 1) - x i < δ) →
      (∀ i < n, IsLeast (f '' Icc (x i) (x (i + 1))) (m i)) → (∀ i < n, IsGreatest (f '' Icc (x i) (x (i + 1))) (M i)) →
      |∑ i ∈ Finset.range n, π * m i ^ 2 * (x (i + 1) - x i) - π * ∫ x in a..b, f x ^ 2| < ε ∧
      |∑ i ∈ Finset.range n, π * M i ^ 2 * (x (i + 1) - x i) - π * ∫ x in a..b, f x ^ 2| < ε := by
  have c : ContinuousOn (fun x => π * f x ^ 2) (Icc a b) := by fun_prop
  constructor
  · intro n x m M h0 hn hx hm hM
    have hv := delitev_v h0 hn hx
    have hs : ∀ i < n, Icc (x i) (x (i + 1)) ⊆ Icc a b := fun i hi => Icc_subset_Icc (hv i hi.le).1 (hv (i + 1) hi).2
    have hi : ∀ i < n, IntervalIntegrable (fun x => π * f x ^ 2) volume (x i) (x (i + 1)) := fun i hi =>
      (c.mono (by rw [uIcc_of_le (hx i hi).le]; exact hs i hi)).intervalIntegrable
    have hsum := intervalIntegral.sum_integral_adjacent_intervals hi
    rw [h0, hn] at hsum
    rw [vrt_0 hab hf h, ← intervalIntegral.integral_const_mul, ← hsum]
    have k : ∀ i < n, ∀ c : ℝ, c * (x (i + 1) - x i) = ∫ _t in x i..x (i + 1), c := fun i _ c => by rw [konst]; ring
    constructor <;> refine Finset.sum_le_sum fun i hi' => ?_ <;> have hi' := Finset.mem_range.1 hi' <;> rw [k i hi']
    · refine intervalIntegral.integral_mono_on (hx i hi').le (by simp) (hi i hi') fun t ht => ?_
      obtain ⟨s, hs', e⟩ := (hm i hi').1
      have p0 : 0 ≤ m i := e ▸ h s (hs i hi' hs')
      exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ p0 ((hm i hi').2 ⟨t, ht, rfl⟩) 2) pi_pos.le
    · refine intervalIntegral.integral_mono_on (hx i hi').le (hi i hi') (by simp) fun t ht => ?_
      exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (h t (hs i hi' ht)) ((hM i hi').2 ⟨t, ht, rfl⟩) 2) pi_pos.le
  · intro ε hε
    obtain ⟨δ, hδ, H⟩ := riemann_zv hab c ε hε
    rw [intervalIntegral.integral_const_mul] at H
    refine ⟨δ, hδ, fun n x m M h0 hn hx hd hm hM => ?_⟩
    have key : ∀ w : ℕ → ℝ, (∀ i < n, w i ∈ f '' Icc (x i) (x (i + 1))) → |∑ i ∈ Finset.range n, π * w i ^ 2 * (x (i + 1) - x i) - π * ∫ x in a..b, f x ^ 2| < ε := by
      intro w hw
      have : ∀ i, ∃ s, i < n → s ∈ Icc (x i) (x (i + 1)) ∧ f s = w i := fun i => by
        by_cases hi : i < n
        · obtain ⟨s, h1, h2⟩ := hw i hi; exact ⟨s, fun _ => ⟨h1, h2⟩⟩
        · exact ⟨0, fun h => absurd h hi⟩
      choose ξ hξ using this
      have := H n x ξ h0 hn hx hd fun i hi => (hξ i hi).1
      have e : ∑ i ∈ Finset.range n, (fun x => π * f x ^ 2) (ξ i) * (x (i + 1) - x i) = ∑ i ∈ Finset.range n, π * w i ^ 2 * (x (i + 1) - x i) :=
        Finset.sum_congr rfl fun i hi => by simp only [(hξ i (Finset.mem_range.1 hi)).2]
      rwa [e] at this
    exact ⟨key m fun i hi => (hm i hi).1, key M fun i hi => (hM i hi).1⟩

example := (natancno_prostornina (f := fun _ => 1) zero_le_one continuousOn_const fun _ _ => zero_le_one).2 1 one_pos

/-- Dolžina loka: Lagrangeev izrek na odsekih, Riemannova vsota, supremum in oceni.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#natancno-lok
besedilo: »Dolžino definiramo kot supremum dolžin včrtanih lomljenk. Odsek med $\big(x_{i-1}, f(x_{i-1})\big)$ in $\big(x_i, f(x_i)\big)$ meri $\sqrt{\Delta x_i^2 + \Delta y_i^2}$. Po Lagrangeovem izreku je $\Delta y_i = f'(\xi_i)\Delta x_i$ za neki $\xi_i$, zato je dolžina lomljenke $\sum \sqrt{1 + f'(\xi_i)^2}\,\Delta x_i$, Riemannova vsota za $\sqrt{1 + f'^2}$. Ker je $\sqrt{1 + f'^2} \ge 1$, sledi $L \ge b - a$; ker je odsek najkrajša pot, je $L$ tudi vsaj dolžina tetive.« -/
theorem natancno_lok {f f' : ℝ → ℝ} {a b : ℝ} (hab : a < b) (hf : ∀ x ∈ Icc a b, HasDerivAt f (f' x) x) (hc : ContinuousOn f' (Icc a b)) :
    (∀ (n : ℕ) (x : ℕ → ℝ), x 0 = a → x n = b → (∀ i < n, x i < x (i + 1)) →
      ∃ ξ : ℕ → ℝ, (∀ i < n, ξ i ∈ Icc (x i) (x (i + 1)) ∧ f (x (i + 1)) - f (x i) = f' (ξ i) * (x (i + 1) - x i)) ∧
        Lom f n x = ∑ i ∈ Finset.range n, √(1 + f' (ξ i) ^ 2) * (x (i + 1) - x i)) ∧
    RInt (fun x => √(1 + f' x ^ 2)) a b (∫ x in a..b, √(1 + f' x ^ 2)) ∧ Dolzina f a b (∫ x in a..b, √(1 + f' x ^ 2)) ∧ (∀ x, 1 ≤ √(1 + f' x ^ 2)) ∧
    ∀ L, Dolzina f a b L → b - a ≤ L ∧ √((b - a) ^ 2 + (f b - f a) ^ 2) ≤ L := by
  refine ⟨fun n x h0 hn hx => lom_r hf h0 hn hx, riemann_zv hab.le (kor_c hc), lok_p hab hf hc, fun x => le_sqrt_of_sq_le (by nlinarith [sq_nonneg (f' x)]), fun L hL => ?_⟩
  rw [hL.unique (lok_p hab hf hc)]
  exact lok_t hab.le hf hc

example := natancno_lok (f := fun x => x) (f' := fun _ => 1) zero_lt_one (fun x _ => hasDerivAt_id' x) continuousOn_const

/-! ## Preveri se -/

/-- Kos pod osjo prispeva negativno: integral je nasprotna vrednost integrala |f|, torej ≤ 0.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#kviz-1
besedilo: »Kosi pod osjo prispevajo negativno.« -/
theorem kviz_1 {f : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (h : ∀ x ∈ Icc a b, f x ≤ 0) :
    ∫ x in a..b, f x = -∫ x in a..b, |f x| ∧ ∫ x in a..b, f x ≤ 0 := by
  refine ⟨sinus.1 f a b hab h, ?_⟩
  rw [sinus.1 f a b hab h]
  exact neg_nonpos.2 (intervalIntegral.integral_nonneg hab fun x _ => abs_nonneg _)

example := kviz_1 (f := fun _ => -1) zero_le_one fun _ _ => by norm_num

/-- Presek je krog.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#kviz-1b
besedilo: »Presek je krog s ploščino $\pi f^2$« -/
theorem kviz_1b {f : ℝ → ℝ} {a b x : ℝ} (hx : x ∈ Icc a b) (h : 0 ≤ f x) : volume.real {z : ℂ | (x, z) ∈ Vrt 0 f a b} = π * f x ^ 2 := (n3_2 hx h).2

example := kviz_1b (f := fun _ => 1) (a := 0) (b := 1) (x := 0) ⟨le_rfl, zero_le_one⟩ zero_le_one

/-- Ploščina pod parabolo.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#kviz-2a
besedilo: »$\int_{-2}^{2} x^2\,dx$, ploščina pod parabolo. Iskani lik je nad parabolo in pod premico.« -/
theorem kviz_2a : volume.real (Lik 0 (fun x => x ^ 2) (-2) 2) = ∫ x in (-2 : ℝ)..2, x ^ 2 ∧
    Lik (fun x => x ^ 2) (fun _ => 4) (-2) 2 = {p : ℝ × ℝ | p.1 ^ 2 ≤ p.2 ∧ p.2 ≤ 4} := by
  refine ⟨pod_grafom (by norm_num) (by fun_prop) fun x _ => sq_nonneg x, ?_⟩
  ext p
  refine ⟨fun h => h.2, fun h => ⟨?_, h⟩⟩
  have := h.1.trans h.2
  constructor <;> nlinarith

/-- Lik med parabolo in premico y = 4.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#kviz-2
besedilo: »Presečišči sta $x = \pm 2$, premica je zgoraj: $\int_{-2}^{2} (4 - x^2)\,dx = 16 - \frac{16}{3} = \frac{32}{3}$.« -/
theorem kviz_2 : (∀ x : ℝ, x ^ 2 = 4 ↔ x = 2 ∨ x = -2) ∧ (∀ x ∈ Icc (-2 : ℝ) 2, x ^ 2 ≤ 4) ∧
    volume.real {p : ℝ × ℝ | p.1 ^ 2 ≤ p.2 ∧ p.2 ≤ 4} = ∫ x in (-2 : ℝ)..2, (4 - x ^ 2) ∧
    ∫ x in (-2 : ℝ)..2, (4 - x ^ 2) = 16 - 16 / 3 ∧ (16 : ℝ) - 16 / 3 = 32 / 3 := by
  have h : ∀ x ∈ Icc (-2 : ℝ) 2, x ^ 2 ≤ 4 := fun x h => by nlinarith [h.1, h.2]
  refine ⟨fun x => ?_, h, ?_, pl 4 0 (-1) 0 0 0 (fun x => by ring) (by norm_num), by norm_num⟩
  · rw [show (4 : ℝ) = 2 ^ 2 by norm_num, sq_eq_sq_iff_eq_or_eq_neg]
  · rw [← kviz_2a.2, lik_p (by norm_num) (by fun_prop) (by fun_prop) h]

example := kviz_2.2.1 0 ⟨by norm_num, zero_le_two⟩

/-- Stožec.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#kviz-3a
besedilo: »Stožec s polmerom $2$ in višino $1$ ima $V = \frac{1}{3}\pi \cdot 2^2 \cdot 1 = \frac{4\pi}{3}$.« -/
theorem kviz_3a : volume.real (Vrt 0 (fun x => 2 * x) 0 1) = 1 / 3 * π * 2 ^ 2 * 1 ∧ 1 / 3 * π * 2 ^ 2 * 1 = 4 * π / 3 := by
  refine ⟨?_, by ring⟩
  rw [vrt_0 zero_le_one (by fun_prop) fun x h => by linarith [h.1], pl 0 0 4 0 0 0 (fun x => by ring) (by norm_num : (4 / 3 : ℝ) = _)]; ring

/-- Presek stožca.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#kviz-3
besedilo: »Presek pri $x$ je krog s polmerom $2x$ in ploščino $\pi(2x)^2$« -/
theorem kviz_3 {x : ℝ} (hx : x ∈ Icc (0 : ℝ) 1) : {z : ℂ | (x, z) ∈ Vrt 0 (fun x => 2 * x) 0 1} = Metric.closedBall 0 (2 * x) ∧
    volume.real {z : ℂ | (x, z) ∈ Vrt 0 (fun x => 2 * x) 0 1} = π * (2 * x) ^ 2 := n3_2 (f := fun x => 2 * x) hx (by linarith [hx.1])

example := kviz_3 (x := 0) ⟨le_rfl, zero_le_one⟩

/-- Dolžina loka parabole v zaključeni obliki.
pomozno -/
theorem par_lok : ∫ x in (0 : ℝ)..1, √(1 + 4 * x ^ 2) = √5 / 2 + arsinh 2 / 4 := by
  rw [nl (F := fun x => x * √(1 + 4 * x ^ 2) / 2 + arsinh (2 * x) / 4) (fun x => ?_) (by fun_prop)]
  · norm_num
  · have p : 0 < 1 + 4 * x ^ 2 := by positivity
    have q : √(1 + 4 * x ^ 2) ≠ 0 := (sqrt_pos.2 p).ne'
    have d := (((hasDerivAt_pow 2 x).const_mul 4).const_add 1).sqrt p.ne'
    have a := ((hasDerivAt_id' x).const_mul 2).arsinh
    refine ((((hasDerivAt_id' x).mul d).div_const 2).add (a.div_const 4)).congr_deriv ?_
    have s : √(1 + 4 * x ^ 2) ^ 2 = 1 + 4 * x ^ 2 := sq_sqrt p.le
    rw [show 1 + (2 * x) ^ 2 = 1 + 4 * x ^ 2 by ring]
    simp only [smul_eq_mul]
    field_simp
    norm_num
    nlinarith

/-- Lok parabole in daljica.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#kviz-4
besedilo: »Daljica meri $\sqrt{2} \approx 1{,}41$, lok $\int_0^1 \sqrt{1 + 4x^2}\,dx \approx 1{,}48$.« -/
theorem kviz_4 : √((1 - 0) ^ 2 + (1 - 0) ^ 2) = √2 ∧ |√2 - 1.41| < 0.005 ∧ Dolzina (fun x => x ^ 2) 0 1 (∫ x in (0 : ℝ)..1, √(1 + 4 * x ^ 2)) ∧
    |(∫ x in (0 : ℝ)..1, √(1 + 4 * x ^ 2)) - 1.48| < 0.005 ∧ √2 < ∫ x in (0 : ℝ)..1, √(1 + 4 * x ^ 2) := by
  have a1 : 1.414 < √2 := lt_sqrt_of_sq_lt (by norm_num)
  have a2 : √2 < 1.4143 := (sqrt_lt' (by norm_num)).2 (by norm_num)
  have b1 : 2.236 < √5 := lt_sqrt_of_sq_lt (by norm_num)
  have b2 : √5 < 2.2361 := (sqrt_lt' (by norm_num)).2 (by norm_num)
  have e : arsinh 2 = 2 * log 2 + log ((2 + √5) / 4) := by
    rw [arsinh, log_div (by positivity) (by norm_num), show (4 : ℝ) = 2 ^ 2 by norm_num, log_pow]; norm_num
  have c1 := log_two_gt_d9
  have c2 := log_two_lt_d9
  have p : 0 < (2 + √5) / 4 := by positivity
  have d1 := log_le_sub_one_of_pos p
  have d2 := one_sub_inv_le_log_of_pos p
  have d3 : ((2 + √5) / 4)⁻¹ < 0.945 := by rw [inv_lt_comm₀ p (by norm_num)]; norm_num; linarith
  have L : 1.478 < √5 / 2 + arsinh 2 / 4 ∧ √5 / 2 + arsinh 2 / 4 < 1.48 := by rw [e]; constructor <;> linarith
  rw [par_lok]
  refine ⟨by norm_num, meja (by linarith) (by linarith), ?_, meja (by linarith [L.1]) (by linarith [L.2]), by linarith [L.1]⟩
  have := lok_p zero_lt_one (f := fun x => x ^ 2) (f' := fun x => 2 * x) (fun x _ => (hasDerivAt_pow 2 x).congr_deriv (by norm_num)) (by fun_prop)
  rw [← par_lok]
  convert this using 1
  exact intervalIntegral.integral_congr fun x _ => by congr 1; ring

/-- Daljica je najkrajša pot: vsaka krivulja γ v ravnini od P = γ(a) do Q = γ(b) je dolga vsaj |PQ|, daljica pa natanko |PQ|; enako za graf funkcije.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#kviz-4a
besedilo: »Daljica je najkrajša pot med točkama, zato ne more biti daljša od nobene krivulje.« -/
theorem kviz_4a : (∀ (γ : ℝ → EuclideanSpace ℝ (Fin 2)) (a b : ℝ), a ≤ b → edist (γ a) (γ b) ≤ eVariationOn γ (Icc a b)) ∧
    (∀ P Q : EuclideanSpace ℝ (Fin 2), eVariationOn (fun t : ℝ => P + t • (Q - P)) (Icc 0 1) = edist P Q) ∧
    ∀ (f : ℝ → ℝ) (a b L : ℝ), a < b → Dolzina f a b L → √((b - a) ^ 2 + (f b - f a) ^ 2) ≤ L := by
  have k : ∀ (γ : ℝ → EuclideanSpace ℝ (Fin 2)) (a b : ℝ), a ≤ b → edist (γ a) (γ b) ≤ eVariationOn γ (Icc a b) := fun γ a b h =>
    eVariationOn.edist_le γ (left_mem_Icc.2 h) (right_mem_Icc.2 h)
  refine ⟨k, fun P Q => le_antisymm ?_ ?_, fun f a b L h hL => tetiva h hL⟩
  · have h1 : LipschitzWith (nndist P Q) fun t : ℝ => P + t • (Q - P) := LipschitzWith.of_dist_le_mul fun s t => by
      rw [dist_add_left, dist_eq_norm, ← sub_smul, norm_smul, coe_nndist, dist_eq_norm P Q, norm_sub_rev P Q, dist_eq_norm, mul_comm]
    have h2 := (h1.lipschitzOnWith (s := Icc 0 1)).comp_eVariationOn_le (g := fun t : ℝ => t) (s := Icc 0 1) fun _ h => h
    have h3 := (monotone_id.monotoneOn (Icc (0 : ℝ) 1)).eVariationOn_eq (left_mem_Icc.2 zero_le_one) (right_mem_Icc.2 zero_le_one)
    rw [inter_self] at h3
    refine h2.trans ((mul_le_mul_right h3.le _).trans ?_)
    rw [show id (1 : ℝ) - id 0 = 1 by norm_num, ENNReal.ofReal_one, mul_one, edist_nndist]
  · simpa using k (fun t : ℝ => P + t • (Q - P)) 0 1 zero_le_one

example := kviz_4a.1 (fun t => EuclideanSpace.single 0 (t ^ 2)) 0 1 zero_le_one
example := kviz_4a.2.2 (fun x => x) 0 1 _ zero_lt_one (lok_p zero_lt_one (fun x _ => hasDerivAt_id' x) continuousOn_const)

/-- Košček kot hipotenuza.
trditev: UNI-ULNTF-TMAT2/uporaba-dolocenega-integrala#kviz-5
besedilo: »Dolžina letve je dolžina loka. Vsak kratek košček je hipotenuza trikotnika s katetama $dx$ in $f'(x)\,dx$.« -/
theorem kviz_5 {f f' : ℝ → ℝ} {a b : ℝ} (hab : a < b) (hf : ∀ x ∈ Icc a b, HasDerivAt f (f' x) x) (hc : ContinuousOn f' (Icc a b)) :
    Dolzina f a b (∫ x in a..b, √(1 + f' x ^ 2)) ∧ ∀ x dx : ℝ, 0 ≤ dx → √(dx ^ 2 + (f' x * dx) ^ 2) = √(1 + f' x ^ 2) * dx :=
  ⟨lok_p hab hf hc, fun _ _ h => hipotenuza h _⟩

example := (kviz_5 (f := fun x => x) (f' := fun _ => 1) zero_lt_one (fun x _ => hasDerivAt_id' x) continuousOn_const).2 0 1 zero_le_one

end Evklid.Lekcije.UNI_ULNTF_TMAT2.UporabaDolocenegaIntegrala
